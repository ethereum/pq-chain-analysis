# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
REP FLEX NFT mints stop if its signer moves to real code unrotated

Contract: REPERC721Upgradeable 0xa5ea5e2a5e40cb78494356fe7474d4376ed9b107
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x293549697bae5515d650c9fcbd68d46901c0e0a9#code)

Why this severity: Breaks only if the signer moves its account to real code; the admin can add a new signer first.

What happens: This NFT mints only with an ECDSA signature from an account holding its signer role. It is not paused and no tokens exist yet. If the signer's account takes real code, minting stops; an EIP-7702 delegation keeps working.

What the team can do: Add a new signer with addSigner and remove the old one before moving the signer's account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x293549697bae5515d650c9fcbd68d46901c0e0a9#code) recovers each mint signature with ECDSA and requires the signer role.
- An [admin](https://etherscan.io/address/0x293549697bae5515d650c9fcbd68d46901c0e0a9#code) can add and remove signers with addSigner and removeSigner.

# Sentences of What happens

- what-1: This NFT mints only with an ECDSA signature from an account holding its signer role.  (checks: mint-one, mint-batch, recover-one, role-one, recover-batch, role-batch, ecrecover)
- what-2: It is not paused and no tokens exist yet.  (checks: paused, supply)
- what-3: If the signer's account takes real code, minting stops; an EIP-7702 delegation keeps working.  (checks: recover-one, role-one, ecrecover, signer-role, signer-code)

# Other parts and their checks

- evidence-1: checks recover-one, role-one, recover-batch, role-batch
- evidence-2: checks add, remove, admin-role
- justification: checks recover-one, role-one, add, remove, admin-role, admin-code
- action: checks add, remove, admin-role, admin-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] mint-one: mintWithSignature verifies a signed request before it mints
    {"source": "0x293549697bae5515d650c9fcbd68d46901c0e0a9", "file": "src/REPERC721Upgradeable.sol", "lines": [254, 259], "has": "_verifyAndConsume(req, sig, uri_);"}
    found: src/REPERC721Upgradeable.sol lines 254-259: function mintWithSignature( MintRequest calldata req, bytes calldata sig, string calldata uri_ ) external payable nonRee
- [ok] mint-batch: batchMintWithSignature verifies a signed request before it mints
    {"source": "0x293549697bae5515d650c9fcbd68d46901c0e0a9", "file": "src/REPERC721Upgradeable.sol", "lines": [294, 299], "has": "_verifyAndConsumeBatch(req, sig, uris);"}
    found: src/REPERC721Upgradeable.sol lines 294-299: function batchMintWithSignature( BatchMintRequest calldata req, bytes calldata sig, string[] calldata uris ) external pa
- [ok] recover-one: the mint signature is recovered with ECDSA
    {"source": "0x293549697bae5515d650c9fcbd68d46901c0e0a9", "file": "src/REPERC721Upgradeable.sol", "line": 503, "has": "address recovered = ECDSA.recover(digest, sig);"}
    found: src/REPERC721Upgradeable.sol lines 503-503: address recovered = ECDSA.recover(digest, sig);
- [ok] role-one: the recovered address must hold the signer role
    {"source": "0x293549697bae5515d650c9fcbd68d46901c0e0a9", "file": "src/REPERC721Upgradeable.sol", "line": 504, "has": "if (!hasRole(SIGNER_ROLE, recovered)) revert InvalidSigner();"}
    found: src/REPERC721Upgradeable.sol lines 504-504: if (!hasRole(SIGNER_ROLE, recovered)) revert InvalidSigner();
- [ok] recover-batch: the batch mint signature is recovered with ECDSA
    {"source": "0x293549697bae5515d650c9fcbd68d46901c0e0a9", "file": "src/REPERC721Upgradeable.sol", "line": 549, "has": "address recovered = ECDSA.recover(digest, sig);"}
    found: src/REPERC721Upgradeable.sol lines 549-549: address recovered = ECDSA.recover(digest, sig);
- [ok] role-batch: the batch signer must hold the signer role
    {"source": "0x293549697bae5515d650c9fcbd68d46901c0e0a9", "file": "src/REPERC721Upgradeable.sol", "line": 550, "has": "if (!hasRole(SIGNER_ROLE, recovered)) revert InvalidSigner();"}
    found: src/REPERC721Upgradeable.sol lines 550-550: if (!hasRole(SIGNER_ROLE, recovered)) revert InvalidSigner();
- [ok] ecrecover: ECDSA.recover calls the ecrecover precompile, with no ERC-1271 path
    {"source": "0x293549697bae5515d650c9fcbd68d46901c0e0a9", "file": "lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol", "line": 142, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 142-142: address signer = ecrecover(hash, v, r, s);
- [ok] add: an ADMIN_ROLE holder can grant the signer role
    {"source": "0x293549697bae5515d650c9fcbd68d46901c0e0a9", "file": "src/REPERC721Upgradeable.sol", "lines": [226, 227], "has": "function addSigner(address account) external onlyRole(ADMIN_ROLE) {"}
    found: src/REPERC721Upgradeable.sol lines 226-227: function addSigner(address account) external onlyRole(ADMIN_ROLE) { _grantRole(SIGNER_ROLE, account);
- [ok] remove: an ADMIN_ROLE holder can revoke the signer role
    {"source": "0x293549697bae5515d650c9fcbd68d46901c0e0a9", "file": "src/REPERC721Upgradeable.sol", "lines": [231, 232], "has": "function removeSigner(address account) external onlyRole(ADMIN_ROLE) {"}
    found: src/REPERC721Upgradeable.sol lines 231-232: function removeSigner(address account) external onlyRole(ADMIN_ROLE) { _revokeRole(SIGNER_ROLE, account);
- [ok] admin-role: 0x12475759...22ab holds ADMIN_ROLE at the block
    {"call": "0xa5ea5e2a5e40cb78494356fe7474d4376ed9b107", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775", "0x12475759540eba8f9cbc8ab37b22ac3e79a122ab"], "is": "true"}
    found: True
- [ok] admin-code: the admin is an account without code, presumed live
    {"code": "0x12475759540eba8f9cbc8ab37b22ac3e79a122ab", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-role: 0x2dfa882e...a187 holds SIGNER_ROLE at the block
    {"call": "0xa5ea5e2a5e40cb78494356fe7474d4376ed9b107", "fn": "hasRole(bytes32,address)(bool)", "args": ["0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70", "0x2dfa882ed25d5b740ce8d046f47317f019f1a187"], "is": "true"}
    found: True
- [ok] signer-code: the signer has no code yet, so its signatures still recover
    {"code": "0x2dfa882ed25d5b740ce8d046f47317f019f1a187", "is": "empty"}
    found: empty, 0 bytes
- [ok] paused: minting is not paused at the block
    {"call": "0xa5ea5e2a5e40cb78494356fe7474d4376ed9b107", "fn": "paused()(bool)", "is": "false"}
    found: False
- [ok] supply: no tokens exist at the block
    {"call": "0xa5ea5e2a5e40cb78494356fe7474d4376ed9b107", "fn": "totalSupply()(uint256)", "is": "0"}
    found: 0
