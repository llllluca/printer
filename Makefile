PREFIX = /usr/local

all:
	@echo Customize the PREFIX variable in the Makefile and then \'make install\'.

install: 
	mkdir -p ${PREFIX}/bin
	cp -f pprint ${PREFIX}/bin
	chmod 755 ${PREFIX}/bin/pprint
	cp -f pview ${PREFIX}/bin
	chmod 755 ${PREFIX}/bin/pview

uninstall:
	rm -f ${PREFIX}/bin/pprint
	rm -f ${PREFIX}/bin/pview

.PHONY: all install uninstall
