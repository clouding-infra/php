<?php
// php-repos.clouding.io module test: exercises every loaded extension with a real operation where one is possible
// without external servers, otherwise checks its core API is present. Same file for CLI, CGI, FastCGI, FPM, mod_php.
// Output: one line per extension (OK / FAIL), then "MODTEST_OK <sapi> <version> <n>" or "MODTEST_FAIL <list>".
error_reporting(E_ALL); ini_set('display_errors', '1');
if (PHP_SAPI !== 'cli') header('Content-Type: text/plain');
$fail = array(); $n = 0;
function t($name, $fn) {
    global $fail, $n; $n++;
    try { $r = $fn(); } catch (Exception $e) { $r = get_class($e) . ': ' . $e->getMessage(); }
    catch (Error $e) { $r = get_class($e) . ': ' . $e->getMessage(); }
    if ($r === true) echo "OK   $name\n"; else { echo "FAIL $name: " . var_export($r, true) . "\n"; $fail[] = $name; }
}
function fe() { foreach (func_get_args() as $f) if (!function_exists($f) && !class_exists($f)) return "missing $f"; return true; }
$tmp = sys_get_temp_dir() . '/modtest-' . getmypid() . '-' . mt_rand();
$exts = array_map('strtolower', get_loaded_extensions());
sort($exts);
$checks = array(
    'bcmath' => function () { return bcadd('12345678901234567890', '1') === '12345678901234567891'; },
    'bz2' => function () { return bzdecompress(bzcompress(str_repeat('x', 1000))) === str_repeat('x', 1000); },
    'calendar' => function () { return cal_days_in_month(CAL_GREGORIAN, 2, 2024) == 29; },
    'ctype' => function () { return ctype_digit('123') && !ctype_digit('12a'); },
    'curl' => function () {
        $c = curl_init('https://php-repos.clouding.io/availability.json');
        curl_setopt($c, CURLOPT_RETURNTRANSFER, true); curl_setopt($c, CURLOPT_TIMEOUT, 20);
        $r = curl_exec($c); $code = curl_getinfo($c, CURLINFO_HTTP_CODE);
        return ($code == 200 && strlen($r) > 100) ? true : "https $code " . curl_error($c); },
    'date' => function () { $d = new DateTime('2024-02-29 12:00', new DateTimeZone('Europe/Madrid')); return $d->format('U') == 1709204400; },
    'dba' => function () { $h = dba_handlers(); return count($h) > 0 ? true : 'no handlers'; },
    'dom' => function () { $d = new DOMDocument(); $d->loadXML('<a><b>x</b></a>'); return $d->getElementsByTagName('b')->item(0)->nodeValue === 'x'; },
    'enchant' => function () { return fe('enchant_broker_init'); },
    'exif' => function () { return fe('exif_read_data', 'exif_imagetype'); },
    'ffi' => function () { return class_exists('FFI') ? true : 'no FFI class'; },
    'fileinfo' => function () { $f = new finfo(FILEINFO_MIME_TYPE); return $f->buffer("%PDF-1.4\n") === 'application/pdf' ? true : $f->buffer("%PDF-1.4\n"); },
    'filter' => function () { return filter_var('a@b.es', FILTER_VALIDATE_EMAIL) === 'a@b.es'; },
    'ftp' => function () { return fe('ftp_connect'); },
    'gd' => function () { $i = imagecreatetruecolor(20, 20); imagefilledrectangle($i, 0, 0, 19, 19, imagecolorallocate($i, 255, 0, 0));
        ob_start(); imagepng($i); $p = ob_get_clean(); $j = imagecreatefromstring($p); return imagesx($j) == 20 && (imagecolorat($j, 5, 5) & 0xFF0000) == 0xFF0000; },
    'gettext' => function () { return _('hello') === 'hello'; },
    'gmp' => function () { return gmp_strval(gmp_pow(2, 100)) === '1267650600228229401496703205376'; },
    'hash' => function () { return hash('sha256', 'abc') === 'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad'; },
    'iconv' => function () { return iconv('UTF-8', 'ISO-8859-1', "\xc3\xa9") === "\xe9"; },
    'igbinary' => function () { return igbinary_unserialize(igbinary_serialize(array(1, 'a'))) === array(1, 'a'); },
    'imap' => function () { return fe('imap_open', 'imap_rfc822_parse_adrlist'); },
    'interbase' => function () { return fe('ibase_connect'); },
    'intl' => function () { $f = new NumberFormatter('de_DE', NumberFormatter::DECIMAL); return $f->format(1234.5) === '1.234,5' && Normalizer::normalize("e\xcc\x81") === "\xc3\xa9"; },
    'json' => function () { return json_decode(json_encode(array('a' => 1, 'b' => array(true, null))), true) === array('a' => 1, 'b' => array(true, null)); },
    'ldap' => function () { return fe('ldap_connect', 'ldap_escape') === true || fe('ldap_connect'); },
    'libxml' => function () { return defined('LIBXML_VERSION') && LIBXML_VERSION > 20600; },
    'mbstring' => function () { return mb_strtoupper("\xc3\xa9t\xc3\xa9", 'UTF-8') === "\xc3\x89T\xc3\x89" && mb_strlen("\xc3\xa9", 'UTF-8') === 1; },
    'mcrypt' => function () { return fe('mcrypt_list_algorithms'); },
    'mysqli' => function () { return fe('mysqli', 'mysqli_connect'); },
    'mysqlnd' => function () { return true; },
    'oci8' => function () { return fe('oci_connect'); },
    'odbc' => function () { return fe('odbc_connect'); },
    'openssl' => function () { $k = str_repeat('k', 32); $iv = str_repeat('i', 16);
        $e = openssl_encrypt('secret', 'aes-256-cbc', $k, 0, $iv); return openssl_decrypt($e, 'aes-256-cbc', $k, 0, $iv) === 'secret' && openssl_random_pseudo_bytes(8) !== false; },
    'pcntl' => function () { if (strpos(ini_get('disable_functions'), 'pcntl_fork') !== false) return true; // disabled by php.ini (Debian CGI/FPM default)
        return fe('pcntl_fork'); },
    'pcre' => function () { return preg_match('/(\d+)-(\d+)/u', 'x 12-34', $m) === 1 && $m[2] === '34'; },
    'pdo' => function () { return class_exists('PDO'); },
    'pdo_dblib' => function () { return in_array('dblib', PDO::getAvailableDrivers()) ? true : 'driver not listed'; },
    'pdo_firebird' => function () { return in_array('firebird', PDO::getAvailableDrivers()) ? true : 'driver not listed'; },
    'pdo_mysql' => function () { return in_array('mysql', PDO::getAvailableDrivers()) ? true : 'driver not listed'; },
    'pdo_odbc' => function () { return in_array('odbc', PDO::getAvailableDrivers()) ? true : 'driver not listed'; },
    'pdo_pgsql' => function () { return in_array('pgsql', PDO::getAvailableDrivers()) ? true : 'driver not listed'; },
    'pdo_sqlite' => function () { $p = new PDO('sqlite::memory:'); $p->exec('create table t(a)'); $p->exec("insert into t values('x')");
        return $p->query('select a from t')->fetchColumn() === 'x'; },
    'pgsql' => function () { return fe('pg_connect', 'pg_escape_string'); },
    'phar' => function () { return class_exists('Phar') && Phar::canCompress(Phar::GZ) !== null; },
    'posix' => function () { return posix_getpid() == getmypid(); },
    'pspell' => function () { return fe('pspell_new'); },
    'readline' => function () { return fe('readline_add_history'); },
    'recode' => function () { return fe('recode_string'); },
    'reflection' => function () { $r = new ReflectionClass('ArrayObject'); return $r->getName() === 'ArrayObject'; },
    'session' => function () { return fe('session_start', 'session_id'); },
    'shmop' => function () { return fe('shmop_open'); },
    'simplexml' => function () { $x = simplexml_load_string('<a><b>y</b></a>'); return (string)$x->b === 'y'; },
    'snmp' => function () { return fe('snmpget'); },
    'soap' => function () { return class_exists('SoapClient') && class_exists('SoapServer'); },
    'sockets' => function () { $s = socket_create(AF_INET, SOCK_STREAM, SOL_TCP); $ok = $s !== false; socket_close($s); return $ok; },
    'sodium' => function () { $k = sodium_crypto_secretbox_keygen(); $n = random_bytes(SODIUM_CRYPTO_SECRETBOX_NONCEBYTES);
        return sodium_crypto_secretbox_open(sodium_crypto_secretbox('m', $n, $k), $n, $k) === 'm'; },
    'spl' => function () { $a = new SplFixedArray(3); $a[1] = 5; return $a[1] === 5; },
    'sqlite3' => function () { $d = new SQLite3(':memory:'); $d->exec('create table t(a)'); $d->exec("insert into t values(7)"); return $d->querySingle('select a from t') == 7; },
    'standard' => function () { return str_pad('a', 3, '-') === 'a--' && version_compare(PHP_VERSION, '5.0', '>'); },
    'sybase_ct' => function () { return fe('sybase_connect'); },
    'sysvmsg' => function () { return fe('msg_get_queue'); },
    'sysvsem' => function () { return fe('sem_get'); },
    'sysvshm' => function () { return fe('shm_attach'); },
    'tidy' => function () { $t = tidy_parse_string('<p>x', array(), 'utf8'); $t->cleanRepair(); return strpos((string)$t, '</p>') !== false; },
    'tokenizer' => function () { return count(token_get_all('<?php echo 1;')) > 2; },
    'wddx' => function () { return wddx_deserialize(wddx_serialize_value('v')) === 'v'; },
    'xml' => function () { $p = xml_parser_create(); $ok = xml_parse($p, '<a/>', true) === 1; xml_parser_free($p); return $ok; },
    'xmlreader' => function () { $r = new XMLReader(); $r->XML('<a>z</a>'); $r->read(); $r->read(); return $r->value === 'z'; },
    'xmlrpc' => function () { return xmlrpc_decode(xmlrpc_encode_request('m', array(1)), 'utf-8') !== null; },
    'xmlwriter' => function () { $w = new XMLWriter(); $w->openMemory(); $w->writeElement('a', 'b'); return $w->outputMemory() === '<a>b</a>'; },
    'xsl' => function () { $x = new XSLTProcessor(); $s = new DOMDocument(); $s->loadXML('<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform"><xsl:output method="text"/><xsl:template match="/">T<xsl:value-of select="a"/></xsl:template></xsl:stylesheet>');
        $x->importStylesheet($s); $d = new DOMDocument(); $d->loadXML('<a>1</a>'); return trim($x->transformToXml($d)) === 'T1'; },
    'zend opcache' => function () { return function_exists('opcache_get_status') ? true : 'no opcache functions'; },
    'zip' => function () { global $tmp; $z = new ZipArchive(); if ($z->open("$tmp.zip", ZipArchive::CREATE) !== true) return 'open';
        $z->addFromString('f.txt', 'data'); $z->close(); $z->open("$tmp.zip"); $ok = $z->getFromName('f.txt') === 'data'; $z->close(); unlink("$tmp.zip"); return $ok; },
    'zlib' => function () { return gzuncompress(gzcompress('zz')) === 'zz' && gzdecode(gzencode('yy')) === 'yy'; },
    // PECL extensions (php-*-<ext> / phpXY-php-pecl-<ext> packages): a real operation where one is possible without
    // external servers, otherwise their core API; any other extension falls back to the "loaded" check below
    'apcu' => function () { if (!ini_get('apc.enable_cli') && PHP_SAPI === 'cli') return fe('apcu_store', 'apcu_fetch');
        apcu_store('modtest', 42); return apcu_fetch('modtest') === 42; },
    'ast' => function () { $v = ast\get_supported_versions(); $a = ast\parse_code('<?php echo 1;', end($v)); return $a instanceof ast\Node; },
    'brotli' => function () { return brotli_uncompress(brotli_compress(str_repeat('b', 500))) === str_repeat('b', 500); },
    'decimal' => function () { // (decimal 2.x: private constructor, Decimal::valueOf())
        $m = method_exists('Decimal\Decimal', 'valueOf') ? 'valueOf' : null;
        $a = $m ? Decimal\Decimal::valueOf('0.1') : new Decimal\Decimal('0.1'); $b = $m ? Decimal\Decimal::valueOf('0.2') : new Decimal\Decimal('0.2');
        return (string)$a->add($b) === '0.3'; },
    'ds' => function () { $m = new Ds\Map(); $m->put('a', 1); $m->put('b', 2); return $m->get('b') === 2 && count($m) === 2; },
    'geoip' => function () { return fe('geoip_country_code_by_name', 'geoip_db_avail'); },
    'gmagick' => function () { $g = new Gmagick(); $g->newImage(10, 10, 'red'); $g->setImageFormat('png'); return $g->getImageWidth() == 10; },
    'gnupg' => function () { return fe('gnupg_init'); },
    'http' => function () { $u = new http\Url('https://a.example/p?q=1'); return $u->host === 'a.example' && $u->query === 'q=1'; },
    'imagick' => function () { $i = new Imagick(); $i->newImage(10, 10, new ImagickPixel('red')); $i->setImageFormat('png');
        $b = $i->getImageBlob(); $j = new Imagick(); $j->readImageBlob($b); return $j->getImageWidth() == 10 && substr($b, 1, 3) === 'PNG'; },
    'lz4' => function () { return lz4_uncompress(lz4_compress(str_repeat('l', 300))) === str_repeat('l', 300); },
    'mailparse' => function () { $m = mailparse_msg_create(); mailparse_msg_parse($m, "Subject: hi\r\n\r\nbody\r\n"); $d = mailparse_msg_get_part_data($m);
        mailparse_msg_free($m); return $d['headers']['subject'] === 'hi'; },
    'maxminddb' => function () { return class_exists('MaxMind\Db\Reader'); },
    'memcache' => function () { return class_exists('Memcache'); },
    'memcached' => function () { $m = new Memcached(); return is_array($m->getServerList()); },
    'mongodb' => function () { if (class_exists('MongoDB\BSON\Document')) { $d = MongoDB\BSON\Document::fromPHP(array('a' => 1)); return $d->get('a') === 1; }
        $b = MongoDB\BSON\fromPHP(array('a' => 1)); return MongoDB\BSON\toPHP($b)->a === 1; },
    'msgpack' => function () { return msgpack_unpack(msgpack_pack(array('a' => 1))) === array('a' => 1); },
    'oauth' => function () { return class_exists('OAuth') && strlen(oauth_urlencode('a b')) > 0; },
    'propro' => function () { return class_exists('php\PropertyProxy'); },
    'protobuf' => function () { return class_exists('Google\Protobuf\Internal\Message'); },
    'raphf' => function () { return fe('raphf\stat_persistent_handles') === true || fe('raphf_stat_persistent_handles'); },
    'rdkafka' => function () { $c = new RdKafka\Conf(); $c->set('client.id', 'modtest'); $d = $c->dump(); return $d['client.id'] === 'modtest'; },
    'redis' => function () { return class_exists('Redis') && defined('Redis::OPT_SERIALIZER'); },
    'snappy' => function () { return snappy_uncompress(snappy_compress(str_repeat('s', 300))) === str_repeat('s', 300); },
    'solr' => function () { $d = new SolrInputDocument(); $d->addField('id', '1'); return $d->getField('id')->values[0] === '1'; },
    'ssh2' => function () { return fe('ssh2_connect', 'ssh2_auth_password'); },
    'stomp' => function () { return class_exists('Stomp'); },
    'uploadprogress' => function () { return fe('uploadprogress_get_info'); },
    'psr' => function () { return interface_exists('Psr\Log\LoggerInterface') && interface_exists('Psr\Http\Message\RequestInterface'); },
    'uopz' => function () { if (!function_exists('uopz_set_return')) return fe('uopz_function', 'uopz_backup'); // (uopz 2.x, PHP 5.6)
        if (!function_exists('cldn_uopz_probe')) { eval('function cldn_uopz_probe() { return 1; }'); }
        uopz_set_return('cldn_uopz_probe', 2); $r = cldn_uopz_probe(); uopz_unset_return('cldn_uopz_probe'); return $r === 2 && cldn_uopz_probe() === 1; },
    'uuid' => function () { return uuid_is_valid(uuid_create(UUID_TYPE_RANDOM)); },
    'vips' => function () { return fe('vips_image_new_from_buffer', 'vips_version'); },
    'xdebug' => function () { return fe('xdebug_info') === true || fe('xdebug_get_code_coverage'); },
    'yaml' => function () { return yaml_parse(yaml_emit(array('a' => array(1, 2)))) === array('a' => array(1, 2)); },
    'zmq' => function () { return class_exists('ZMQContext') && defined('ZMQ::SOCKET_REQ'); },
    'zstd' => function () { return zstd_uncompress(zstd_compress(str_repeat('z', 300))) === str_repeat('z', 300); },
);
foreach ($exts as $e) {
    if (isset($checks[$e])) t($e, $checks[$e]);
    else t($e, function () use ($e) { return extension_loaded($e) || extension_loaded(ucfirst($e)) ? true : 'not loaded'; });
}
// (the SAPI tests list the modules of the extension packages they installed in /tmp/modtest-expect.txt: each must be
// loaded in this SAPI too, e.g. not lost to a library conflict in Apache's process)
if (is_readable('/tmp/modtest-expect.txt')) foreach (file('/tmp/modtest-expect.txt', FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES) as $m) {
    t("loaded $m", function () use ($m) { return extension_loaded($m) ? true : 'not loaded'; });
}
// engine sanity in this SAPI
t('engine', function () { $x = array(); for ($i = 0; $i < 10000; $i++) $x[] = md5($i); return count(array_unique($x)) === 10000; });
t('tempfile', function () { global $tmp; file_put_contents($tmp, 'w'); $ok = file_get_contents($tmp) === 'w'; unlink($tmp); return $ok; });
echo $fail ? 'MODTEST_FAIL ' . implode(',', $fail) . "\n" : 'MODTEST_OK ' . PHP_SAPI . ' ' . PHP_VERSION . " $n\n";
