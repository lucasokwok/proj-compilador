%define parse.error verbose
%{
/* Lucas de Oliveira Kwok - 163919 */
/* Anderson Oliveira - 136116 */
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
void yyerror(const char *msg);

extern FILE *yyin;
extern int yylineno;
extern char *yytext;
extern int erro_lexico;
%}

%start programa

%token NUM ID ELSE IF INT RETURN VOID WHILE    
%token ADD SUB MUL DIV                               /* + - * / */
%token LT LE GT GE EQ NE ASSIGN                      /* < <= > >= == != = */
%token SEMI COMMA L_PAR R_PAR L_COL R_COL LKEY RKEY  /* ; , ( ) [ ] { } */
%token ERR                                           /* erro lexico */

%%

programa:
      declaracao_lista
    ;

declaracao_lista:
      declaracao_lista declaracao
    | declaracao
    ;

declaracao:
      var_declaracao
    | fun_declaracao
    ;

var_declaracao:
      tipo_especificador ID SEMI
    | tipo_especificador ID L_COL NUM R_COL SEMI
    ;

tipo_especificador:
      INT
    | VOID
    ;

fun_declaracao:
      tipo_especificador ID L_PAR params R_PAR composto_decl
    ;

params:
      param_lista
    | VOID
    ;

param_lista:
      param_lista COMMA param
    | param
    ;

param:
      tipo_especificador ID
    | tipo_especificador ID L_COL R_COL
    ;

composto_decl:
      LKEY local_declaracoes statement_lista RKEY
    ;

local_declaracoes:
      /* vazia */
    | local_declaracoes var_declaracao
    ;

statement_lista:
      /* vazia */
    | statement_lista statement
    ;

statement:
      expressao_decl
    | composto_decl
    | selecao_decl
    | iteracao_decl
    | retorno_decl
    ;

expressao_decl:
      expressao SEMI
    | SEMI
    ;

selecao_decl:
      IF L_PAR expressao R_PAR statement
    | IF L_PAR expressao R_PAR statement ELSE statement
    ;

iteracao_decl:
      WHILE L_PAR expressao R_PAR statement
    ;

retorno_decl:
      RETURN SEMI
    | RETURN expressao SEMI
    ;

expressao:
      var ASSIGN expressao
    | simples_expressao
    ;

var:
      ID
    | ID L_COL expressao R_COL
    ;

simples_expressao:
      soma_expressao relacional soma_expressao
    | soma_expressao
    ;

relacional:
      LE
    | LT
    | GT
    | GE
    | EQ
    | NE
    ;

soma_expressao:
      soma_expressao soma termo
    | termo
    ;

soma:
      ADD
    | SUB
    ;

termo:
      termo mult fator
    | fator
    ;

mult:
      MUL
    | DIV
    ;

fator:
      L_PAR expressao R_PAR
    | var
    | ativacao
    | NUM
    ;

ativacao:
      ID L_PAR args R_PAR
    ;

args:
      arg_lista
    | /* vazia */
    ;

arg_lista:
      arg_lista COMMA expressao
    | expressao
    ;

%%

int main(int argc, char *argv[])
{
    FILE *arquivo = NULL;
    int resultado;

    arquivo = fopen(argv[1], "r");
    if (arquivo == NULL)
    {
        perror(argv[1]);
        return EXIT_FAILURE;
    }
    yyin = arquivo;

    resultado = yyparse();

    if (arquivo != NULL)
        fclose(arquivo);

    if (resultado == 0)
        printf("NENHUM ERRO FOI ENCONTRADO.\n");

    if (resultado == 0)
        return EXIT_SUCCESS;
    else
        return EXIT_FAILURE;
    
}

void yyerror(const char *msg)
{
    (void)msg;

    if (erro_lexico)
        return;

    /*verifica se string vazia*/
    if (yytext[0] == '\0')
    {
        fprintf(stderr, "ERRO SINTÁTICO: EOF LINHA: %d\n", yylineno);
    }
    else
    {
        fprintf(stderr, "ERRO SINTÁTICO: %s LINHA: %d\n", yytext, yylineno);
        //fprintf(stderr, "ERRO SINTÁTICO: %s (Detalhe: %s) LINHA: %d\n", yytext, msg, yylineno);
    }
}