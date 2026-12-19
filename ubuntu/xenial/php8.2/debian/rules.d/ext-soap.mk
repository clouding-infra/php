ext_PACKAGES    += soap
soap_DESCRIPTION := SOAP
soap_EXTENSIONS  := soap
soap_config = \
	--enable-soap=shared
export soap_EXTENSIONS
export soap_DESCRIPTION
