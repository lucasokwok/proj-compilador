# proj-compilador

rm -f parser.tab.c parser.tab.h lex.yy.c compilador
bison -d parser.y
flex flex.l
gcc -o compilador parser.tab.c lex.yy.c -lfl
./compilador input.txt