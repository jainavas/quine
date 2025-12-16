#include <stdio.h>
void holo()
{
char *q = "#include <stdio.h>%cvoid holo()%c{%cchar *q = %c%s%c;%cprintf(q, 10, 10, 10, 34, q, 34, 10, 10, 10, 47, 42, 10, 10, 42, 47, 10, 10, 10, 47, 42, 10, 10, 42, 47, 10, 10, 10);%c}%c%c%c%c	holo1%c%c%c%cint main()%c{%c%c%c%c	patata%c%c%c%cholo();%c}";
printf(q, 10, 10, 10, 34, q, 34, 10, 10, 10, 47, 42, 10, 10, 42, 47, 10, 10, 10, 47, 42, 10, 10, 42, 47, 10, 10, 10);
}
/*
	holo1
*/
int main()
{
/*
	patata
*/
holo();
}