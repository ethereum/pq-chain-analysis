---
id: autograph-v1-0-3a31b084-rotate-signer-before-migrating
format: 2
title: Autograph mints stop if the verifier key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the verifier account moves to real code; the owner can point to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3a31b0840ba76a10c43f01fd0d6a56aafc987ab4'
  name: Autograph__v1_0
  code: verified
  code_url: https://etherscan.io/address/0xd5075527a6d7cc59918f961ced1c0e6098d0b383#code
  proxy_of: '0xd5075527a6d7cc59918f961ced1c0e6098d0b383'
  copies: 2
  family: 932d2b902e552f5f8116381f7f703b6e
  upgradeable: 'yes'
  admin: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Point the contract at a new verifier key with setSignVerifierId or setSignVerifierRegistry before the current
  key's account takes real code.
evidence_level: source
checks:
- id: ecdsa-self
  source: '0xd5075527a6d7cc59918f961ced1c0e6098d0b383'
  file: contracts/autographs/Autographs__v1_0.sol
  line: 58
  has: require(ECDSA.recover(message, sig) == getSignVerifier(), "Permission to call this function failed");
  says: mintWithSigSelf mints only when the ECDSA signer equals the sign verifier
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-relayed
  source: '0xd5075527a6d7cc59918f961ced1c0e6098d0b383'
  file: contracts/autographs/Autographs__v1_0.sol
  line: 77
  has: require(ECDSA.recover(message, sig) == getSignVerifier(), "Permission to call this function failed");
  says: mintWithSigRelayed mints only when the ECDSA signer equals the sign verifier
  for:
  - evidence-1
  - what
- id: lookup
  source: '0xd5075527a6d7cc59918f961ced1c0e6098d0b383'
  file: contracts/signVerifierRegistry/SignVerifierRegistryClient.sol
  lines:
  - 16
  - 20
  has: signVerifierRegistry.get(signVerifierId)
  says: the sign verifier is looked up in the stored registry under the stored id
  for:
  - evidence-1
  - what
- id: verifier
  call: '0x3a31b0840ba76a10c43f01fd0d6a56aafc987ab4'
  fn: getSignVerifier()(address)
  is: '0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a'
  says: the verifier key trusted at the block
  for:
  - what
- id: verifier-code
  code: '0xfc95c9ffba80cb60f76c653ea8e5ce01253b6c6a'
  is: empty
  says: the verifier account has no code at the block
  for:
  - what
- id: set-id
  source: '0xd5075527a6d7cc59918f961ced1c0e6098d0b383'
  file: contracts/autographs/Autographs__v1_0.sol
  lines:
  - 114
  - 116
  has: function setSignVerifierId(bytes32 _signVerifierId) public onlyOwner {
  says: the owner can change the id of the verifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-registry
  source: '0xd5075527a6d7cc59918f961ced1c0e6098d0b383'
  file: contracts/autographs/Autographs__v1_0.sol
  lines:
  - 105
  - 107
  has: function setSignVerifierRegistry(address _signVerifierRegistry) public onlyOwner {
  says: the owner can change the registry the verifier is read from
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x3a31b0840ba76a10c43f01fd0d6a56aafc987ab4'
  fn: owner()(address)
  is: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x5fe770cf8ad1df5dde2c1447a898b087c275f6c1'
  min: 283
  says: the owner has sent transactions, so it is a live key
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-3a31b084, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Autograph v1.0 mints need the registry verifier key''s ECDSA signature; owner can
    setSignVerifierId or setSignVerifierRegistry. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "7641cbbb7c3ef89d5e33012429d2f8244fe6910771078d1bc755d7cdb1c3697a"
related: []
---

## What happens

This autograph NFT contract mints a token only when the verifier key it looks up in a registry signs the mint with ECDSA. If that key's account moves to real code, its signatures stop matching and minting stops; an EIP-7702 delegation keeps working. The owner can switch to another key.

## Evidence

- [mintWithSigSelf and mintWithSigRelayed](https://etherscan.io/address/0xd5075527a6d7cc59918f961ced1c0e6098d0b383#code) require the ECDSA signer to equal getSignVerifier().
- [setSignVerifierId and setSignVerifierRegistry](https://etherscan.io/address/0xd5075527a6d7cc59918f961ced1c0e6098d0b383#code) let the owner, an account without code, change which key is trusted.

## Reviewer notes

### Mechanism

The proxy runs Autograph__v1_0. mintWithSigSelf (lines 55-65) and mintWithSigRelayed (lines 67-90) hash the mint parameters with the recipient's nonce, recover the signer with OpenZeppelin ECDSA and require it to equal getSignVerifier(), which reads signVerifierRegistry.get(signVerifierId) and rejects the zero address. The other guards are block.number < blockExpiry (per signature) and, on the relayed path, an ECDSA signature by the autographer; there is no pause flag and no ERC-1271 branch. At the block the registry resolves the id to 0xfc95c9ff…6c6a, an account with no code and nonce 2976. The owner (0x5fe770cf…f6c1, no code, nonce 283) can change the id (setSignVerifierId, line 114) or the registry (setSignVerifierRegistry, line 105), or upgrade the implementation (_authorizeUpgrade, onlyOwner, line 43). The owner also holds the registry's role named by this id and its default admin role (hasRole reads); the registry's source is not in the dossier, so the card does not rely on its update function.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a verifier with code: neither mint function nor getSignVerifier has one (lines 55-90, getSignVerifier lines 16-20).
- Ruled out: a direct mint without a signature: the only mint calls are inside the two signed functions; transfers and approvals revert (lines 123-157).
- Ruled out: path closed: the verifier is set (getSignVerifier returns a nonzero account) and the owner is a live account, so the path is open at the block.
- Ruled out: the autographer's own signature on the relayed path: an autographer whose account takes real code can still mint through mintWithSigSelf as msg.sender, so that is a second path, not a separate break.
- Ruled out: a gas finding: the recovery goes through OpenZeppelin ECDSA's staticcall with all gas, no fixed amount.
- Ruled out: unused implementation: this address is the initialized proxy (owner, registry and id set), not the implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
