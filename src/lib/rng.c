#include "rng.h"

#include <stdlib.h>

float rng_f(void)
{
	return (float)rand() / (float)RAND_MAX;
}

