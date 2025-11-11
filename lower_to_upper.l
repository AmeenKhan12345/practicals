/* Ameen Khan 22070521007 */
%{
#include <stdio.h>
#include <ctype.h>

char convert(char c) {
    if (c >= 'a' && c <= 'z') {
        return c - 'a' + 'A';
    } else if (c >= 'A' && c <= 'Z') {
        return c - 'A' + 'a';
    } else {
        return c;
    }
}
%}

%%

[a-zA-Z]    { putchar(convert(yytext[0])); }
.           { putchar(yytext[0]); }

%%

int main() {
    yylex();
    return 0;
}

int yywrap() {
    return 1;
}

