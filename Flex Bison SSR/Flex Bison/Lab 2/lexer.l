%{
#include "token.h"    
%}

%option noyywrap

%%
[a-zA-Z_][a-zA-Z0-9_]*      return ID;
[ \t\n]                     ;
.                           return yytext[0];
%%