
/* ---- clever-kdf: the sizes the prototypes do not show (src/hmac.abi.h, appended by
 * tools/dist.sh). hmac_sha256 writes exactly 32 bytes to out; hmac_sha256_verify reads exactly
 * 32 bytes of tag. Every other buffer is a pointer and its length. docs/DESIGN.md, "API". */
#ifndef CLEVER_KDF_SHA256_LEN
#define CLEVER_KDF_SHA256_LEN 32
#endif
