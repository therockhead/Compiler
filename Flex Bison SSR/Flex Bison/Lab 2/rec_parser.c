#include <stdio.h>
#include <stdlib.h>
#include "token.h"

int look; //lookahead char

void S(void);

void error(void) {
    if(look == 0) {
        printf("Syntax error: unc=expected end of input\n");
    }
    else {
        printf("Syntax error at '%s'\n", yytext);
    }

    exit(1);
}

void operand(void) {
    if(look == ID || look == NUM) {
        match(look);
    }
}


int main() {
    char line[200];
    FILE *fp = fopen("input.txt", "r");
    
    if(fp == NULL) {
        printf("Cannot open input.txt\n");
        return 1;
    }

    if(fgets(line, sizeof(line), fp) == NULL) {
        printf("input.txt is empty.\n");
        return 1;
    }
    
    fclose(fp);
    //printf("Input: %s", line);

    yy_scan_string(line);
    look = yylex();
    S();

    if(look == 0) {
        printf("Accepted\n");
    }
}