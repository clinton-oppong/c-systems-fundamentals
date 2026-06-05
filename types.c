#include <stdio.h>


int main(void) {
	/* integers */
	char 	a = 65;		/* 1 bytes - -128 to 127 */
	short	b = 1000;	/* 2 bytes - -32768 to 32767 */
	int	c = 100000;	/* 4 bytes - ~-2 billio to 2 billion */
	long	d = 100000000L; /* 8 bytes on Apple Silicon */
	char	Z = 90;		/* Assignment by AI */

	/*unsigned - no negative numbers, double the positive range */
	unsigned int e = 4000000000U;
	
	/* floating point */
	float 	f = 3.14f;		/* 4 bytes - -7 decimal digits precision */
	double  g = 3.1415929265; 	/* 8 bytes - -15 decimal digits precision */
	
	/* flaoting point */
	printf("char: 	%zu bytes\n", sizeof(char));
	printf("short: 	%zu bytes\n", sizeof(short));
	printf("int: 	%zu bytes\n", sizeof(int));
	printf("long: 	%zu bytes\n", sizeof(long));
	printf("float:	%zu bytes\n", sizeof(float));
	printf("double:	%zu bytes\n", sizeof(double));

	/* print values */
	printf("\na = %d\n", a);	/* %d = integer */
	printf("b  = %d\n", b);
	printf("c = %d\n", c); 
	printf("d = %ld\n", d);		/* %ld = long integer */	
	printf("f = %f\n", f);		/* %f  = float */
	printf("g = %.8f\n", g);	/* .8 = 8 decimal place */

	printf("Z = %d\n" , Z);		/* Assignment by AI */
	printf("Z = %c\n" , Z);		/* Assignment by AI */

	return 0;  
}
