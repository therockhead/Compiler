%{
#include<stdio.h>
%}

%option noyywrap

%%

"+"|"-"|"*"|"/"                           {printf("Operator: %s\n", yytext);}
[+-]?[0-9]*                           {printf("Integer: %s\n", yytext);}
[+-]?[0-9]*(.[0-9]+)?([eE][+-]?[0-9]+)?   {printf("Complex Floating point Number: %s\n", yytext);}
PUSH                                      {printf("%s\n", yytext);}
[a-zA-Z_][a-zA-Z0-9]{0,62}                {printf("Variables: %s\n",yytext);}
.*                                        {printf("UNRECOGNIZED\n");}

%%

int main(){
  yylex();
}
