#include <stdio.h>
#include <string.h> /* for strlen, strcpy, strcmp */

int main(void){
	char name[8] = "Flint";
	char greeting[20];
	
	/* print the string */
	printf("name: %s\n", name);
	
	/* lenght - does NOT count the '\0' */
	printf("lenght: %zu\n", strlen(name));

	/* copy - destination must be big enough */
	strcpy(greeting, "Hello, ");
	printf("greeting: %s\n", greeting);

	/* compare -returns 0 if equals */
	char a[] = "pineapple";
	char b[] = "pineapple";
	if (strcmp(a, b) == 0) {
		printf("string are equal\n");
	}

	/* print each character individually */
	for (int i = 0; name[i] != '\0'; i++) { 
		printf("name[%d] = '%c' (ASCII %d)\n", i, name[i], name[i]);

	}
	
	return 0;
	
}

