cilcc: src/cilcc.c
	gcc src/cilcc.c -o bin/cilcc -std=gnu99 -Wall -Wno-unused-function -ggdb

sexpr.so: src/visitors/sexpr.c
	gcc src/visitors/sexpr.c -o bin/sexpr.so -std=c99 -shared -fpic

run: src/cilcc.c
	make cilcc
	bin/cilcc src/cilcc.c
