# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Metals mint issuers must add a new key before moving to real code

Contract: MetalsControllerPrivate 0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89#code)

Why this severity: Works until an issuer key moves to real code; the owner can then authorise another issuer key.

What happens: This controller validates mints of private precious-metal assets only when an authorised issuer signs the packet with ECDSA. An issuer whose account moves to real code stops being recognised; an EIP-7702 delegation keeps working. The owner, itself an authorised issuer, can add or remove issuers.

What the team can do: Authorise a new issuer key with setIssuer before moving the owner's issuer account to real code.

Evidence:
- [validateMint](https://etherscan.io/address/0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89#code) recovers the signer with ECDSA and requires authorizedIssuers[signer]; setIssuer lets the owner change that list.

# Sentences of What happens

- what-1: This controller validates mints of private precious-metal assets only when an authorised issuer signs the packet with ECDSA.  (checks: recover, issuer-check, iface)
- what-2: An issuer whose account moves to real code stops being recognised; an EIP-7702 delegation keeps working.  (checks: recover, zero-revert)
- what-3: The owner, itself an authorised issuer, can add or remove issuers.  (checks: set-issuer, owner, owner-is-issuer)

# Other parts and their checks

- evidence-1: checks recover, issuer-check, set-issuer
- justification: checks recover, issuer-check, set-issuer, owner
- action: checks set-issuer, owner, owner-is-issuer, owner-eoa, owner-live
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: validateMint recovers the packet's signer with ECDSA
    {"source": "0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89", "file": "contracts/controllers/MetalsControllerPrivate.sol", "line": 64, "has": "address signer = ECDSA.recover(ethSignedHash, signature);"}
    found: contracts/controllers/MetalsControllerPrivate.sol lines 64-64 (the run's source cache): address signer = ECDSA.recover(ethSignedHash, signature);
- [ok] issuer-check: the recovered signer must be an authorised issuer
    {"source": "0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89", "file": "contracts/controllers/MetalsControllerPrivate.sol", "line": 66, "has": "require(authorizedIssuers[signer], \"Invalid oracle signature\");"}
    found: contracts/controllers/MetalsControllerPrivate.sol lines 66-66 (the run's source cache): require(authorizedIssuers[signer], "Invalid oracle signature");
- [ok] set-issuer: the owner can add or remove issuers
    {"source": "0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89", "file": "contracts/controllers/MetalsControllerPrivate.sol", "lines": [37, 38], "has": "function setIssuer(address _issuer, bool _authorized) external onlyOwner {"}
    found: contracts/controllers/MetalsControllerPrivate.sol lines 37-38 (the run's source cache): function setIssuer(address _issuer, bool _authorized) external onlyOwner { authorizedIssuers[_issuer] = _authorized;
- [ok] iface: the controller validates minting requests
    {"source": "0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89", "file": "contracts/interfaces/IAssetController.sol", "line": 7, "has": "Controllers validate minting requests"}
    found: contracts/interfaces/IAssetController.sol lines 7-7 (the run's source cache): * @dev Controllers validate minting requests for different asset types
- [ok] zero-revert: a zero result from ecrecover is an invalid signature, and recover reverts
    {"source": "0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [148, 150], "has": "if (signer == address(0)) {"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 148-150 (the run's source cache): address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] owner: the owner at the block
    {"call": "0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89", "fn": "owner()(address)", "is": "0x03cfde06db9dd820ab0f467e43f93026afb2d277"}
    found: 0x03cfde06db9dd820ab0f467e43f93026afb2d277
- [ok] owner-is-issuer: the owner's account is an authorised issuer
    {"call": "0xc948ff7795a43f8c2776d2b49fcba10ea93f3b89", "fn": "authorizedIssuers(address)(bool)", "args": ["0x03cfde06db9dd820ab0f467e43f93026afb2d277"], "is": "true"}
    found: True
- [ok] owner-eoa: the owner's account has no code at the block
    {"code": "0x03cfde06db9dd820ab0f467e43f93026afb2d277", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-live: the owner has sent transactions, so its key is live
    {"nonce": "0x03cfde06db9dd820ab0f467e43f93026afb2d277", "min": 59}
    found: 59
