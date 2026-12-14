%{
#include <stdio.h>
%}

/* Tell Flex we are only reading one file */
%option noyywrap

%%

[0-9]+          { printf("NUMBER: %s\n", yytext); }
[a-zA-Z]+       { printf("WORD:   %s\n", yytext); }
[ \t\n]+        { /* Ignore whitespace and newlines */ }
.               { printf("SYMBOL: %s\n", yytext); }

%%

int main(int argc, char **argv) {
    // Check if a filename was provided in the command line
    if (argc < 2) {
        printf("Usage: %s <input_file>\n", argv[0]);
        return 1;
    }

    // Open the file in read mode
    FILE *file = fopen(argv[1], "r");
    if (!file) {
        perror("Error opening file");
        return 1;
    }

    // Point Flex's input stream (yyin) to the opened file
    yyin = file;

    // Run the lexical analyzer
    yylex();

    // Clean up
    fclose(file);
    return 0;
}
