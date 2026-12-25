---
id: amlokprojectwallet-f4565a4e-fixed-signer
format: 2
title: Project owner's USDC locks if the platform signer's account takes real code
status: confirmed
severity: CRITICAL
justification: The owner submits a platform signature and loses; the key is fixed and only the platform's account
  can vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4565a4e080d348e91a632419c3d72d93e6b9715'
  name: AmlokProjectWallet
  code: verified
  code_url: https://etherscan.io/address/0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c#code
  proxy_of: '0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c'
  copies: 24
  family: 0d40925510b7f31240a9edb9fed1b3eb
  upgradeable: 'no'
  admin: '0x7985e0cbaacbd5f47ba630744935ab575a70c1c9'
value:
  usd: 535
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Withdraw the USDC with a platform signature before the platform signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c'
  file: contracts/Amlok2/AmlokProjectWallet.sol
  lines:
  - 56
  - 57
  has: require(signer == _signer
  says: withdrawal recovers the signature and requires the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-once
  source: '0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c'
  file: contracts/Amlok2/AmlokProjectWallet.sol
  line: 46
  has: _signer = signer;
  says: _signer is set in initialize
  for:
  - justification
  - what
- id: init-once
  source: '0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c'
  file: contracts/Amlok2/AmlokProjectWallet.sol
  line: 36
  has: address signer) initializer public {
  says: initialize, the only writer of _signer, runs once
  for:
  - justification
  - what
- id: owner-sends
  source: '0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c'
  file: contracts/Amlok2/AmlokProjectWallet.sol
  line: 49
  has: function withdrawal(uint256 fixedFeeAmount, uint256 nonce, bytes memory signature) external onlyOwner nonReentrant {
  says: only the wallet's owner sends a withdrawal, carrying the platform signer's signature
  for:
  - justification
  - what
- id: owner-paid
  source: '0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c'
  file: contracts/Amlok2/AmlokProjectWallet.sol
  line: 63
  has: _token.transfer(msg.sender, amount);
  says: the withdrawn USDC, less fees, goes to the owner who sent it
  for:
  - justification
  - what
- id: signer
  call: '0xf4565a4e080d348e91a632419c3d72d93e6b9715'
  fn: _signer()(address)
  is: '0x76e9c5a7e91a4da13be2695de2fb3ee4a54c73e1'
  says: the stored signer
  for:
  - action
  - what
- id: signer-eoa
  code: '0x76e9c5a7e91a4da13be2695de2fb3ee4a54c73e1'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: owner
  call: '0xf4565a4e080d348e91a632419c3d72d93e6b9715'
  fn: owner()(address)
  is: '0x7985e0cbaacbd5f47ba630744935ab575a70c1c9'
  says: the owner who calls withdrawal
  for:
  - action
  - what
  - whose
- id: unlocked
  call: '0xf4565a4e080d348e91a632419c3d72d93e6b9715'
  fn: getIsLocked()(bool)
  is: false
  says: the wallet is unlocked at the block
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf4565a4e080d348e91a632419c3d72d93e6b9715'
  is: '535000100'
  says: the wallet holds 535 USDC
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-f4565a4e, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AmlokProjectWallet (535 USDC, the project''s raised funds): withdrawals need the platform signer''s
    signature, set once at setup with no setter; it locks if that signer''s account takes real code. Re-rated HIGH
    to INFORMATIONAL, PQ-17. Refuter agreed (whose = users holds: the owner is a separate project creator).'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawal (AmlokProjectWallet.sol:49-57) is the only exit, owner-sent, requires _signer set only in initialize; wallet unlocked with 535 USDC; owner cannot make the signer vouch"
  claims: "1ad6286b1f574f0f900e4367d6ea144850e108dfa19b3e265dc1183a3a52464c"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 10 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "7a1887cf6fd4b76d9906d67171e25bfc33bb2ad151b8f87d4a11a081c9f52818"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 10 checks and header facts re-ran ok, no other card covers this issue; the owner loses the USDC and only the platform signer's account could vouch: CRITICAL by R3/R4."
  claims: "7a1887cf6fd4b76d9906d67171e25bfc33bb2ad151b8f87d4a11a081c9f52818"
related: []
---

## What happens

This project wallet pays its USDC only when its owner sends a withdrawal with a platform signer's signature. That key is set once at setup; nothing replaces it. If its account takes real code, the owner loses the funds: a warm signer does not help, and only the platform's own account can vouch.

## Evidence

- [withdrawal](https://etherscan.io/address/0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c#code) recovers the signature and requires it to equal _signer.

## Reviewer notes

### Mechanism

withdrawal (lines 49-67) is onlyOwner, needs the wallet unlocked, recovers an ECDSA signature over (wallet, nonce, fee) and requires it to equal _signer, then sends the whole USDC balance minus fees to the owner. _signer is written only in initialize (line 46); the contract has no other function that moves tokens. At the block the wallet is unlocked, holds 535 USDC, its owner and signer are accounts without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 24 addresses run this code.
- Ruled out: an ERC-1271 path: withdrawal uses ECDSA.recover only (line 56).
- Ruled out: another exit for the USDC: the contract's only token transfers are in withdrawal (lines 63-64).
- Ruled out: copies: 23 other wallets run this code; this card is this address's own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: #3439: kept with unfixed: third-party: the owner submits the fixed platform signer's signature and cannot make that account vouch.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
