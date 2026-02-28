#ifndef INCLUDE_CTOCIL_H
#define INCLUDE_CTOCIL_H

#include <stdlib.h>

#include "Hal/types.h"
#include "Hal/lexer.c"

typedef
enum
{
    EXPR_UNARY, EXPR_BINARY, EXPR_LITERAL, EXPR_ERROR,
}
ExprType;

typedef
struct Expr
{
    ExprType type;
    union
    {
        struct
        {
            Token *op;
            struct Expr *right;
        }
        unary;
        struct
        {
            struct Expr *left;
            Token *op;
            struct Expr *right;
        }
        binary;
        struct
        {
            Token *value;
        }
        literal;
        struct
        {
            Token *value;
        }
        error;
    }
    as;
}
Expr;

typedef
enum
{
    STMT_IF, STMT_SWITCH,
    STMT_WHILE, STMT_DO, STMT_FOR,
    STMT_GOTO, STMT_RETURN,
}
StmtType;

typedef
struct Stmt
{
    StmtType type;
    union
    {
        struct
        {
            Expr *cond;
            struct Stmt *body;
            struct Stmt *elseStat;
        }
        ifSelec;
        struct
        {
            Expr *body; // NOTE: This is gonna take some work.
        }
        switchSelec;
        struct
        {
        }
        whileIter;
        struct
        {
            struct statement *body;
            Expr *cond;
        }
        doIter;
        struct
        {
            Expr *init;
            Expr *cond;
            Expr *updat;
            struct Stmt *body;
        }
        forIter;
        struct
        {
        }
        gotoJump;
        struct
        {
            Expr *expr;
        }
        returnJump;
        struct
        {
            // declaration list
            struct Stmt *stmtList; // stb_ds Dynamic Array
        }
        compound;
        struct
        {
            Token *ident;
        }
        gotoLabel;
        struct
        {
            Expr *expr;
            struct Stmt *body;
        }
        caseLabel;
        struct
        {
            struct Stmt *body;
        }
        defaultLabel;
    }
    as;
}
Stmt;

typedef enum
{
    CTYPE_NODE_IDENTIFIER,
    CTYPE_NODE_POINTER,
    CTYPE_NODE_ARRAY,
    CTYPE_NODE_FUNCTION,
}
CTypeModificationType;

typedef struct
CTypeModificationNode
{
    CTypeModificationType type;
    union
    {
        struct
        {
            Token *token;
        }
        identifier;
        struct
        {
            u64 pointerCount;
            struct CTypeModificationNode *subDeclarator; // declarator
        }
        pointer;
        struct
        {
            u64 objectCount;
            struct CTypeModificationNode *subDeclarator; // noptr-declarator
        }
        array;
        struct
        {
            struct CTypeModificationNode *subDeclarator; // noptr-declarator
            //  NOTE: Unfinised.
        }
        function;
    }
    as;
}
CTypeModificationNode;

typedef enum
{
    TYPE_SPEC_NONE,
    TYPE_SPEC_VOID,
    TYPE_SPEC_CHAR,
    TYPE_SPEC_ARITHMETIC,
    TYPE_SPEC_TYPEDEF,
    TYPE_SPEC_STRUCT,
    TYPE_SPEC_UNION,
    TYPE_SPEC_ENUM,
}
TypeSpecifier;

typedef enum
{
    STORAGE_SPEC_NONE,
    STORAGE_SPEC_TYPEDEF,
    STORAGE_SPEC_REGISTER,
    STORAGE_SPEC_STATIC,
}
StorageSpecifier;

typedef enum
{
    TYPE_QUALIF_NONE      = 0x00,
    TYPE_QUALIF_CONST     = 0x01,
    TYPE_QUALIF_VOLATILE  = 0x02,
    TYPE_QUALIF_RESTRICT  = 0x04,
}
TypeQualifiers;

typedef enum
{
    ARITH_TYPE_SPEC_NONE,
    ARITH_TYPE_SPEC_CHAR,
    ARITH_TYPE_SPEC_SHORT,
    ARITH_TYPE_SPEC_INT,
    ARITH_TYPE_SPEC_LONG,
    ARITH_TYPE_SPEC_LONG_LONG,
    ARITH_TYPE_SPEC_FLOAT,
    ARITH_TYPE_SPEC_DOUBLE,
    ARITH_TYPE_SPEC_LONG_DOUBLE,
}
ArithmeticTypeSpecifier;

typedef struct
{
    TypeSpecifier typeSpecifier;
    StorageSpecifier StorageSpecifier;
    TypeQualifiers typeQualifiers;
    u8 isGlobal;
    union
    {
        struct
        {
            ArithmeticTypeSpecifier type;
            b8 isSigned;
        }
        arithmetic;
    }
    as;
    CTypeModificationNode *typeMods;
    Token *ident;
}
CType;

typedef struct
Block
{
    struct Block *prev;
}
Block;

typedef struct ExprVisitorTable ExprVisitorTable;

#define EXPR_VISITOR(name) void *name(Expr *expr, ExprVisitorTable *table)
typedef EXPR_VISITOR (ExprVisitor);

struct ExprVisitorTable
{
    void *handle;
    ExprVisitor *unary;
    ExprVisitor *binary;
    ExprVisitor *literal;
    ExprVisitor *error;
};

static void *
Expr_Visit(Expr *expr, ExprVisitorTable *table)
{
    ExprVisitor *visitor = NULL;
    switch (expr->type)
    {
    case EXPR_UNARY:
    {
        visitor = table->unary;
    } break;
    case EXPR_BINARY:
    {
        visitor = table->binary;
    } break;
    case EXPR_LITERAL:
    {
        visitor = table->literal;
    } break;
    case EXPR_ERROR:
    {
        visitor = table->error;
    } break;
    }

    if (visitor == NULL)
    {
        return NULL;
    }

    return visitor(expr, table);
}

#endif // INCLUDE_CTOCIL_H
