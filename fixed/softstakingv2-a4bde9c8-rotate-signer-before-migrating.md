---
id: softstakingv2-a4bde9c8-rotate-signer-before-migrating
format: 2
title: Owner signing keys must rotate before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures from an owner key stop counting if its account takes real code; owner signatures can replace
  the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4bde9c83ff1dfc351505304d5d5423ba260e0a4'
  name: SoftStakingV2
  code: verified
  code_url: https://etherscan.io/address/0x5135eef5720c8d41571eb3e734ece248923b1ac1#code
  proxy_of: '0x5135eef5720c8d41571eb3e734ece248923b1ac1'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace an owner key with changeOwner before moving that owner's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x5135eef5720c8d41571eb3e734ece248923b1ac1'
  file: contracts/SoftStakingV2.sol
  says: the contract is named SoftStakingV2
  has: contract SoftStakingV2 is SoftStaking {
  line: 7
  for:
  - name
- id: ecdsa
  source: '0x5135eef5720c8d41571eb3e734ece248923b1ac1'
  file: contracts/libs/SignatureHelper.sol
  says: each signature is recovered with ECDSA
  has: signers[i] = ECDSA.recover(digest, signatures[i]);
  line: 127
  for:
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x5135eef5720c8d41571eb3e734ece248923b1ac1'
  file: contracts/SoftStaking.sol
  says: execute is limited to owner callers
  has: ) external onlyOwner returns (bool) {
  lines:
  - 126
  - 130
  for:
  - action
- id: isowner
  source: '0x5135eef5720c8d41571eb3e734ece248923b1ac1'
  file: contracts/SoftStaking.sol
  says: each recovered signer must be an owner
  has: if (!isOwner(signers[i])) {
  lines:
  - 159
  - 161
  for:
  - justification
  - what
- id: setter
  source: '0x5135eef5720c8d41571eb3e734ece248923b1ac1'
  file: contracts/SoftStaking.sol
  says: changeOwner replaces an owner
  has: function changeOwner(
  lines:
  - 410
  - 413
  for:
  - action
  - evidence-2
  - justification
- id: guard
  source: '0x5135eef5720c8d41571eb3e734ece248923b1ac1'
  file: contracts/SoftStaking.sol
  says: changeOwner can only be called by the contract itself
  has: ) external onlyThisContract {
  line: 413
  for:
  - action
  - evidence-2
  - justification
- id: self
  source: '0x5135eef5720c8d41571eb3e734ece248923b1ac1'
  file: contracts/SoftStaking.sol
  lines:
  - 167
  - 169
  has: (bool success, bytes memory result) = address(this).call{
  says: execute calls the contract itself with the signed selector
  for:
  - action
  - justification
- id: slot
  storage: '0xa4bde9c83ff1dfc351505304d5d5423ba260e0a4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005135eef5720c8d41571eb3e734ece248923b1ac1'
  says: the implementation slot holds the implementation address
  for:
  - proxy_of
- id: o0
  call: '0xa4bde9c83ff1dfc351505304d5d5423ba260e0a4'
  fn: isOwner(address)(bool)
  args:
  - '0xc34ee36dda5cb8effc43c46570bd92a371a01e72'
  is: true
  says: owner 1 read at the proxy
  for:
  - what
- id: c0
  code: '0xc34ee36dda5cb8effc43c46570bd92a371a01e72'
  is: empty
  says: owner 1 holds no code
  for:
  - what
- id: n0
  nonce: '0xc34ee36dda5cb8effc43c46570bd92a371a01e72'
  min: 1
  says: owner 1 has sent a transaction
  for:
  - what
- id: o1
  call: '0xa4bde9c83ff1dfc351505304d5d5423ba260e0a4'
  fn: isOwner(address)(bool)
  args:
  - '0xd14400be548aedbc68f533969a49a238cfe702e4'
  is: true
  says: owner 2 read at the proxy
  for:
  - what
- id: c1
  code: '0xd14400be548aedbc68f533969a49a238cfe702e4'
  is: empty
  says: owner 2 holds no code
  for:
  - what
- id: n1
  nonce: '0xd14400be548aedbc68f533969a49a238cfe702e4'
  min: 1
  says: owner 2 has sent a transaction
  for:
  - what
- id: o2
  call: '0xa4bde9c83ff1dfc351505304d5d5423ba260e0a4'
  fn: isOwner(address)(bool)
  args:
  - '0xf507c0e7298017384ec6d20f6e8365915251ebdd'
  is: true
  says: owner 3 read at the proxy
  for:
  - what
- id: c2
  code: '0xf507c0e7298017384ec6d20f6e8365915251ebdd'
  is: empty
  says: owner 3 holds no code
  for:
  - what
- id: n2
  nonce: '0xf507c0e7298017384ec6d20f6e8365915251ebdd'
  min: 1
  says: owner 3 has sent a transaction
  for:
  - what
- id: thr
  call: '0xa4bde9c83ff1dfc351505304d5d5423ba260e0a4'
  fn: getSignerThreshold()(uint256)
  is: 2
  says: the signer threshold reads 2
  for:
  - what
- id: owners
  call: '0xa4bde9c83ff1dfc351505304d5d5423ba260e0a4'
  fn: getOwners()(address[])
  is:
  - '0xc34ee36dda5cb8effc43c46570bd92a371a01e72'
  - '0xd14400be548aedbc68f533969a49a238cfe702e4'
  - '0xf507c0e7298017384ec6d20f6e8365915251ebdd'
  says: getOwners returns these three addresses
  for:
  - what
- id: onlythis
  source: '0x5135eef5720c8d41571eb3e734ece248923b1ac1'
  file: contracts/SoftStaking.sol
  lines:
  - 100
  - 104
  has: if (_msgSender() != address(this)) {
  says: the call must come from the contract itself
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa4bde9c8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures from an owner key stop counting if its account takes real code;
    owner signatures can replace the key first.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: ECDSA.recover (SignatureHelper.sol:127), isOwner test (SoftStaking.sol:159-161), onlyThisContract on changeOwner (413), three owners with no code, threshold 2 read."
  claims: "8918aaa0b6dc3213afa2e9501c2a246887ff11ac1999b2cc7ca6c0aacec15e9c"
related: []
---

## What happens

Each signed call must recover to an owner address with ECDSA. getOwners() returns three addresses; each holds no code and has sent a transaction. The signer threshold reads 2. An owner whose account takes real code stops counting.

## Evidence

- [SignatureHelper](https://etherscan.io/address/0x5135eef5720c8d41571eb3e734ece248923b1ac1#code) recovers each signature with ECDSA.
- [changeOwner](https://etherscan.io/address/0x5135eef5720c8d41571eb3e734ece248923b1ac1#code) replaces an owner; the call must come from the contract itself (lines 100-104).

## Reviewer notes

### Mechanism

Checks ecdsa and isowner: each signature is recovered and the recovered address must pass the owner test. Checks setter, guard and self: changeOwner is callable only by the contract itself, and execute calls the contract with the signed selector.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
