
%{
#include <stdio.h>
%}

%%

[a-zA-Z]+ {
    int i = 0;

    while (i < yyleng) {

        if (i + 2 < yyleng &&
            yytext[i] == 'a' &&
            yytext[i + 1] == 'b' &&
            yytext[i + 2] == 'c') {

            printf("ABC");
            i += 3;
        }
        else {
            putchar(yytext[i]);
            i++;
        }
    }
}

.|\n {
    ECHO;
}

%%

int main()
{
    printf("Enter text (Ctrl+D to finish):\n");
    yylex();
    return 0;
}

int yywrap()
{
    return 1;
}
