.PHONY: c asm clean fclean re

NAME = Grace

c: $(NAME).c
	gcc -Wall -Wextra -Werror $(NAME).c -o $(NAME)

asm: $(NAME).s
	nasm -f elf64 $(NAME).s -o $(NAME).o
	gcc -no-pie $(NAME).o -o $(NAME)
	rm -f $(NAME).o

clean:
	rm -f $(NAME).o

fclean: clean
	rm -f $(NAME) Grace_kid.s Grace_kid.o Grace_kid

re: fclean asm
