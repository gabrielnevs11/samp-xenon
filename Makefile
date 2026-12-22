DEVKITXENON ?= /usr/local/xenon
XENON_GCC = $(DEVKITXENON)/bin/xenon-gcc

CFLAGS = -mcpu=cell -m32 -O2 -Wall -I$(DEVKITXENON)/xenon/include -I$(DEVKITXENON)/usr/include
LDFLAGS = -mcpu=cell -m32 -L$(DEVKITXENON)/usr/lib -T$(DEVKITXENON)/app.lds -lxenon

.RECIPEPREFIX = >

all: hello.elf

hello.elf: hello.c
> $(XENON_GCC) $(CFLAGS) -o $@ $< $(LDFLAGS)

clean:
> rm -f hello.elf hello.xex

.PHONY: all clean
