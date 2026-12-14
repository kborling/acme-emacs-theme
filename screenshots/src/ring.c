/* ring.c - a fixed-size ring buffer of bytes */

#include <stdbool.h>
#include <stddef.h>
#include <string.h>

#define RING_CAP 4096

typedef struct {
    unsigned char data[RING_CAP];
    size_t head;                /* next byte to read */
    size_t len;                 /* bytes stored */
} ring;

static inline size_t ring_free(const ring *r)
{
    return RING_CAP - r->len;
}

/* Append up to N bytes from SRC; return how many fit. */
size_t ring_write(ring *r, const void *src, size_t n)
{
    const unsigned char *p = src;
    size_t room = ring_free(r);

    if (n > room)
        n = room;
    for (size_t i = 0; i < n; i++)
        r->data[(r->head + r->len + i) % RING_CAP] = p[i];
    r->len += n;
    return n;
}

bool ring_read_line(ring *r, char *out, size_t max)
{
    for (size_t i = 0; i < r->len && i + 1 < max; i++) {
        char c = r->data[(r->head + i) % RING_CAP];
        if (c == '\n') {
            out[i] = '\0';
            r->head = (r->head + i + 1) % RING_CAP;
            r->len -= i + 1;
            return true;
        }
        out[i] = c;
    }
    return false;               /* TODO: report overlong lines */
}
