
%{
#include <stdio.h>
#include <string.h>
%}

%%

[A-Za-z]+ {
    if (
        strcmp(yytext, "is") == 0 ||
        strcmp(yytext, "am") == 0 ||
        strcmp(yytext, "are") == 0 ||
        strcmp(yytext, "were") == 0 ||
        strcmp(yytext, "was") == 0 ||
        strcmp(yytext, "be") == 0 ||
        strcmp(yytext, "being") == 0 ||
        strcmp(yytext, "been") == 0 ||
        strcmp(yytext, "do") == 0 ||
        strcmp(yytext, "does") == 0 ||
        strcmp(yytext, "did") == 0 ||
        strcmp(yytext, "will") == 0 ||
        strcmp(yytext, "would") == 0 ||
        strcmp(yytext, "should") == 0 ||
        strcmp(yytext, "can") == 0 ||
        strcmp(yytext, "could") == 0 ||
        strcmp(yytext, "has") == 0 ||
        strcmp(yytext, "have") == 0 ||
        strcmp(yytext, "had") == 0 ||
        strcmp(yytext, "go") == 0
    )
    {
        printf("%s - Recognized verb\n", yytext);
    }
}

[ \t\n]+   ;

.          ;

%%

int main()
{
    printf("Enter a sentence:\n");

    yylex();

    return 0;
}

int yywrap()
{
    return 1;
}
    
    