-- Dilithium5 (ML-DSA-87) public keys are 2592 bytes (5184 hex chars), which exceeds
-- PostgreSQL's 2704-byte B-tree index entry limit. Enforce uniqueness on the SHA-256
-- digest of the stored public key instead.
DROP INDEX IF EXISTS users_btq_key;
CREATE UNIQUE INDEX users_btq_key ON users (digest(dilithium_pubkey, 'sha256')) WHERE dilithium_pubkey IS NOT NULL;
