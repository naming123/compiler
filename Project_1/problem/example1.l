%option noyywrap

%{
#include <stdio.h>

/* ----- 토큰 출력 매크로 (뒤에 공백 넣음) ----- */
#define OUT(t)          printf("%s ", (t))
#define OUT_LIT(t)      printf("%s", (t))     /* delimiter/공백/개행은 원문 그대로 */
%}

/* ---------- 패턴 매크로 ---------- */
WS          [ \t\r\n]+
ID_START    [A-Za-z_]
ID_CONT     [A-Za-z0-9_]
ID          {ID_START}{ID_CONT}*

INT_DEC     [0-9]+
INT_HEX     0[xX][0-9A-Fa-f]+
INT_BIN     0[bB][01]+

COMMENT_SL  \/\/[^\n]*\n?
COMMENT_ML  \/\*([^*]|\*+[^/])*\*+\/

DELIM       [\(\)\{\}\[\],;.]

/* 연산자 */
OP_ASSIGN   (\+=|-=|\*=|\/=|=)
OP_REL      (==|<=|>=|<|>)
OP_LOGIC    (\&\&|\|\|)
OP_INC      \+\+
OP_DEC      \-\-
OP_SUB      \-
OP_MUL      \*

%%

/* ---------- 공백/개행: 원문 유지 ---------- */
{WS}                { OUT_LIT(yytext); }

/* ---------- 주석: COMMENT 한 줄 ---------- */
{COMMENT_SL}        { printf("COMMENT\n"); }
{COMMENT_ML}        { printf("COMMENT\n"); }

/* ---------- 전처리: #define → DEFINE ---------- */
^[ \t]*\#define\b    { OUT("DEFINE"); }

/* ---------- 키워드 ---------- */
void\b              { OUT("VOID"); }
int\b               { OUT("INT"); }
for\b               { OUT("FOR"); }
if\b                { OUT("IF"); }
else\b              { OUT("ELSE"); }
continue\b          { OUT("CONTINUE"); }

/* ---------- 숫자 ---------- */
{INT_HEX}           { OUT("NUM_HEX"); }
{INT_BIN}           { OUT("NUM_BIN"); }
{INT_DEC}           { OUT("NUM"); }

/* ---------- 식별자 ---------- */
{ID}                { OUT("ID"); }

/* ---------- 연산자 ---------- */
{OP_INC}            { OUT("OP_INC"); }
{OP_DEC}            { OUT("OP_DEC"); }
{OP_LOGIC}          { OUT("OP_LOGIC"); }
{OP_REL}            { OUT("OP_REL"); }
{OP_ASSIGN}         { OUT("OP_ASSIGN"); }
{OP_MUL}            { OUT("OP_MUL"); }
{OP_SUB}            { OUT("OP_SUB"); }

/* ---------- 구분자: yytext 그대로 ---------- */
{DELIM}             { OUT_LIT(yytext); }

/* 나머지 문자들(안 쓰이지만 안전망) */
.                   { OUT_LIT(yytext); }

%%
