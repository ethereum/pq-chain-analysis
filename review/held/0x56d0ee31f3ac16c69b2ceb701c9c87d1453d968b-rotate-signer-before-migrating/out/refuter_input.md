# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Receipt checks stop if the issuer key moves to real code unrotated

Contract: ReceiptControllerPublic 0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b#code)

Why this severity: Breaks only if the issuer account moves to real code; the owner can authorize a new issuer first.

What happens: It approves a receipt for minting only if an authorized issuer signed it with ECDSA. One authorized issuer is the owner's own account, which has no code. If it moves to real code, its signatures stop counting until the owner adds another key; an EIP-7702 delegation keeps working.

What the team can do: Authorize a new issuer key with setIssuer before moving the issuer account to real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b#code) recovers the receipt signature with ECDSA and requires an authorized issuer.
- The [owner](https://etherscan.io/address/0x03cfde06db9dd820ab0f467e43f93026afb2d277) is an authorized issuer and can add or remove issuers with setIssuer.

# Sentences of What happens

- what-1: It approves a receipt for minting only if an authorized issuer signed it with ECDSA.  (checks: recover, issuercheck)
- what-2: One authorized issuer is the owner's own account, which has no code.  (checks: owner, isissuer, ownercode)
- what-3: If it moves to real code, its signatures stop counting until the owner adds another key; an EIP-7702 delegation keeps working.  (checks: recover, issuercheck, setter)

# Other parts and their checks

- evidence-1: checks recover, issuercheck
- evidence-2: checks owner, isissuer, setter
- justification: checks recover, issuercheck, setter, owner, ownernonce
- action: checks setter, owner, isissuer
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the receipt signature is recovered with ECDSA
    {"source": "0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b", "file": "contracts/controllers/ReceiptControllerPublic.sol", "line": 53, "has": "address signer = ECDSA.recover(ethSignedHash, signature);"}
    found: contracts/controllers/ReceiptControllerPublic.sol lines 53-53 (the run's source cache): address signer = ECDSA.recover(ethSignedHash, signature);
- [ok] issuercheck: the recovered address must be an authorized issuer
    {"source": "0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b", "file": "contracts/controllers/ReceiptControllerPublic.sol", "line": 55, "has": "require(authorizedIssuers[signer], \"Invalid oracle signature\");"}
    found: contracts/controllers/ReceiptControllerPublic.sol lines 55-55 (the run's source cache): require(authorizedIssuers[signer], "Invalid oracle signature");
- [ok] setter: the owner can authorize or remove any issuer
    {"source": "0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b", "file": "contracts/controllers/ReceiptControllerPublic.sol", "lines": [28, 29], "has": "function setIssuer(address _issuer, bool _authorized) external onlyOwner {"}
    found: contracts/controllers/ReceiptControllerPublic.sol lines 28-29 (the run's source cache): function setIssuer(address _issuer, bool _authorized) external onlyOwner { authorizedIssuers[_issuer] = _authorized;
- [ok] owner: the owner that can call setIssuer
    {"call": "0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b", "fn": "owner()(address)", "is": "0x03cfde06db9dd820ab0f467e43f93026afb2d277"}
    found: 0x03cfde06db9dd820ab0f467e43f93026afb2d277
- [ok] isissuer: the owner's account is an authorized issuer
    {"call": "0x56d0ee31f3ac16c69b2ceb701c9c87d1453d968b", "fn": "authorizedIssuers(address)(bool)", "args": ["0x03cfde06db9dd820ab0f467e43f93026afb2d277"], "is": true}
    found: True
- [ok] ownercode: the owner and issuer account has no code at the block
    {"code": "0x03cfde06db9dd820ab0f467e43f93026afb2d277", "is": "empty"}
    found: empty, 0 bytes
- [ok] ownernonce: the owner account has sent transactions, so it is live
    {"nonce": "0x03cfde06db9dd820ab0f467e43f93026afb2d277", "min": 59}
    found: 59
