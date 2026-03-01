cilcc: src/cilcc.c
	gcc src/cilcc.c -o bin/cilcc -std=gnu99 -O2 -ggdb -Wall -Wno-unused-function

sexpr.so: src/visitors/sexpr.c
	gcc src/visitors/sexpr.c -o bin/sexpr.so -std=c99 -shared -fpic

run: src/cilcc.c
	make cilcc
	bin/cilcc src/cilcc.c

valmemCheck: bin/cilcc
	valgrind --leak-check=full -s bin/cilcc

valcache: bin/cilcc
	valgrind --tool=cachegrind --cachegrind-out-file=cachegrind/cachegrind.out.%p bin/cilcc
