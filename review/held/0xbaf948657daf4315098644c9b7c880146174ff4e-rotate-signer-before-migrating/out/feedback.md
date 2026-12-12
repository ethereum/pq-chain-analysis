# Sent back by the final reader

The refuter agreed on the mechanism but showed the card cannot publish as written: the code is verified on Blockscout (bytecode hash matches), so the name must be ClaimIssuer with a source check for name, the 'not revoked' sentence needs ClaimIssuer.sol:65, and the card should carry source checks with evidence_level source. Feedback written for a fresh author.

# The refuter's objections

- contract.name: the card leaves it empty ('unnamed'), but the verified source at this address (Blockscout, fully verified, deployed bytecode keccak 0x47284d29... equals the code at the block) names it ClaimIssuer; tools/verify.py fails a name that differs from the tool's without a check marked `for: [name]`, so the card should carry contract.name: ClaimIssuer with a source check of `contract ClaimIssuer is IClaimIssuer, Identity`.
- evidence-1: 'then that the signature is not revoked' is backed by no check (cmp, purpose1, ec and prefix cover the hash, purpose 3, ecrecover and the prefix only); with the verified source readable, a source check of ClaimIssuer.sol:65 (`keyHasPurpose(hashedAddr, 3) && (isClaimRevoked(sig) == false)`) should back it.
- evidence-2 and evidence_level: the card says code: verified but rests on bytecode; the verified source is readable at Blockscout (Sourcify v2 has no match; Etherscan not checked, it answers 403 here), so the card should carry source checks (ClaimIssuer.sol:53-65; Identity.sol:477-493, 28-32, 181-187) and evidence_level: source, and 'so it can still sign' needs a check too (the family replay 0x3d70bbd1... run eip8151_signer_delegated, or a ref to the EIP).

# Parts the refuter says do not hold

(none)
