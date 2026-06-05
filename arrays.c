#include <stdio.h>

int main(void) {
	int nums[5] = {10, 20, 30, 40, 55}; /* 5 ints = 20 bytes */
	int *p = nums;		/* valid - p points to nums[0] */

	/* access by index */
	printf("nums[0] = %d\n", nums[0]);
	printf("nums[4] = %d\n", nums[4]);

	/* array name IS a pointer to the first element */
	printf("address of nums[0]: %p\n", (void *)nums);
	printf("address of nums[1]: %p\n", (void *)&nums[1]);
	
	printf("%d\n", p[0]);	/* 10 - same as num[0] */
	printf("%d\n", p[1]);	/* 20 - same as num[1] */
	printf("%d\n", *(p+1));	/* 20 - pointer arthmetic */
	printf("%d\n", nums[10]);

	/* iterate */
	for (int i = 0; i < 5; i++) {
		printf("nums[%d] = %d\n", i, nums[i]);
	}
	
	return 0;
}
