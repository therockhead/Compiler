%{
#include <stdio.h>
%}

%option noyywrap

DIGIT       [0-9]
NUMBER      {DIGIT}+(\.{DIGIT}+)?
ID          [a-zA-Z_][a-zA-Z0-9_]*

%%

"int"|"float"|"if"|"else"|"return"   { printf("KEYWORD: %s\n", yytext); }
{NUMBER}                             { printf("NUMBER:  %s\n", yytext); }
{ID}                                 { printf("ID:      %s\n", yytext); }
"+"|"-"|"*"|"/"|"="|"=="|"!="|"<"|">" { printf("OP:      %s\n", yytext); }
";"|"("|")"|"{"|"}"                  { printf("SYMBOL:  %s\n", yytext); }
"//".*                               { /* ignore single-line comments */ }
[ \t\r\n]+                           { /* ignore whitespace */ }
.                                    { printf("UNKNOWN: %s\n", yytext); }

%%

int main(void) {
    yylex();
    return 0;
}
