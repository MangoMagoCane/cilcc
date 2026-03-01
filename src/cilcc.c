#include <stdio.h>
#include <string.h>

#define HAL_LEXER_IMPLEMENTATION
#include "cilcc.h"

#include "Hal/macros.h"
#define HAL_FILEIO_IMPLEMENTATION
#include "Hal/fileio.c"
#define HAL_ARENA_IMPLEMENTATION
#include "Hal/arena.c"

int
main()
{
    Arena arena;
    Arena_Init(&arena);
    char *file = Hal_ReadFile("src/cilcc.h");

    long fileLen = strlen(file);
    long repeatCount = 100000 / 5;
    char *testFile = Arena_PushArray(&arena, fileLen, (repeatCount + 1));

    printf("%p %ld %ld\n", testFile, fileLen * repeatCount, arena.capacity);
    char *p = testFile;
    for (int i = 0; i < repeatCount; ++i)
    {
        // printf("%p\n", p);
        memcpy(p, file, fileLen);
        p += fileLen;
    }

    Lexer lexer;
    Lexer_Init(&lexer, testFile, &arena);
    Lexer_RegisterSingleLineComment(&lexer, "//");
    Lexer_RegisterAllTokenTables(&lexer, &arena);
    TokenEnum tokenTable[] = {
        {"#", TOKEN_HASH},
    };
    Lexer_RegisterTokenTable(&lexer, tokenTable, ArrayCount (tokenTable), &arena);
    for (;;)
    {
        Token token = Lexer_ScanToken(&lexer);
        if (token.type == TOKEN_EOF)
        {
            break;
        }
        // Lexer_PrintToken(&token);
    }

    printf("%f\n", (repeatCount * fileLen) / MegaBytes(1.0));
    free(file);
    Arena_DeInit(&arena);
    Lexer_DeInit(&lexer);
}
