CC ?= cc
PKG_CONFIG ?= pkg-config
PREFIX ?= /usr/local
CFLAGS ?= -O2 -Wall -Wextra -std=c11

GTK_CFLAGS := $(shell $(PKG_CONFIG) --cflags gtk4)
GTK_LIBS := $(shell $(PKG_CONFIG) --libs gtk4) -lm

all: akvice

akvice: src/akvice.c
	$(CC) $(CFLAGS) $(GTK_CFLAGS) -o $@ $< $(GTK_LIBS)

install: akvice
	install -Dm755 akvice "$(DESTDIR)$(PREFIX)/bin/akvice"

clean:
	rm -f akvice

.PHONY: all install clean
