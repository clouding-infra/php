ext_PACKAGES   += gd
gd_DESCRIPTION := GD
gd_EXTENSIONS  := gd
gd_config      := \
	--enable-gd=shared \
	--with-freetype --with-jpeg --with-xpm
export gd_EXTENSIONS
export gd_DESCRIPTION
