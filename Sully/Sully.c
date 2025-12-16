#include <fcntl.h>
#include <unistd.h>
#include <stdio.h>
#include <stdlib.h>

int main()
{
	int i = 5;
	char file[64];

	if (i < 0){
		return 0;
	}
	sprintf(file, "Sully_%d.c", i);
	int fd = open(file, O_RDWR | O_APPEND | O_CREAT, 0644);
	char *q = "#include <fcntl.h>%c#include <unistd.h>%c#include <stdio.h>%c#include <stdlib.h>%cint main()%c{%c	int i = %d;%c	char file[64];%c	if (i < 0){%c		return 0;%c	}%c	sprintf(file, %cSully_%%d.c%c, i);%c	int fd = open(file, O_RDWR | O_APPEND | O_CREAT, 0644);%c	char *q = %c%s%c;%c	dprintf(fd, q, 10, 10, 10, 10, 10, 10, i - 1, 10, 10, 10, 10, 10, 34, 34, 10, 10, 34, q, 34, 10, 10, 10, 34, 34, 10, 10);%c	char comp[100];%c	sprintf(comp, %cgcc Sully_%%d.c -o Sully_%%d && ./Sully_%%d%c, i, i, i);%c	system(comp);%c}";
	dprintf(fd, q, 10, 10, 10, 10, 10, 10, i - 1, 10, 10, 10, 10, 10, 34, 34, 10, 10, 34, q, 34, 10, 10, 10, 34, 34, 10, 10);
	char comp[100];
	sprintf(comp, "gcc Sully_%d.c -o Sully_%d && ./Sully_%d", i, i, i);
	system(comp);
}