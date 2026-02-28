#include <stdio.h>

#include "../cilcc.h"

EXPR_VISITOR (VisitUnary)
{
    Token *op = expr->as.unary.op;
    Expr *right = expr->as.unary.right;
    printf("(%.*s ", op->length, op->start);
    Expr_Visit(right, table);
    printf(")");
    return NULL;
}

EXPR_VISITOR (VisitBinary)
{
    Expr *left = expr->as.binary.left;
    Token *op = expr->as.binary.op;
    Expr *right = expr->as.binary.right;
    printf("(%.*s ", op->length, op->start);
    Expr_Visit(left, table);
    printf(" ");
    Expr_Visit(right, table);
    printf(")");
    return NULL;
}

EXPR_VISITOR (VisitLiteral)
{
    Token *token = expr->as.literal.value;
    printf("%.*s", token->length, token->start);
    return NULL;
}

EXPR_VISITOR (VisitError)
{
    Token *token = expr->as.error.value;
    printf("<error `%.*s>", token->length, token->start);
    return NULL;
}
