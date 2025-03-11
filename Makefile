cc ?= clang
rt ?= sudo

all: build

build:
	${cc} -o ch341eeprom ch341eeprom.c ch341funcs.c -lusb-1.0

install: build
	${rt} cp ch341eeprom /usr/local/bin/

clean:
	rm -f ch341eeprom
