#include <stdio.h>

int
main()
{
    printf("%d\n", 20);
    int i;
    int foo = 10;
    for (i = 0; i < 10; ++i)
    {
        printf("%d\n", i);
    }
    int bar = foo * 4;
    {
        printf("%d\n", bar);
    }
    bar = foo * 12 * bar + 3;
    return 42;
}
