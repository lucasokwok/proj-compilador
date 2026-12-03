%option noyywrap
%option yylineno

%{
int erro_lexico = 0;
int comentario = 0;
#include <stdlib.h>
#include <stdio.h>
#include "parser.tab.h"
%}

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

"//"    {
    char c;
    while(c = input()){
        if(c == EOF) break;
        else if(c == '\n'){
            break;
        }
    }
}

"/*"    {
    char c;
    do{
        c = input();
        if(c == EOF) break;
        if(c == '*') comentario = 1;
        else if (c == '/' && comentario == 1) comentario = 2;
        else comentario = 0;
    }while (comentario != 2);
}

[ \t\r\n]+        ; /* \t => TAB e \n => Quebra de Linha */

<<EOF>>         return 0;

.               {
                    fprintf(stderr, "ERRO LÉXICO: %s LINHA: %d\n", yytext, yylineno);
                    erro_lexico = 1;
                    return ERR;
                }

%%
