%{
#include <stdio.h>
#include <stdlib.h>

extern int yylex();
extern FILE *yyin;
void yyerror(const char *s);
%}

%token ID NUM
%token PLUS MINUS '*' '/' POWER
%token LPAREN RPAREN
%token NEWLINE

%left PLUS MINUS
%left '*' '/'
%right POWER

%%

program : program line | line ;

line : E NEWLINE | E ;

E : E PLUS T | E MINUS T | T ;

T : T '*' F | T '/' F | F ;

F : G POWER F | G ;

G : LPAREN E RPAREN | ID | NUM ;

%%

int main() {
    yyin = fopen("input.txt", "r");
    if (!yyin) {
        perror("File error");
        return 1;
    }

    if (!yyparse())
        printf("Parsing successful!\n");

    fclose(yyin);
    return 0;
}

void yyerror(const char *s) {
    printf("Syntax error\n");
}
