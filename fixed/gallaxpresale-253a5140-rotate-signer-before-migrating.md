---
id: gallaxpresale-253a5140-rotate-signer-before-migrating
format: 2
title: Presale buys stop if its signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can install a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x253a514018852c397ecae9127a29d91ba0a1920e'
  name: GallaxPresale
  code: verified
  code_url: https://etherscan.io/address/0xd2b72e24cf345b31a247ab879c668bc452b09f5e#code
  proxy_of: '0xd2b72e24cf345b31a247ab879c668bc452b09f5e'
  copies: 2
  family: edd2d80fccabe2021e2adc1a8021d785
  upgradeable: 'yes'
  admin: '0x7038d6ee5bbc192b49b5bf1f1e194fcd5845a3dd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Install a new signer with setSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: verify
  source: '0xd2b72e24cf345b31a247ab879c668bc452b09f5e'
  file: contracts/GallaxPresale.sol
  line: 141
  has: _verifySignature(params);
  says: buyTokens checks the signature before it records a buy
  for:
  - evidence-1
  - what
- id: ecr
  source: '0xd2b72e24cf345b31a247ab879c668bc452b09f5e'
  file: contracts/GallaxPresale.sol
  line: 225
  has: require(ecrecover(_hash, v, r, s) == _signer, "Invalid signature");
  says: the recovered address must equal the stored signer, with no ERC-1271 path
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xd2b72e24cf345b31a247ab879c668bc452b09f5e'
  file: contracts/GallaxPresale.sol
  lines:
  - 739
  - 742
  has: function setSigner(address signer) external onlyOwner { require(signer != address(0), "Invalid signer address");
    _signer = signer;
  says: the owner replaces the stored signer with setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x253a514018852c397ecae9127a29d91ba0a1920e'
  slot: 2
  is: '0xa172245754bc9d2ec701fa42b376bedd6bc18855'
  says: the stored signer at slot 2 is 0xa172245754bc9d2ec701fa42b376bedd6bc18855
  for:
  - what
- id: signer-code
  code: '0xa172245754bc9d2ec701fa42b376bedd6bc18855'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: active
  call: '0x253a514018852c397ecae9127a29d91ba0a1920e'
  fn: isPresaleActive()(bool)
  is: true
  says: the sale is on at the block
  for:
  - what
- id: claiming
  call: '0x253a514018852c397ecae9127a29d91ba0a1920e'
  fn: isClaimingActive()(bool)
  is: false
  says: claiming is off at the block
  for:
  - notes
- id: owner
  call: '0x253a514018852c397ecae9127a29d91ba0a1920e'
  fn: owner()(address)
  is: '0x7038d6ee5bbc192b49b5bf1f1e194fcd5845a3dd'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x7038d6ee5bbc192b49b5bf1f1e194fcd5845a3dd'
  min: 106
  says: the owner account has sent transactions, so it is a live key
  for:
  - notes
- id: rotate-ok
  call: '0x253a514018852c397ecae9127a29d91ba0a1920e'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x7038d6ee5bbc192b49b5bf1f1e194fcd5845a3dd'
  is: ''
  says: setSigner called by the owner succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-other
  call: '0x253a514018852c397ecae9127a29d91ba0a1920e'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa7'
  says: setSigner from any other address reverts with OwnableUnauthorizedAccount
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-253a5140, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-142, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GallaxPresale proxy: buyTokens needs an ECDSA signature equal to the stored signer (no code, nonce
    0), no ERC-1271; presale active; the live owner can replace it with setSigner (simulated call succeeds). Migration
    notice, PQ-17, INFORMATIONAL. Refuter agreed. Corrections by the reader after verify_card rejected two sentences
    as unproven: dropped ''buyers have no other way to buy'' and narrowed ''buys fail'' to ''its signatures stop
    counting''.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyTokens requires ecrecover == _signer with no other path (GallaxPresale.sol:225); isPresaleActive true at the block; owner's setSigner eth_call succeeds, others revert"
  claims: "e76b40767367d0cbccfb7b204827d75d938e8eae5f3e8a85a4dab35e7f0196b1"
related: []
---

## What happens

A buy in this presale needs an ECDSA signature from one stored signer key; at the block the sale is on. If that signer's account takes real code, its signatures stop counting until the owner sets a new signer.

## Evidence

- [buyTokens](https://etherscan.io/address/0xd2b72e24cf345b31a247ab879c668bc452b09f5e#code) requires that ecrecover returns the stored signer.
- The [owner](https://etherscan.io/address/0x7038d6ee5bbc192b49b5bf1f1e194fcd5845a3dd) can replace the signer with setSigner.

## Reviewer notes

### Mechanism

buyTokens (lines 130-210) checks the sale flag, marks the nonce used and calls _verifySignature (line 141), which hashes the buy parameters with msg.sender under the eth_sign prefix and requires ecrecover to return _signer (line 225). _signer is set in initialize and replaced by setSigner (lines 739-742, onlyOwner). The OpenZeppelin v5 parents keep their state in namespaced slots, so gallax and the two flags share slot 0, usedNonces is slot 1 and _signer is slot 2, which holds 0xa172245754bc9d2ec701fa42b376bedd6bc18855, an address with no code and nonce 0. owner() is 0x7038d6ee5bbc192b49b5bf1f1e194fcd5845a3dd, an account with no code and nonce 106; an eth_call of setSigner from it succeeds, from another address it reverts with OwnableUnauthorizedAccount. isPresaleActive is true and isClaimingActive false at the block; gallax() returns the zero address.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: _verifySignature compares the raw ecrecover result with _signer (line 225) and has no other path.
- Ruled out: a fixed gas amount: the recovery is the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: the owner can also grant allocations without any signature through setVestingSchedules (lines 612-692, onlyOwner).
- Ruled out: unused implementation: this address is the initialized proxy (sale flag on, signer and owner set); the implementation's own initializer is disabled (version slot all ones).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
