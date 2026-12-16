---
id: planetpurchase-4b083ea3-rotate-signer-before-migrating
format: 2
title: Signer of requestPurchase must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer moves to real code; the owner can replace the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b083ea348c678c13c6243fced53bc3f5f6bdc4f'
  name: PlanetPurchase
  code: verified
  code_url: https://etherscan.io/address/0x0d1df4d3c195406a37ceffeaff28394191870cae#code
  proxy_of: '0x0d1df4d3c195406a37ceffeaff28394191870cae'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc12e91587890a421203d20dda8dadc353dac87bf'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecr
  source: '0x0d1df4d3c195406a37ceffeaff28394191870cae'
  file: contracts/PlanetPurchase.sol
  has: if (ecrecover(keccak256(invoice), v, r, s) == _signer) {
  says: the signature is recovered with ecrecover and compared with the stored signer
  line: 98
  for:
  - evidence-1
  - justification
  - what
- id: fn
  source: '0x0d1df4d3c195406a37ceffeaff28394191870cae'
  file: contracts/PlanetPurchase.sol
  has: revert("The signatures are different");
  says: requestPurchase reverts when the recovered address differs
  lines:
  - 85
  - 137
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x0d1df4d3c195406a37ceffeaff28394191870cae'
  file: contracts/PlanetPurchase.sol
  has: function setSigner(address signer) external onlyOwner {
  says: setSigner is owner-only
  line: 158
  for:
  - action
  - justification
  - what
- id: endsrc
  source: '0x0d1df4d3c195406a37ceffeaff28394191870cae'
  file: contracts/PlanetPurchase.sol
  has: require(_curRound <= _endRound
  says: the purchase requires the current round at most the end round
  lines:
  - 112
  - 113
  for:
  - what
- id: owner
  call: '0x4b083ea348c678c13c6243fced53bc3f5f6bdc4f'
  fn: owner()(address)
  is: '0xC12E91587890a421203d20DdA8dAdc353Dac87Bf'
  says: the owner read through the proxy
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x4b083ea348c678c13c6243fced53bc3f5f6bdc4f'
  fn: _signer()(address)
  is: '0xFdb0B44B8ec4F0cdCA3b94847440d0EdF404daFd'
  says: the stored signer read through the proxy
  for:
  - what
- id: scode
  code: '0xfdb0b44b8ec4f0cdca3b94847440d0edf404dafd'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: snonce
  nonce: '0xfdb0b44b8ec4f0cdca3b94847440d0edf404dafd'
  is: 0
  says: the signer has sent no transaction
  for:
  - what
- id: rounds
  call: '0x4b083ea348c678c13c6243fced53bc3f5f6bdc4f'
  fn: getSalesInfo()(uint32,uint256)
  is:
  - 12
  - 110
  says: the current round reads 12
  for:
  - what
- id: endr
  call: '0x4b083ea348c678c13c6243fced53bc3f5f6bdc4f'
  fn: _endRound()(uint32)
  is: '11'
  says: the end round reads 11
  for:
  - what
- id: slot
  storage: '0x4b083ea348c678c13c6243fced53bc3f5f6bdc4f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000d1df4d3c195406a37ceffeaff28394191870cae'
  says: the proxy runs the implementation the source checks read
  for:
  - notes
- id: setend
  source: '0x0d1df4d3c195406a37ceffeaff28394191870cae'
  file: contracts/PlanetPurchase.sol
  line: 184
  has: function setEndRound(uint32 round) external onlyOwner {
  says: setEndRound is owner-only
  for:
  - what
- id: closedcall
  call: '0x4b083ea348c678c13c6243fced53bc3f5f6bdc4f'
  data: '0xb6ae09bf0000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000001c302644296f5803aebfbd4279eec5becaea641794229b21f431a1481cc3a5617045b4ab0b111f31b5b01e0df2b9bc2578c11409051bc59ca69d65ed07669ea7c2000000000000000000000000000000000000000000000000000000000000000c6162637c31327c317c3130300000000000000000000000000000000000000000'
  override:
    '0x4b083ea348c678c13c6243fced53bc3f5f6bdc4f':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000c9': '0x007e5f4552091a69125d5dfcb7b8c2659029395bdf0100000000000000706401'
  reverts_with: Smart contract is closed.
  says: with the stored signer replaced by a test key that signed an invoice for round 12, requestPurchase reverts
    with the closed message
  for:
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
- who: r-0x4b083ea3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what happens: state that the sale is closed now (round 12 beyond end round 11) and that the live
    owner can reopen it with setEndRound, so the notice is for a dormant but restartable contract (the card was
    edited after this answer)'
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: requestPurchase recovers with ecrecover and compares with the stored signer,
    which the owner replaces with setSigner; the first refuter disagreed on wording (state the closed path) and
    the reviewer then rejected the first rewording; the author then added a call check of the closed revert and
    stated it, so no new refuter was run.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ecrecover==_signer (line 98), onlyOwner setSigner/setEndRound, signer no code/nonce 0, rounds 12>11 and closedcall reverts with the closed message."
  claims: "b3675eba7048d615af05d8fc944d09c09b49ce4f7318cb5174ec54f6ff57a7ad"
related: []
---

## What happens

requestPurchase compares ecrecover with the stored signer. The signer has no code or sent transactions; the owner can replace it. With a matching signature it reverts "Smart contract is closed.": round 12 exceeds end round 11; the owner can change that. A signer with real code stops being recovered.

## Evidence

- [requestPurchase](https://etherscan.io/address/0x0d1df4d3c195406a37ceffeaff28394191870cae#code) compares the ecrecover result with the stored signer and otherwise reverts.

## Reviewer notes

### Mechanism

ecr and fn show requestPurchase compares the ecrecover result with the signer and reverts otherwise; setsigner shows the owner-only setter; signer, scode and snonce read the signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a proxy slot mismatch: slot shows the implementation that source checks read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
