---
id: amlokprojectwallet-1a667f41-fixed-signer
format: 2
title: Project owner's USDC locks if the platform signer's account takes real code
status: confirmed
severity: CRITICAL
justification: The owner submits a platform signature and loses; the key is fixed and only the platform's account can vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x1a667f41798b37a732e20214a988c0e0595c58bd"
  name: "AmlokProjectWallet"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1a667f41798b37a732e20214a988c0e0595c58bd#code
  proxy_of: "0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c"
  copies: 24
  family: 0d40925510b7f31240a9edb9fed1b3eb
  upgradeable: "no"
  admin: "0xd74f26ec25d5ccda30b808beba2b22c6dcf05a2f"
value:
  usd: 148
  whose: users
  basis: held
activity:
  txs_90d:
  last:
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
  has: function withdrawal(uint256 fixedFeeAmount, uint256 nonce, bytes memory signature) external onlyOwner nonReentrant
    {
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
  call: '0x1a667f41798b37a732e20214a988c0e0595c58bd'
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
  call: '0x1a667f41798b37a732e20214a988c0e0595c58bd'
  fn: owner()(address)
  is: '0xd74f26ec25d5ccda30b808beba2b22c6dcf05a2f'
  says: the owner who calls withdrawal
  for:
  - whose
  - action
  - what
- id: unlocked
  call: '0x1a667f41798b37a732e20214a988c0e0595c58bd'
  fn: getIsLocked()(bool)
  is: false
  says: the wallet is unlocked at the block
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a667f41798b37a732e20214a988c0e0595c58bd'
  is: 147780000
  says: the wallet holds 147.78 USDC
  for:
  - whose
  - what
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Clone with no upgrade; the owner sends withdrawal and is paid the USDC, only on the platform key's signature; the key is set once in initialize; whose is users: the owner's own USDC"
  claims: "83125debd103af7b188dfd4cb6bc3edfba521562a8b4565f8621eebb03379295"
- who: "siriusthemaster:reader-5393, Grok"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran at the card block: fixed signer/peers with no update, rescue, or exit path; others lose funds or have them locked, so CRITICAL under R3/R4 (the owner, 2026-12-25)."
  claims: "fc22e0b095932c8b4affc3d6198dc39760d060853a224a1bbbe410bf223fd76b"
related:
- amlokprojectwallet-f4565a4e-fixed-signer
---

## What happens

This project wallet pays its USDC only when its owner sends a withdrawal with a platform signer's signature. That key is set once at setup; nothing replaces it. If its account takes real code, the owner loses the funds: a warm signer does not help, and only the platform's own account can vouch.

## Evidence

- [withdrawal](https://etherscan.io/address/0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c#code) recovers the signature and requires it to equal _signer.

## Reviewer notes

### Mechanism

Same code as the card amlokprojectwallet-f4565a4e-fixed-signer; its reading of the code applies unchanged to this copy, which has its own state. Values at the block that differ from that card's: owner 0xd74f26ec25d5ccda30b808beba2b22c6dcf05a2f; usdc 147780000.

### Checks

- eth_getCode at block 26,690,000: 45 bytes
- EIP-1167 clone of 0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c (fixed in the code)
- the clone's target: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0xd74f26ec25d5ccda30b808beba2b22c6dcf05a2f
- Routescan for 0x1a667f41798b37a732e20214a988c0e0595c58bd: verified, name AmlokProjectWallet
- Sourcify for 0x152e97bd9c8d5091db049aea84ec0d8bf416ce6c: verified, name AmlokProjectWallet
- value at block 26,690,000: 0.00 ETH + 1 priced token = $148

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of amlokprojectwallet-f4565a4e-fixed-signer, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: checked by a second reader (#5142): whose filled.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
