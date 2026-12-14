%{
#include "parser.tab.h"
%}

%%

[a-zA-Z_][a-zA-Z0-9_]*   { return ID; }
[0-9]+                { return NUM; }

"+"                   { return PLUS; }
"-"                   { return MINUS; }
"*"                   { return '*'; }
"/"                   { return '/'; }
"^"                   { return POWER; }

"("                   { return LPAREN; }
")"                   { return RPAREN; }

\n                    { return NEWLINE; }
[ \t]+                ;

.                     { printf("Invalid char: %s\n", yytext); }

%%

int yywrap() { return 1; }
