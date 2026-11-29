#include <stddef.h>
#include <stdio.h>
#include <termios.h>

#if !defined(__linux__) || !defined(__GLIBC__)
#error This probe requires Linux glibc headers
#endif

int main(void)
{
    /* Same field order as the managed layout report. */
    printf("%zu\n%zu\n%zu\n%zu\n%zu\n%zu\n%zu\n%zu\n%zu\n%zu\n",
           sizeof(struct termios),
           offsetof(struct termios, c_iflag), offsetof(struct termios, c_oflag),
           offsetof(struct termios, c_cflag), offsetof(struct termios, c_lflag),
           offsetof(struct termios, c_line), offsetof(struct termios, c_cc),
           offsetof(struct termios, c_ispeed), offsetof(struct termios, c_ospeed),
           sizeof(((struct termios *)0)->c_cc));
    return 0;
}
