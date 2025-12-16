#include <fcntl.h>
#include <unistd.h>
#include <stdio.h>
#define msg "#include <fcntl.h>%c#include <unistd.h>%c#include <stdio.h>%c#define msg %c%s%c%c#define code int main(){int fd = open(%cGrace_kid.c%c, O_RDWR | O_APPEND | O_CREAT, 0644);char *q = msg;dprintf(fd, q, 10, 10, 10, 34, q, 34, 10, 34, 34, 10, 10, 47, 42, 10, 10, 42, 47, 10, 10);close(fd);}%c#define program code%c%c%c%c	pito%c%c%c%cprogram"
#define code int main(){int fd = open("Grace_kid.c", O_RDWR | O_APPEND | O_CREAT, 0644);char *q = msg;dprintf(fd, q, 10, 10, 10, 34, q, 34, 10, 34, 34, 10, 10, 47, 42, 10, 10, 42, 47, 10, 10);close(fd);}
#define program code
/*
	pito
*/
program