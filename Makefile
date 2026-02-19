CC = gcc
CFLAGS = -std=c99 -Wall -Wextra
PREFIX = /usr/local

hello: main.c
	$(CC) $(CFLAGS) -o hello main.c

install: hello
	install -m 755 hello $(PREFIX)/bin/hello

clean:
	rm -f hello

.PHONY: install clean
