%{
#include <stdio.h>
%}

%option noyywrap

%%

[0-9]+                  { printf("%s\n", yytext); }
PUSH                    { printf("%s\n", yytext); } 
.*                      { printf("UNRECOGNIZED\n"); }    

%%

int main(void) {
    yylex();
    return 0;
}
