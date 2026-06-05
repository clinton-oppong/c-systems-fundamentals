#include <stdio.h>

void try_to_modify(int n) {
	n = 999; /* modifies the COPY, not the original */
}

void actually_modify(int *n) {
	*n = 999; /* modifies the original through the pointer */

}

int main(void) {
 	int x = 45;

	try_to_modify(x);
	printf("after try_to_modify: %d\n", x); /* still 45 */

	actually_modify(&x);
	printf("after actually_modify: %d\n", x); /* now 999 */

return 0;

}
