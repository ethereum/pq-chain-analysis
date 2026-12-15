# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Settlement router refuses listed signers whose accounts take real code

Contract: KyoSettlementRouter 0x2cc5e7aaedbd450340049f387d2655954ac3f8f7
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x2cc5e7aaedbd450340049f387d2655954ac3f8f7#code)

Why this severity: Breaks only if a trusted key's account takes real code; the owner can replace that key first.

What happens: This router answers signature checks made in its name: it accepts an ECDSA signature from its owner or from an identity signer it lists. A listed signer whose account takes real code stops counting; only the owner is also asked through its own code. It is paused, which does not stop this check.

What the team can do: Replace an identity signer with setIdentitySigner before its account takes real code; an owner moving to code must answer isValidSignature.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x2cc5e7aaedbd450340049f387d2655954ac3f8f7#code) recovers an ECDSA signature and accepts the owner or a listed identity signer.
- The [owner](https://etherscan.io/address/0x7b99bed47a9faba58a431d5456d5edfde012d3a3), an account without code, can list or remove identity signers and hand over ownership.

# Sentences of What happens

- what-1: This router answers signature checks made in its name: it accepts an ECDSA signature from its owner or from an identity signer it lists.  (checks: sigfn, match, ecrecover)
- what-2: A listed signer whose account takes real code stops counting; only the owner is also asked through its own code.  (checks: match, fallback)
- what-3: It is paused, which does not stop this check.  (checks: paused, sigfn)

# Other parts and their checks

- evidence-1: checks sigfn, match, ecrecover
- evidence-2: checks owner, ownercode, ownernonce, setter, transfer
- justification: checks match, setter, transfer
- action: checks setter, fallback, owner, ownercode
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] sigfn: isValidSignature, with no pause guard, recovers the signer of the hash
    {"source": "0x2cc5e7aaedbd450340049f387d2655954ac3f8f7", "file": "KyoSettlementRouter.sol", "lines": [281, 282], "has": "address signer = _recoverEOASigner(hash, signature);"}
    found: KyoSettlementRouter.sol lines 281-282: function isValidSignature(bytes32 hash, bytes calldata signature) external view returns (bytes4) { address signer = _rec
- [ok] match: the recovered address counts only if it is the owner or a listed identity signer
    {"source": "0x2cc5e7aaedbd450340049f387d2655954ac3f8f7", "file": "KyoSettlementRouter.sol", "line": 283, "has": "if (signer != address(0) && (signer == owner || identitySigners[signer])) {"}
    found: KyoSettlementRouter.sol lines 283-283: if (signer != address(0) && (signer == owner || identitySigners[signer])) {
- [ok] ecrecover: the signer is recovered with the ecrecover precompile
    {"source": "0x2cc5e7aaedbd450340049f387d2655954ac3f8f7", "file": "KyoSettlementRouter.sol", "line": 896, "has": "return ecrecover(digest, v, r, s);"}
    found: KyoSettlementRouter.sol lines 896-896: return ecrecover(digest, v, r, s);
- [ok] fallback: only an owner with code is asked through ERC-1271
    {"source": "0x2cc5e7aaedbd450340049f387d2655954ac3f8f7", "file": "KyoSettlementRouter.sol", "lines": [287, 289], "has": "owner.staticcall(abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature));"}
    found: KyoSettlementRouter.sol lines 287-289: if (owner.code.length > 0) { (bool ok, bytes memory data) = owner.staticcall(abi.encodeWithSelector(IERC1271.isValidSign
- [ok] setter: the owner lists or removes an identity signer
    {"source": "0x2cc5e7aaedbd450340049f387d2655954ac3f8f7", "file": "KyoSettlementRouter.sol", "lines": [275, 278], "has": "identitySigners[signer] = allowed;"}
    found: KyoSettlementRouter.sol lines 275-278: function setIdentitySigner(address signer, bool allowed) external onlyOwner { if (signer == address(0)) revert InvalidAd
- [ok] transfer: the owner can hand over ownership to a new key
    {"source": "0x2cc5e7aaedbd450340049f387d2655954ac3f8f7", "file": "KyoSettlementRouter.sol", "lines": [250, 262], "has": "function transferOwnership(address newOwner) external onlyOwner {"}
    found: KyoSettlementRouter.sol lines 250-262: function transferOwnership(address newOwner) external onlyOwner { if (newOwner == address(0)) revert InvalidAddress(); p
- [ok] owner: the owner at the block
    {"call": "0x2cc5e7aaedbd450340049f387d2655954ac3f8f7", "fn": "owner()(address)", "is": "0x7b99bed47a9faba58a431d5456d5edfde012d3a3"}
    found: 0x7b99bed47a9faba58a431d5456d5edfde012d3a3
- [ok] ownercode: the owner is an account without code
    {"code": "0x7b99bed47a9faba58a431d5456d5edfde012d3a3", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner key has sent 42 transactions, so it is live
    {"nonce": "0x7b99bed47a9faba58a431d5456d5edfde012d3a3", "is": 42}
    found: 42
- [ok] paused: the router is paused at the block
    {"call": "0x2cc5e7aaedbd450340049f387d2655954ac3f8f7", "fn": "paused()(bool)", "is": true}
    found: True
