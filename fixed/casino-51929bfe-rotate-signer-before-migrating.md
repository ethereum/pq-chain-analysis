---
id: casino-51929bfe-rotate-signer-before-migrating
format: 2
title: 'Casino: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "No USDT is available for a positive signed withdrawal record. A deposit can restore it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51929bfe4eed5dac0d358fd9c9fd746b83c184d1'
  name: Casino
  code: verified
  code_url: https://etherscan.io/address/0x51929bfe4eed5dac0d358fd9c9fd746b83c184d1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdec5332804c0ffbd1faa8a1b07c6cc8532cedb7b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x51929bfe4eed5dac0d358fd9c9fd746b83c184d1'
  file: contracts/Casino.sol
  line: 137
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x51929bfe4eed5dac0d358fd9c9fd746b83c184d1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x51929bfe4eed5dac0d358fd9c9fd746b83c184d1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x51929bfe4eed5dac0d358fd9c9fd746b83c184d1'
  file: contracts/Casino.sol
  line: 138
  has: return (receivedAddress != address(0) &&
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x51929bfe4eed5dac0d358fd9c9fd746b83c184d1'
  file: contracts/Casino.sol
  line: 189
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x51929bfe4eed5dac0d358fd9c9fd746b83c184d1'
  fn: signerAddress()(address)
  is: '0xb82b9b7344f9d18de0d462e91e0efe4b74a63708'
  says: The signer it keeps in storage is 0xb82b9b7344f9d18de0d462e91e0efe4b74a63708 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb82b9b7344f9d18de0d462e91e0efe4b74a63708'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0x51929bfe4eed5dac0d358fd9c9fd746b83c184d1'
  file: contracts/Casino.sol
  line: 154
  has: CasinoToken.balanceOf(address(this)) >= _amount
  says: A positive withdrawal requires USDT at this address
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x51929bfe4eed5dac0d358fd9c9fd746b83c184d1'
  file: contracts/Casino.sol
  line: 122
  has: address(this), _amount
  says: A deposit funds this address
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  call: '0x51929bfe4eed5dac0d358fd9c9fd746b83c184d1'
  fn: CasinoToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: The withdrawal asset is USDT
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  call: '0x51929bfe4eed5dac0d358fd9c9fd746b83c184d1'
  fn: depositPaused()(bool)
  is: false
  says: Deposits are enabled
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x51929bfe4eed5dac0d358fd9c9fd746b83c184d1'
  is: 0
  says: The contract holds none of the required token
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  call: '0x51929bfe4eed5dac0d358fd9c9fd746b83c184d1'
  fn: owner()(address)
  is: '0xdec5332804c0ffbd1faa8a1b07c6cc8532cedb7b'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Casino.sol:137-139 recovers with ECDSA and compares with stored signerAddress (0xb82b\u20263708, no code); owner-only updateSignerAddress (line 189) rotates it; no 1271 selector in bytecode."
  claims: "3e84d9c38e053ad614874cfddf776c4a22fe24b8c1c3b7b8a1cc94108a03d2f5"
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The record-only withdrawal requires sufficient USDT; balance is zero and deposits are enabled."
  claims: "e918848f37eb05a93ffc5c3fcfe4f1c3b4bf4033d283445e19708b23cfb8f027"
related: []
---

## What happens

Casino holds no USDT, so it cannot record a positive signed withdrawal. A USDT deposit can reopen this path. The owner can replace the signer. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [withdraw](https://etherscan.io/address/0x51929bfe4eed5dac0d358fd9c9fd746b83c184d1#code) checks the contract’s USDT balance before recording the amount.
- [updateSignerAddress](https://etherscan.io/address/0x51929bfe4eed5dac0d358fd9c9fd746b83c184d1#code) changes the signer; only the owner can call it.
- The signer at the block is [0xb82b…3708](https://etherscan.io/address/0xb82b9b7344f9d18de0d462e91e0efe4b74a63708), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (contracts/Casino.sol, line 128) recovers a signer on line 137 and tests it on line 138 against the signer it keeps in storage (signerAddress() returns 0xb82b9b7344f9d18de0d462e91e0efe4b74a63708). Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/Casino.sol, line 189) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The configured token is USDT. The deposit switch is open and USDT can also be transferred directly to this address.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
