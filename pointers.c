#include <stdio.h>

int main(void) {
	int x = 42; 	/* normal integer varible */
	int *p = &x;	/* p is pointer - stores the ADDRESS of x */

	printf("value of x:	%d\n", x);
	printf("address of x:	%p\n", (void *)&x);
	printf("value of p:	%p\n", (void *)p);	/* same address */
	printf("value at *p:	%d\n", *p);		/* dereference - gives 42 */

	/* modiify x THROUGH the pointer */
	*p = 100;
	printf("\nafter *p = 100:\n");
	printf("x is now:	%d\n", x);	/* x changed! */

	return 0;

}
