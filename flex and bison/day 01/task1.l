%{
#include <stdio.h>
%}

%option noyywrap
// multiple line thakte pare {} er vitore
// nijer function o call kora jay
// CT te flex o thakbe
%%
[0-9]{1,10} { printf("INTEGER\n", yytext); }
[+-]?[0-9]+(\.[0-9]+)?([eE][+-]?[0-9]+)? {printf("FLOATING\n");}
[a-zA-Z_][a-zA-Z0-9_]{0,63}   { printf("ID\n", yytext); }
"+="+   { printf("PLUS-EQUAL\n"); }
"+"+   { printf("PLUS\n"); }
"-"+   { printf("MINUS\n"); }
.*     { printf("UNRECOGNIZED\n"); } 

%%

int main(void) {
    yylex();
    return 0;
}
