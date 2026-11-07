%{
#include <stdio.h>
#include "parser.tab.h"

int erro_lexico = 0;
int linha_inicio_comentario = 0;
%}

%option noyywrap yylineno
%x COMENTARIO

DIGITO  [0-9]
LETRA   [a-zA-Z]

%%

"else"          return ELSE;
"if"            return IF;
"int"           return INT;
"return"        return RETURN;
"void"          return VOID;
"while"         return WHILE;

{DIGITO}+       return NUM;
{LETRA}+        return ID;

\/\*([^*]|\*+[^*/])*\*+\/    ;

"+"             return ADD;
"-"             return SUB;
"*"             return MUL;
"/"             return DIV;

"<="            return LE;
"<"             return LT;
">="            return GE;
">"             return GT;
"=="            return EQ;
"!="            return NE;
"="             return ASSIGN;

";"             return SEMI;
","             return COMMA;
"("             return L_PAR;
")"             return R_PAR;
"["             return L_COL;
"]"             return R_COL;
"{"             return LKEY;
"}"             return RKEY;

[ \t\r\n]+      ;

.               {
                    fprintf(stderr, "ERRO LÉXICO: %s LINHA: %d\n", yytext, yylineno);
                    erro_lexico = 1;
                    return ERR;
                }

%%
