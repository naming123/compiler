%option noyywrap

%{
#include <stdio.h>
#include <string.h>

#define OUT(tok)        printf("%s ", (tok))
%}

/* -------- Macros -------- */
WS          [ \t\r\n]+
ID_START    [A-Za-z_]
ID_CONT     [A-Za-z0-9_]
ID          {ID_START}{ID_CONT}*

INT_DEC     [0-9]+
INT_HEX     0[xX][0-9A-Fa-f]+
INT_BIN     0[bB][01]+

COMMENT_SL  \/\/[^\n]*
COMMENT_ML  \/\*([^*]|\*+[^/])*\*+\/

DELIM       [\[\]\(\)\{\},;]

/* Operators */
OP_ASSIGN   (\+=|=)
OP_REL      (==|!=|<=|>=|<|>)
OP_LOGIC    (\&\&|\|\|)
OP_INC      \+\+
OP_DEC      \-\-
OP_ADD      \+
OP_SUB      \-
OP_MUL      \*
OP_DIV      \/

%%
