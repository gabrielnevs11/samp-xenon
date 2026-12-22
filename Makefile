DEVKITXENON ?= /usr/local/xenon
XENON_GCC = $(DEVKITXENON)/bin/xenon-gcc

CFLAGS = -mcpu=cell -mtune=cell -m32 -fno-pic -mpowerpc64 -O2 -Wall \
         -I$(DEVKITXENON)/xenon/include -I$(DEVKITXENON)/usr/include

LDFLAGS = -mcpu=cell -mtune=cell -m32 -fno-pic -mpowerpc64 \
          -L$(DEVKITXENON)/usr/lib -L$(DEVKITXENON)/xenon/lib/32 \
          -T$(DEVKITXENON)/app.lds -u read -u _start -u exc_base

LIBS = -lxenon

.RECIPEPREFIX = >

all: hello.elf

hello.elf: hello.c
> $(XENON_GCC) $(CFLAGS) -o $@ $< $(LDFLAGS) $(LIBS)

clean:
> rm -f hello.elf hello.xex

.PHONY: all clean
