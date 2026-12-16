# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SECTokenClaim: replace the signer before its account takes real code

Contract: SECTokenClaim 0x2d38968c159f86ccf44894e2889c86a3d09e8eb8
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2d38968c159f86ccf44894e2889c86a3d09e8eb8#code)

Why this severity: Nothing breaks unless the signer moves its account to real code, and the owner can replace it first.

What happens: SECTokenClaim releases SEC tokens on an ECDSA signature from the signer it stores; claims are open and it holds no SEC tokens. If that account takes real code its signatures are refused; an EIP-7702 delegation still works. The owner is also the signer and can replace that key with setSigner.

What the team can do: Replace the signer with setSigner before moving the current signer's account to real code.

Evidence:
- [claim](https://etherscan.io/address/0x2d38968c159f86ccf44894e2889c86a3d09e8eb8#code) recovers the signature with ECDSA and accepts only the signer it stores; no ERC-1271 path exists, and the contract holds no SEC tokens.
- [setSigner](https://etherscan.io/address/0x2d38968c159f86ccf44894e2889c86a3d09e8eb8#code) changes the signer, and only the owner can call it; the owner is [0x87b9…49d2](https://etherscan.io/address/0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2).
- The signer at the block is the same [0x87b9…49d2](https://etherscan.io/address/0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2), an account with an EIP-7702 delegation, which keeps working.

# Sentences of What happens

- what-1: SECTokenClaim releases SEC tokens on an ECDSA signature from the signer it stores; claims are open and it holds no SEC tokens.  (checks: recover, match, open, token-balance, token-symbol, token-address, pays)
- what-2: If that account takes real code its signatures are refused; an EIP-7702 delegation still works.  (checks: recover, match, signer, signer-code, ecrecover)
- what-3: The owner is also the signer and can replace that key with setSigner.  (checks: owner, signer, setter, setter-write, onlyowner, owner-nonce)

# Other parts and their checks

- evidence-1: checks recover, match, pays, no-1271, no-1271-legacy, token-balance, token-symbol, token-address
- evidence-2: checks setter, setter-write, onlyowner, owner
- evidence-3: checks signer, owner, signer-code
- justification: checks ecrecover, match, signer, signer-code, setter, onlyowner, owner, owner-nonce
- action: checks setter, setter-write, onlyowner, owner, signer, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: claim recovers the signer from the signature with ECDSA
    {"source": "0x2d38968c159f86ccf44894e2889c86a3d09e8eb8", "file": "SECTokenClaim.sol", "line": 73, "has": "address recovered = ethHash.recover(signature);"}
    found: SECTokenClaim.sol lines 73-73: address recovered = ethHash.recover(signature);
- [ok] match: claim accepts only the address stored in signer
    {"source": "0x2d38968c159f86ccf44894e2889c86a3d09e8eb8", "file": "SECTokenClaim.sol", "line": 74, "has": "require(recovered == signer, \"Invalid signature\");"}
    found: SECTokenClaim.sol lines 74-74: require(recovered == signer, "Invalid signature");
- [ok] ecrecover: the recovery calls the ecrecover precompile directly with all gas
    {"source": "0x2d38968c159f86ccf44894e2889c86a3d09e8eb8", "file": "SECTokenClaim.sol", "line": 20, "has": "return ecrecover(hash, v, r, s);"}
    found: SECTokenClaim.sol lines 20-20: return ecrecover(hash, v, r, s);
- [ok] pays: claim transfers the contract's SEC tokens to the caller
    {"source": "0x2d38968c159f86ccf44894e2889c86a3d09e8eb8", "file": "SECTokenClaim.sol", "line": 86, "has": "require(secToken.transfer(msg.sender, amount), \"Token transfer failed\");"}
    found: SECTokenClaim.sol lines 86-86: require(secToken.transfer(msg.sender, amount), "Token transfer failed");
- [ok] setter: setSigner is owner-only and replaces the stored signer
    {"source": "0x2d38968c159f86ccf44894e2889c86a3d09e8eb8", "file": "SECTokenClaim.sol", "lines": [109, 113], "has": "function setSigner(address newSigner) external onlyOwner"}
    found: SECTokenClaim.sol lines 109-113: function setSigner(address newSigner) external onlyOwner { require(newSigner != address(0), "Invalid address"); signer =
- [ok] setter-write: setSigner writes the new signer into storage
    {"source": "0x2d38968c159f86ccf44894e2889c86a3d09e8eb8", "file": "SECTokenClaim.sol", "line": 111, "has": "signer = newSigner;"}
    found: SECTokenClaim.sol lines 111-111: signer = newSigner;
- [ok] onlyowner: only the stored owner passes the onlyOwner check
    {"source": "0x2d38968c159f86ccf44894e2889c86a3d09e8eb8", "file": "SECTokenClaim.sol", "lines": [50, 53], "has": "require(msg.sender == owner, \"Not owner\");"}
    found: SECTokenClaim.sol lines 50-53: modifier onlyOwner() { require(msg.sender == owner, "Not owner"); _; }
- [ok] owner: the owner at the block is 0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2
    {"call": "0x2d38968c159f86ccf44894e2889c86a3d09e8eb8", "fn": "owner()(address)", "is": "0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2"}
    found: 0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2
- [ok] signer: the stored signer at the block is 0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2
    {"call": "0x2d38968c159f86ccf44894e2889c86a3d09e8eb8", "fn": "signer()(address)", "is": "0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2"}
    found: 0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2
- [ok] owner-nonce: the owner account has sent transactions and is live at the block
    {"nonce": "0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2", "is": 296}
    found: 296
- [ok] signer-code: the signer account holds an EIP-7702 delegation that keeps recovering
    {"code": "0x87b9195714c3dc48f8ccfb5b70c69ca883a749d2", "is": "delegation", "target": "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"}
    found: delegation, 23 bytes, delegated to 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b
- [ok] open: claims are open at the block
    {"call": "0x2d38968c159f86ccf44894e2889c86a3d09e8eb8", "fn": "claimsOpen()(bool)", "is": true}
    found: True
- [ok] token-address: the token contract the claim pays from is 0x9b81520008cdb9609fe3cc2ca3769a633402ca3e
    {"call": "0x2d38968c159f86ccf44894e2889c86a3d09e8eb8", "fn": "secToken()(address)", "is": "0x9b81520008cdb9609fe3cc2ca3769a633402ca3e"}
    found: 0x9b81520008cdb9609fe3cc2ca3769a633402ca3e
- [ok] token-symbol: the token contract's symbol is SEC
    {"call": "0x9b81520008cdb9609fe3cc2ca3769a633402ca3e", "fn": "symbol()(string)", "is": "SEC"}
    found: SEC
- [ok] token-balance: the claim contract holds no SEC tokens at the block
    {"call": "0x9b81520008cdb9609fe3cc2ca3769a633402ca3e", "fn": "balanceOf(address)(uint256)", "args": ["0x2d38968c159f86ccf44894e2889c86a3d09e8eb8"], "is": 0}
    found: 0
- [ok] no-1271: the runtime code has no ERC-1271 isValidSignature selector
    {"bytecode": "0x2d38968c159f86ccf44894e2889c86a3d09e8eb8", "has": "1626ba7e", "absent": true}
    found: absent in 8,779 bytes
- [ok] no-1271-legacy: the runtime code has no legacy isValidSignature selector
    {"bytecode": "0x2d38968c159f86ccf44894e2889c86a3d09e8eb8", "has": "20c13b0b", "absent": true}
    found: absent in 8,779 bytes
