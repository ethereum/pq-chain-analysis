---
id: cryptoland-e5c9353a-rotate-signer-before-migrating
format: 2
title: CryptoLand owner must hand over ownership before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Whitelist claims stop working if the owner's account takes real code; the owner can hand ownership
  to another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5c9353af2f0dab9a02607e7f1f874f1a9060387'
  name: CryptoLand
  code: verified
  code_url: https://etherscan.io/address/0xe5c9353af2f0dab9a02607e7f1f874f1a9060387#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5f54fcd0d0ef3aa010374b68038ab1c332abd6c9'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Transfer ownership to a key that stays an ordinary account before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe5c9353af2f0dab9a02607e7f1f874f1a9060387'
  file: CryptoLand.sol
  line: 1449
  has: return owner() == ecrecover(hash, v, r, s);
  says: the signature is accepted only when it recovers to the owner
  for:
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xe5c9353af2f0dab9a02607e7f1f874f1a9060387'
  file: CryptoLand.sol
  line: 1548
  has: require(isValidAccessMessage(_sig), 'Not on the whitelist');
  says: claimWhiteList requires the owner's signature
  for:
  - what
  - whose
- id: transfer
  source: '0xe5c9353af2f0dab9a02607e7f1f874f1a9060387'
  file: CryptoLand.sol
  lines:
  - 1241
  - 1244
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can hand ownership to a new account
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe5c9353af2f0dab9a02607e7f1f874f1a9060387'
  fn: owner()(address)
  is: '0x5f54fcD0D0ef3Aa010374B68038aB1c332abD6c9'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0x5f54fcd0d0ef3aa010374b68038ab1c332abd6c9'
  is: empty
  says: the owner account holds no code
  for:
  - what
- id: nonce
  nonce: '0x5f54fcd0d0ef3aa010374b68038ab1c332abd6c9'
  is: 58
  says: the owner account has sent transactions
  for:
  - justification
- id: active
  call: '0xe5c9353af2f0dab9a02607e7f1f874f1a9060387'
  fn: isActive()(bool)
  is: true
  says: the contract is active
  for:
  - what
- id: wl
  call: '0xe5c9353af2f0dab9a02607e7f1f874f1a9060387'
  fn: isWhiteListActive()(bool)
  is: true
  says: the whitelist is active
  for:
  - what
- id: supply
  call: '0xe5c9353af2f0dab9a02607e7f1f874f1a9060387'
  fn: totalPublicSupply()(uint256)
  is: '1197'
  says: 1197 public tokens claimed so far
  for:
  - what
- id: cap
  call: '0xe5c9353af2f0dab9a02607e7f1f874f1a9060387'
  fn: TOKEN_PUBLIC()(uint256)
  is: '9828'
  says: the public cap is 9828, above the supply
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e5c9353a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL: the whitelist claim accepts only a signature recovering to
    owner(), an account with no real code, which transferOwnership can hand to another key first; the claim path
    is live (sale and whitelist switches on).'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimWhiteList (CryptoLand.sol:1548) requires isValidAccessMessage, whose only check is owner()==ecrecover (line 1449); guards read live; transferOwnership is onlyOwner; owner has no code."
  claims: "a1e4ad53c80b4e02d1daf3b30bcbbcf92769a974dc144bcf307d55610db3dd30"
related: []
---

## What happens

CryptoLand lets a buyer claim a token with the owner's ECDSA signature. The claim path is open now: the contract and its whitelist are active and public tokens remain. If the owner's account takes real code, its signatures stop counting and claims fail.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0xe5c9353af2f0dab9a02607e7f1f874f1a9060387#code) accepts a signature only if ecrecover returns the owner.
- [transferOwnership](https://etherscan.io/address/0xe5c9353af2f0dab9a02607e7f1f874f1a9060387#code) lets the current owner hand ownership to a new account.

## Reviewer notes

### Mechanism

recover: the signature must recover to owner(). claim: claimWhiteList requires that check. transfer: onlyOwner transferOwnership replaces the owner. owner, ownercode, nonce: the owner at the block is an account with no code that has sent transactions. active, wl, supply, cap: the guards of claimWhiteList read at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: recover shows only a plain comparison with ecrecover, no other branch.
- Ruled out: Other signed paths: claim is the only function that reaches the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
