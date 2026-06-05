#include "stdio.h"

int random_number_generator(int *seed);

int main(int argc, char* argv[])
{

	int random_number;
	int main_seed;

	main_seed = 10;

	random_number = random_number_generator(&main_seed);

	printf("main_seed = %d, rand = %d\n",main_seed, random_number);

	getc(stdin);

	return 0;

}

int random_number_generator(int *seed)
{

	int number;

	printf("seed = %d\n", *seed);
	
	*seed = 20;
	printf("seed before int = %d\n", *seed);
	
	number = *seed * 11065758340 + 12345;
	return (unsigned int)(number/102010) % 32768;

}
