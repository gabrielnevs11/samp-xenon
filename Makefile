# Makefile para LibXenon - compatível com qualquer versão do make
# A indentação é feita com a variável TAB, que contém um caractere de tabulação real.

TAB := $(shell printf '\t')

DEVKITXENON ?= /usr/local/xenon
XENON_GCC := $(DEVKITXENON)/bin/xenon-gcc

CFLAGS := -mcpu=cell -m32 -O2 -Wall -I$(DEVKITXENON)/xenon/include -I$(DEVKITXENON)/usr/include
LDFLAGS := -mcpu=cell -m32 -L$(DEVKITXENON)/usr/lib -lxenon

all: hello.elf

hello.elf: source/hello.c
$(TAB)$(XENON_GCC) $(CFLAGS) -o $@ $< $(LDFLAGS)

clean:
$(TAB)rm -f hello.elf hello.xex

.PHONY: all clean
