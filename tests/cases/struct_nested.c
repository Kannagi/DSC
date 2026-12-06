struct Inner { int a; int b; };
struct Outer { int tag; struct Inner in[2]; int tail; };

__attribute__((noinline)) int walk(struct Outer *o) {
    o->in[0].a = 1;
    o->in[0].b = 2;
    o->in[1].a = 3;
    o->in[1].b = 4;
    o->tag = 10;
    o->tail = 20;
    return o->tag + o->in[0].a + o->in[0].b +
           o->in[1].a + o->in[1].b + o->tail;
}

int main(void) {
    struct Outer o;
    return walk(&o);
}
