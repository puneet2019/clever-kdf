
/* ---- clever-kdf: the sizes the prototypes do not show (src/hkdf.abi.h, appended by
 * tools/dist.sh). hkdf_sha256_extract writes exactly 32 bytes to prk. Every other buffer is a
 * pointer and its length. docs/DESIGN.md, "API". */
#ifndef CLEVER_KDF_SHA256_LEN
#define CLEVER_KDF_SHA256_LEN 32
#endif
