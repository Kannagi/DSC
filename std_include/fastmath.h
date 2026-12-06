#ifndef __FASTMATH_H
#define __FASTMATH_H

/* Maths rapides pour la Dreamcast : float uniquement, code SH-4.
 *
 * Les fonctions de base sont en float. Les variantes suffixées 'f' sont
 * des alias vers ces mêmes fonctions (ex. sqrtf -> sqrt). */

#ifdef __cplusplus
extern "C" {
#endif

/* Trigonométrie */
float acos(float x);
float asin(float x);
float cos(float x);
float sin(float x);
float tan(float x);
void  sincos(float x, float *s, float *c);

float atan(float x);
float atan2(float y, float x);

/* Réciproque, longueurs, normalisation */
float rcp(float x);
float sqrt(float x);
float rsqrt(float x);

float length2(float x, float y);
float length3(float x, float y, float z);
float normalize2(float *x, float *y);
float normalize3(float *x, float *y, float *z);

/* Bornes / interpolation */
float fabs(float x);
float fmax(float a, float b);
float fmin(float a, float b);
float clamp(float x, float lo, float hi);
float saturate(float x);
float lerp(float a, float b, float t);
float smoothstep(float a, float b, float x);
float step(float edge, float x);

/* Arrondis / partie entière */
float floor(float x);
float ceil(float x);
float round(float x);
float trunc(float x);
float frac(float x);

/* Angles */
float wrap_angle(float a);
float angle_delta(float a, float b);

#define DEG2RAD (3.14159265358979f / 180.0f)
#define RAD2DEG (180.0f / 3.14159265358979f)

/* Divers */
float copysign(float mag, float sgn);
float sign(float x);
float fmod(float x, float y);

/* Puissances / exponentielles */
float pow2(float x);
float pow4(float x);
float exp2(float x);
float log2(float x);

/* Versions 'f' : même implémentation float. */
#define acosf     acos
#define asinf     asin
#define cosf      cos
#define sinf      sin
#define tanf      tan
#define sincosf   sincos
#define atanf     atan
#define atan2f    atan2
#define rcpf      rcp
#define sqrtf     sqrt
#define rsqrtf    rsqrt
#define length2f  length2
#define length3f  length3
#define normalize2f normalize2
#define normalize3f normalize3
#define fabsf     fabs
#define fmaxf     fmax
#define fminf     fmin
#define clampf    clamp
#define saturatef saturate
#define lerpf     lerp
#define smoothstepf smoothstep
#define stepf     step
#define floorf    floor
#define ceilf     ceil
#define roundf    round
#define truncf    trunc
#define fracf     frac
#define wrap_anglef wrap_angle
#define angle_deltaf angle_delta
#define copysignf copysign
#define signf     sign
#define fmodf     fmod
#define pow2f     pow2
#define pow4f     pow4
#define exp2f     exp2
#define log2f     log2

#ifdef __cplusplus
}
#endif

#endif /* __FASTMATH_H */
