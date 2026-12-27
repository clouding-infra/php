ext_PACKAGES      += pgsql
pgsql_DESCRIPTION := PostgreSQL
pgsql_EXTENSIONS  := pgsql pdo_pgsql
pgsql_config      := --with-pgsql=shared,/usr/lib/php-cldn/libpq
pdo_pgsql_config   := --with-pdo-pgsql=shared,/usr/lib/php-cldn/libpq
export pgsql_EXTENSIONS
export pgsql_DESCRIPTION
