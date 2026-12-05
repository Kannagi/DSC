#include "dsc_test.h"
int main(void) {
    __dsc_write(1, 123);
    __dsc_write(2, __dsc_read(1) + 7);
    return 0;
}
