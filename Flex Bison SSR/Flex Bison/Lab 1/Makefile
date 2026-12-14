all: a.exe

a.exe: lex.yy.c parser.tab.c
	gcc lex.yy.c parser.tab.c -o a.exe

lex.yy.c: lexer.l parser.tab.h
	flex lexer.l

parser.tab.c parser.tab.h: parser.y
	bison -d parser.y

clean: 
	del /F /Q lex.yy.c parser.tab.c parser.tab.h a.exe

run: clean a.exe
	.\a.exe

.PHONY: all run clean
