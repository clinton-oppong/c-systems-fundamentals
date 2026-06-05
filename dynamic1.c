/* dynamic1.c */
#include <stdio.h>
#include <stdlib.h>

int main()
{
 char *numbers;

numbers = malloc(32);
printf("what is your favorite number?\n");
scanf("%s", numbers);
printf("%s, Wow that mine too", numbers);
free(numbers);

return 0;
}

