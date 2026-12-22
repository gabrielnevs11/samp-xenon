DEVKITXENON ?= /usr/local/xenon
XENON_GCC = $(DEVKITXENON)/bin/xenon-gcc

CFLAGS = -I$(DEVKITXENON)/xenon/include -I$(DEVKITXENON)/usr/include -O2 -Wall
LDFLAGS = -L$(DEVKITXENON)/xenon/lib -L$(DEVKITXENON)/usr/lib -lxenon

all: hello.elf
	@if [ -x $(DEVKITXENON)/bin/xenon-xex ]; then \
		$(DEVKITXENON)/bin/xenon-xex hello.elf hello.xex; \
	elif command -v synthxex >/dev/null 2>&1; then \
		synthxex hello.elf hello.xex; \
	else \
		echo "AVISO: nenhuma ferramenta XEX encontrada, só ELF gerado"; \
	fi

hello.elf: hello.c
	$(XENON_GCC) $(CFLAGS) -o $@ $< $(LDFLAGS)

clean:
	rm -f hello.elf hello.xex

.PHONY: all clean
