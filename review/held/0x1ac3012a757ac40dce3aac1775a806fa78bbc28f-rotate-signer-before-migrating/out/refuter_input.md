# The author proposes: not-affected

This Pool recovers no signature: its code never calls the ecrecover precompile (address 1). Prover claims are checked by a Merkle proof of the message against the rollup outbox's epoch root, hashed with SHA-256 (precompile 2), and the other calls go to the portal, subsidy manager, fee store and rollup interfaces. The bytecode has none of the byte sequences that call precompile 1 with a constant target, and all 24 STATICCALLs in the runtime code read at block 26,438,999 target either an interface address taken from storage, immutables or arguments, or precompile 2 (offset 0x2d48: PUSH1 0x02). Registration is owner-only and no signed message enters any function. The old row's lead (Aztec committee attestations in ValidatorSelectionLib and SignatureLib) is code of the rollup at 0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962, a different address with its own row; this contract only reads its proven checkpoint.

# The author's checks, as run

- [ok] noecrec: no PUSH1 0x01 GAS STATICCALL sequence, the usual compiled call to the ecrecover precompile
    {"bytecode": "0x1ac3012a757ac40dce3aac1775a806fa78bbc28f", "has": "60015afa", "absent": true}
    found: absent in 14,926 bytes
- [ok] nogasecrec: no 3,000-gas constant (PUSH2 0x0bb8) for a fixed-gas precompile call
    {"bytecode": "0x1ac3012a757ac40dce3aac1775a806fa78bbc28f", "has": "610bb8", "absent": true}
    found: absent in 14,926 bytes
- [ok] sha256: the one precompile call in the code sets up PUSH1 0x02 as its target: SHA-256, used to hash the outbox message
    {"bytecode": "0x1ac3012a757ac40dce3aac1775a806fa78bbc28f", "has": "60028360405161"}
    found: present in 14,926 bytes
- [ok] merkle: a prover claim is accepted on a Merkle membership proof of the SHA-256 message hash, not a signature
    {"source": "0x1ac3012a757ac40dce3aac1775a806fa78bbc28f", "file": "src/periphery/ProverClaimLib.sol", "lines": [111, 113], "has": "MerkleLib.verifyMembership("}
    found: src/periphery/ProverClaimLib.sol lines 111-113: MerkleLib.verifyMembership( _claim.path, Hash.sha256ToField(message), _claim.subsidyContext.messageLeafIndex, epochRoot 
- [ok] root: the Merkle root comes from the rollup outbox
    {"source": "0x1ac3012a757ac40dce3aac1775a806fa78bbc28f", "file": "src/periphery/ProverClaimLib.sol", "line": 97, "has": "bytes32 epochRoot = _outbox.getRootData(Epoch.wrap(_claim.subsidyContext.epochNumber));"}
    found: src/periphery/ProverClaimLib.sol lines 97-97: bytes32 epochRoot = _outbox.getRootData(Epoch.wrap(_claim.subsidyContext.epochNumber));
- [ok] outbox: the outbox this Pool reads
    {"call": "0x1ac3012a757ac40dce3aac1775a806fa78bbc28f", "fn": "OUTBOX()(address)", "is": "0xc9698B7AdEf9ee63F3Bf5cFF38086e4E836579f0"}
    found: 0xc9698b7adef9ee63f3bf5cff38086e4e836579f0
- [ok] register: portals are registered by the owner directly, not by a signed message
    {"source": "0x1ac3012a757ac40dce3aac1775a806fa78bbc28f", "file": "src/periphery/Pool.sol", "line": 120, "has": "function registerPortal(ITippedPortal _portal) external onlyOwner {"}
    found: src/periphery/Pool.sol lines 120-120: function registerPortal(ITippedPortal _portal) external onlyOwner {
- [ok] rollup: the rollup is a separate address
    {"call": "0x1ac3012a757ac40dce3aac1775a806fa78bbc28f", "fn": "ROLLUP()(address)", "is": "0xAe2001f7e21d5EcABf6234E9FDd1E76F50F74962"}
    found: 0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962
- [ok] rollupcode: the rollup is a deployed contract of its own
    {"code": "0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962", "is": "contract"}
    found: contract, 24,054 bytes
