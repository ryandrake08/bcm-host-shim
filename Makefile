# bcm-host-shim - Minimal bcm_host library for Raspberry Pi platform detection

# Version info
SOVERSION = 1
VERSION = 1.0.0

# Installation directories
PREFIX ?= /usr
LIBDIR ?= $(PREFIX)/lib
INCLUDEDIR ?= $(PREFIX)/include
PKGCONFIGDIR ?= $(LIBDIR)/pkgconfig

# Compiler flags
CC ?= gcc
CFLAGS ?= -O2 -Wall
CFLAGS_PIC = $(CFLAGS) -fPIC

# Build shared library
all: libbcm_host.so

bcm_host.o: bcm_host.c include/bcm_host.h
	$(CC) $(CFLAGS_PIC) -c -o $@ $<

libbcm_host.so.$(VERSION): bcm_host.o
	$(CC) -shared -Wl,-soname,libbcm_host.so.$(SOVERSION) -o $@ $^

libbcm_host.so.$(SOVERSION): libbcm_host.so.$(VERSION)
	ln -sf $< $@

libbcm_host.so: libbcm_host.so.$(SOVERSION)
	ln -sf $< $@

# Installation targets
install: install-dev

install-lib: libbcm_host.so.$(VERSION)
	install -d $(DESTDIR)$(LIBDIR)
	install -m 755 libbcm_host.so.$(VERSION) $(DESTDIR)$(LIBDIR)/
	ln -sf libbcm_host.so.$(VERSION) $(DESTDIR)$(LIBDIR)/libbcm_host.so.$(SOVERSION)

install-dev: install-lib
	install -d $(DESTDIR)$(INCLUDEDIR)
	install -m 644 include/bcm_host.h $(DESTDIR)$(INCLUDEDIR)/
	ln -sf libbcm_host.so.$(SOVERSION) $(DESTDIR)$(LIBDIR)/libbcm_host.so
	install -d $(DESTDIR)$(PKGCONFIGDIR)
	sed 's|@PREFIX@|$(PREFIX)|g' bcm_host.pc.in > $(DESTDIR)$(PKGCONFIGDIR)/bcm_host.pc
	install -d $(DESTDIR)/opt/vc/lib $(DESTDIR)/opt/vc/include
	ln -sf $(LIBDIR)/libbcm_host.so $(DESTDIR)/opt/vc/lib/libbcm_host.so
	ln -sf $(INCLUDEDIR)/bcm_host.h $(DESTDIR)/opt/vc/include/bcm_host.h

clean:
	rm -f *.o *.so *.so.*

.PHONY: all clean install install-lib install-dev
