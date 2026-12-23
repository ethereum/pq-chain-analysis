---
id: wbt4referral-784c47a1-rotate-signer-before-migrating
format: 2
title: Signed request signer key must rotate before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: A stored address is trusted for signed requests, and an owner-guarded setter exists for it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x784c47a118adda8b778f8fc24308c33f872e8930'
  name: WBT4Referral
  code: verified
  code_url: https://etherscan.io/address/0x784c47a118adda8b778f8fc24308c33f872e8930#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8d5d41ae0aeacd591515f442d30759716707337c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x784c47a118adda8b778f8fc24308c33f872e8930'
  file: bdc_fixed.sol
  line: 2219
  has: contract WBT4Referral is Declaration, Ownable {
  says: the declaration line names WBT4Referral
  for:
  - name
  - what
- id: decl
  source: '0x784c47a118adda8b778f8fc24308c33f872e8930'
  file: bdc_fixed.sol
  line: 2230
  has: address public SmartWalletOwner;
  says: SmartWalletOwner is a stored address
  for:
  - justification
  - what
- id: recover
  source: '0x784c47a118adda8b778f8fc24308c33f872e8930'
  file: bdc_fixed.sol
  line: 2383
  has: address signer = hash.recover(_signature);
  says: a signature is recovered to an address
  for:
  - evidence-1
  - what
- id: compare
  source: '0x784c47a118adda8b778f8fc24308c33f872e8930'
  file: bdc_fixed.sol
  line: 2384
  has: require(signer == SmartWalletOwner, "Signature is invalid");
  says: the recovered address is compared with SmartWalletOwner
  for:
  - evidence-1
  - justification
  - what
- id: set-head
  source: '0x784c47a118adda8b778f8fc24308c33f872e8930'
  file: bdc_fixed.sol
  line: 2628
  has: function setSmartWalletOwner(address _smartWalletOwner) public onlyOwner {
  says: the setter header carries onlyOwner
  for:
  - evidence-2
  - justification
- id: flag1-decl
  source: '0x784c47a118adda8b778f8fc24308c33f872e8930'
  file: bdc_fixed.sol
  line: 2260
  has: bool public eth_token_purchase_enabled = false;
  says: declaration of the first flag
  for:
  - what
- id: flag2-decl
  source: '0x784c47a118adda8b778f8fc24308c33f872e8930'
  file: bdc_fixed.sol
  line: 2261
  has: bool public eth_subscription_purchase_enabled = false;
  says: declaration of the second flag
  for:
  - what
- id: signer
  call: '0x784c47a118adda8b778f8fc24308c33f872e8930'
  fn: SmartWalletOwner()(address)
  is: '0xddd6c26449617db919519cd6b39a16f28a855231'
  says: the stored address at the block
  for:
  - what
- id: signer-code
  code: '0xddd6c26449617db919519cd6b39a16f28a855231'
  is: empty
  says: that address has no code
  for:
  - what
- id: signer-nonce
  nonce: '0xddd6c26449617db919519cd6b39a16f28a855231'
  is: 5835
  says: that address has a transaction count of 5835
  for:
  - what
- id: owner
  call: '0x784c47a118adda8b778f8fc24308c33f872e8930'
  fn: owner()(address)
  is: '0x8d5d41ae0aeacd591515f442d30759716707337c'
  says: the owner at the block
  for:
  - notes
- id: owner-code
  code: '0x8d5d41ae0aeacd591515f442d30759716707337c'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner holds an EIP-7702 delegation
  for:
  - notes
- id: guard
  call: '0x784c47a118adda8b778f8fc24308c33f872e8930'
  fn: setSmartWalletOwner(address)
  args:
  - '0xddd6c26449617db919519cd6b39a16f28a855231'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: a call from another account reverts
  for:
  - evidence-2
  - justification
- id: flag1
  call: '0x784c47a118adda8b778f8fc24308c33f872e8930'
  fn: eth_token_purchase_enabled()(bool)
  is: false
  says: first flag reads false
  for:
  - what
- id: flag2
  call: '0x784c47a118adda8b778f8fc24308c33f872e8930'
  fn: eth_subscription_purchase_enabled()(bool)
  is: false
  says: second flag reads false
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
- who: r-0x784c47a1, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-128, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A stored address is trusted for signed requests, and an owner-guarded setter
    exists for it. (candidate); the refuter was agree, with no objections.'
- who: "reader-128"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: recover/compare (2383-2384), SmartWalletOwner EOA (no code, nonce 5835), onlyOwner setter (2628) with guard revert, both flags read false."
  claims: "3ff438705913a967c70d2bdeb7c4163b65ce19c21869f3c39ad6fdb68fcdf7c0"
related: []
---

## What happens

WBT4Referral checks that the address recovered from a signature equals its stored SmartWalletOwner. That address has no code and a transaction count of 5835. The flags eth_token_purchase_enabled and eth_subscription_purchase_enabled read false.

## Evidence

- [The signature check](https://etherscan.io/address/0x784c47a118adda8b778f8fc24308c33f872e8930#code) compares the recovered address with SmartWalletOwner.
- [setSmartWalletOwner](https://etherscan.io/address/0x784c47a118adda8b778f8fc24308c33f872e8930#code) is guarded by onlyOwner; a call from another account reverts.

## Reviewer notes

### Mechanism

Checks recover and compare: one signed function recovers the signer and requires it to equal the stored address (decl, signer). Check set-head shows the setter header with onlyOwner; guard shows another caller reverts. Checks flag1 and flag2 read the two flags.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Whether the owner, which holds an EIP-7702 delegation (owner-code), can call the setter is not read here.
- Ruled out: The guards of the other signed functions are not read here.

### Questions

- Can the owner (owner-code: delegated code) reach setSmartWalletOwner? Not read; no action is stated.
- The other signed functions' guards are not read; the live or dormant state of those paths is unread.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
