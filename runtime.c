#include <stddef.h>

// Memory copy functions
void *memcpy(void *dest, const void *src, size_t n) {
    unsigned char *d = dest;
    const unsigned char *s = src;
    while (n--) {
        *d++ = *s++;
    }
    return dest;
}

void *__aeabi_memcpy(void *dest, const void *src, size_t n) {
    return memcpy(dest, src, n);
}

void *__aeabi_memcpy4(void *dest, const void *src, size_t n) {
    return memcpy(dest, src, n);
}

void *__aeabi_memcpy8(void *dest, const void *src, size_t n) {
    return memcpy(dest, src, n);
}

// Abort function for exceptions (should never be called in bare metal)
void abort(void) {
    while (1) {
        // Hang forever
    }
}
