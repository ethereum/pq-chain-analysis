# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
EDCX NFT minting stops if its platform signer moves to real code

Contract: EDCXNFT 0x2fec7febed2868fe005ba616f2a3f9154fc16e85
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2fec7febed2868fe005ba616f2a3f9154fc16e85#code)

Why this severity: Nothing breaks unless the platform signer moves to real code, and the owner can replace that key first.

What happens: EDCX NFT mints a token to the caller only with a signature from the platform's stored signer key, recovered with ECDSA. If that key's account moves to real code, every mint fails; an EIP-7702 delegation keeps working. The owner can replace the key.

What the team can do: Replace the minting signer with setSigner before moving the signer's account to real code.

Evidence:
- [mint](https://etherscan.io/address/0x2fec7febed2868fe005ba616f2a3f9154fc16e85#code) recovers the signature with ECDSA and requires the result to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x2fec7febed2868fe005ba616f2a3f9154fc16e85#code) lets the owner, an account without code, install a new signer.

# Sentences of What happens

- what-1: EDCX NFT mints a token to the caller only with a signature from the platform's stored signer key, recovered with ECDSA.  (checks: ecdsa, compare, platform, signer)
- what-2: If that key's account moves to real code, every mint fails; an EIP-7702 delegation keeps working.  (checks: ecdsa, compare)
- what-3: The owner can replace the key.  (checks: rotate, owner)

# Other parts and their checks

- evidence-1: checks ecdsa, compare
- evidence-2: checks rotate, owner, owner-eoa
- justification: checks ecdsa, compare, rotate, owner, owner-eoa
- action: checks rotate, owner, platform
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: mint recovers the signer with ECDSA
    {"source": "0x2fec7febed2868fe005ba616f2a3f9154fc16e85", "file": "contracts/EDCXNFT.sol", "line": 65, "has": "address recoveredSigner = ethSignedHash.recover(signature);"}
    found: contracts/EDCXNFT.sol lines 65-65: address recoveredSigner = ethSignedHash.recover(signature);
- [ok] compare: the recovered address must equal the stored signer
    {"source": "0x2fec7febed2868fe005ba616f2a3f9154fc16e85", "file": "contracts/EDCXNFT.sol", "line": 66, "has": "require(recoveredSigner == signer, \"Invalid signature\");"}
    found: contracts/EDCXNFT.sol lines 66-66: require(recoveredSigner == signer, "Invalid signature");
- [ok] rotate: the owner can replace the stored signer
    {"source": "0x2fec7febed2868fe005ba616f2a3f9154fc16e85", "file": "contracts/EDCXNFT.sol", "lines": [82, 85], "has": "function setSigner(address newSigner) external onlyOwner {"}
    found: contracts/EDCXNFT.sol lines 82-85: function setSigner(address newSigner) external onlyOwner { require(newSigner != address(0), "Invalid signer"); address o
- [ok] platform: the source describes the signer as the platform's signing address
    {"source": "0x2fec7febed2868fe005ba616f2a3f9154fc16e85", "file": "contracts/EDCXNFT.sol", "line": 23, "has": "\u5e73\u53f0\u7b7e\u540d\u5730\u5740"}
    found: contracts/EDCXNFT.sol lines 23-23: /// @notice 平台签名地址（用于验证铸造授权）
- [ok] signer: the stored signer at the block
    {"call": "0x2fec7febed2868fe005ba616f2a3f9154fc16e85", "fn": "signer()(address)", "is": "0xd6f812c3971f510878a8d476de92bf8e3b65866b"}
    found: 0xd6f812c3971f510878a8d476de92bf8e3b65866b
- [ok] signer-eoa: the signer's account has no code at the block
    {"code": "0xd6f812c3971f510878a8d476de92bf8e3b65866b", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner that can call setSigner
    {"call": "0x2fec7febed2868fe005ba616f2a3f9154fc16e85", "fn": "owner()(address)", "is": "0x9d46b73efcbd97629bb8933385455d3a19afb423"}
    found: 0x9d46b73efcbd97629bb8933385455d3a19afb423
- [ok] owner-eoa: the owner's account has no code at the block
    {"code": "0x9d46b73efcbd97629bb8933385455d3a19afb423", "is": "empty"}
    found: empty, 0 bytes
