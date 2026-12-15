# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Multisig signers must be replaced before their accounts move to real code

Contract: ThresholdSigningMultisig 0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0x27238199f8b9445989eb567fe91f721c4d2351a6#code)

Why this severity: Works until two of its three signers move to real code; the owner can replace a signer before that.

What happens: This multisig runs a call when two of its three stored signers sign with ECDSA, and its public signature check uses the same rule. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working. Its signed call has never run.

What the team can do: Replace a signer with replaceSigner before that signer's account moves to real code.

Evidence:
- [isValidSignature](https://etherscan.io/address/0x27238199f8b9445989eb567fe91f721c4d2351a6#code) recovers each signature with ecrecover and accepts it only from a stored signer.
- [replaceSigner](https://etherscan.io/address/0x27238199f8b9445989eb567fe91f721c4d2351a6#code) lets the owner swap a signer without the signers' approval.

# Sentences of What happens

- what-1: This multisig runs a call when two of its three stored signers sign with ECDSA, and its public signature check uses the same rule.  (checks: execute, ecdsa, erc1271, threshold, signer0, signer1, signer2, signer-count)
- what-2: A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.  (checks: ecdsa, no-zero)
- what-3: Its signed call has never run.  (checks: nonce, nonce-init, nonce-inc)

# Other parts and their checks

- evidence-1: checks ecdsa
- evidence-2: checks replace, owner, owner-code
- justification: checks ecdsa, threshold, signer0, signer1, signer2, signer-count, replace, owner, owner-code, s0-code, s1-code, s2-code
- action: checks replace, owner, owner-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: each signature is recovered with ecrecover and must come from a stored signer
    {"source": "0x27238199f8b9445989eb567fe91f721c4d2351a6", "file": "contracts/contracts/coordination/ThresholdSigningMultisig.sol", "lines": [139, 142], "has": "address recovered = ecrecover(hash, v, r, s);"}
    found: contracts/contracts/coordination/ThresholdSigningMultisig.sol lines 139-142: address recovered = ecrecover(hash, v, r, s); if (!isSigner[recovered]) { return INVALID_SIGNATURE; }
- [ok] execute: execute runs a call only when the signers' signatures are valid
    {"source": "0x27238199f8b9445989eb567fe91f721c4d2351a6", "file": "contracts/contracts/coordination/ThresholdSigningMultisig.sol", "lines": [111, 115], "has": "require(isValidSignature(_hash, signature) == MAGICVALUE, \"Invalid Signature\");"}
    found: contracts/contracts/coordination/ThresholdSigningMultisig.sol lines 111-115: bytes32 _hash = getUnsignedTransactionHash(msg.sender, destination, value, data, nonce); require(isValidSignature(_hash,
- [ok] no-zero: the zero address, which a failed recovery returns, cannot be added as a signer
    {"source": "0x27238199f8b9445989eb567fe91f721c4d2351a6", "file": "contracts/contracts/coordination/ThresholdSigningMultisig.sol", "line": 187, "has": "require(newSigner != address(0) && !isSigner[newSigner], \"Invalid signer\");"}
    found: contracts/contracts/coordination/ThresholdSigningMultisig.sol lines 187-187: require(newSigner != address(0) && !isSigner[newSigner], "Invalid signer");
- [ok] replace: the owner replaces a signer by removing it and adding a new one
    {"source": "0x27238199f8b9445989eb567fe91f721c4d2351a6", "file": "contracts/contracts/coordination/ThresholdSigningMultisig.sol", "lines": [221, 226], "has": "function replaceSigner(address oldSigner, address newSigner) public onlyOwner {"}
    found: contracts/contracts/coordination/ThresholdSigningMultisig.sol lines 221-226: function replaceSigner(address oldSigner, address newSigner) public onlyOwner { require(isSigner[oldSigner] && !isSigner
- [ok] owner: the multisig's owner at the block
    {"call": "0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564", "fn": "owner()(address)", "is": "0x3b42d26e19ff860bc4debb920dd8caa53f93c600"}
    found: 0x3b42d26e19ff860bc4debb920dd8caa53f93c600
- [ok] owner-code: the owner is an account that has sent transactions
    {"nonce": "0x3b42d26e19ff860bc4debb920dd8caa53f93c600", "is": 6}
    found: 6
- [ok] threshold: two signatures are required
    {"call": "0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564", "fn": "threshold()(uint16)", "is": 2}
    found: 2
- [ok] signer0: first stored signer
    {"call": "0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564", "fn": "signers(uint256)(address)", "args": [0], "is": "0x006199cb13fadf073039cf6ffa6a11a36b2949b9"}
    found: 0x006199cb13fadf073039cf6ffa6a11a36b2949b9
- [ok] signer1: second stored signer
    {"call": "0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564", "fn": "signers(uint256)(address)", "args": [1], "is": "0x18f0e852fdcecc2081ae442b333d382a29f736cb"}
    found: 0x18f0e852fdcecc2081ae442b333d382a29f736cb
- [ok] signer2: third stored signer
    {"call": "0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564", "fn": "signers(uint256)(address)", "args": [2], "is": "0x721d12849c059b521a417354d5bcc4bb12857e70"}
    found: 0x721d12849c059b521a417354d5bcc4bb12857e70
- [ok] signer-count: there is no fourth signer
    {"call": "0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564", "fn": "signers(uint256)(address)", "args": [3], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] s0-code: the first signer holds no code
    {"code": "0x006199cb13fadf073039cf6ffa6a11a36b2949b9", "is": "empty"}
    found: empty, 0 bytes
- [ok] s1-code: the second signer holds no code
    {"code": "0x18f0e852fdcecc2081ae442b333d382a29f736cb", "is": "empty"}
    found: empty, 0 bytes
- [ok] s2-code: the third signer holds no code
    {"code": "0x721d12849c059b521a417354d5bcc4bb12857e70", "is": "empty"}
    found: empty, 0 bytes
- [ok] nonce: the nonce is still at its initial value
    {"call": "0xcf95370f7c1ed94d4ccb5e9c16e6e169289b7564", "fn": "nonce()(uint256)", "is": 1}
    found: 1
- [ok] nonce-init: initialize sets the nonce to 1
    {"source": "0x27238199f8b9445989eb567fe91f721c4d2351a6", "file": "contracts/contracts/coordination/ThresholdSigningMultisig.sol", "line": 66, "has": "nonce = 1;"}
    found: contracts/contracts/coordination/ThresholdSigningMultisig.sol lines 66-66: nonce = 1;
- [ok] nonce-inc: each execute raises the nonce
    {"source": "0x27238199f8b9445989eb567fe91f721c4d2351a6", "file": "contracts/contracts/coordination/ThresholdSigningMultisig.sol", "line": 114, "has": "nonce++;"}
    found: contracts/contracts/coordination/ThresholdSigningMultisig.sol lines 114-114: nonce++;
- [ok] erc1271: the signature check is a public ERC-1271 function
    {"source": "0x27238199f8b9445989eb567fe91f721c4d2351a6", "file": "contracts/contracts/coordination/ThresholdSigningMultisig.sol", "lines": [124, 127], "has": "function isValidSignature("}
    found: contracts/contracts/coordination/ThresholdSigningMultisig.sol lines 124-127: function isValidSignature( bytes32 hash, bytes memory signature ) public view override returns (bytes4) {
