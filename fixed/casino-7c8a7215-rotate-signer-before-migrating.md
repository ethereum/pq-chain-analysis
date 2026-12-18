---
id: casino-7c8a7215-rotate-signer-before-migrating
format: 2
title: 'Casino: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "No USDT is available for a positive signed withdrawal. A deposit can restore it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7c8a721594f5b279426735c4d3b296848afb9edf'
  name: Casino
  code: verified
  code_url: https://etherscan.io/address/0x7c8a721594f5b279426735c4d3b296848afb9edf#code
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
  source: '0x7c8a721594f5b279426735c4d3b296848afb9edf'
  file: contracts/Casino.sol
  line: 140
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7c8a721594f5b279426735c4d3b296848afb9edf'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7c8a721594f5b279426735c4d3b296848afb9edf'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7c8a721594f5b279426735c4d3b296848afb9edf'
  file: contracts/Casino.sol
  line: 141
  has: return (receivedAddress != address(0) &&
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7c8a721594f5b279426735c4d3b296848afb9edf'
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
  call: '0x7c8a721594f5b279426735c4d3b296848afb9edf'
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
  source: '0x7c8a721594f5b279426735c4d3b296848afb9edf'
  file: contracts/Casino.sol
  line: 158
  has: safeTransfer(CasinoToken, _msgSender(), _amount)
  says: A positive withdrawal requires USDT at this address
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x7c8a721594f5b279426735c4d3b296848afb9edf'
  file: contracts/Casino.sol
  line: 125
  has: address(this), _amount
  says: A deposit funds this address
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  call: '0x7c8a721594f5b279426735c4d3b296848afb9edf'
  fn: CasinoToken()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: The withdrawal asset is USDT
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  call: '0x7c8a721594f5b279426735c4d3b296848afb9edf'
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
  - '0x7c8a721594f5b279426735c4d3b296848afb9edf'
  is: 0
  says: The contract holds none of the required token
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  call: '0x7c8a721594f5b279426735c4d3b296848afb9edf'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _validateSignature (Casino.sol:140-142) accepts only signerAddress (0xb82b\u20263708, no code) with no 1271 path; the owner, a live EOA, can replace it with updateSignerAddress (line 189)."
  claims: "a8a9c597befd0b37e17644adb63f258b2ca0084d74c79aa4000b64fa66f729c9"
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed withdrawal uses a safe USDT transfer, and the read shows zero inventory with deposits enabled."
  claims: "40a82aceac4e65d6295cd30787ed489b1daed78742bc42456bc6a414a5ea06db"
related: []
---

## What happens

Casino holds no USDT, so it cannot pay a positive signed withdrawal. A USDT deposit can reopen this path. The owner can replace the signer. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [withdraw](https://etherscan.io/address/0x7c8a721594f5b279426735c4d3b296848afb9edf#code) transfers USDT to the player. The contract has no USDT to send.
- [updateSignerAddress](https://etherscan.io/address/0x7c8a721594f5b279426735c4d3b296848afb9edf#code) changes the signer; only the owner can call it.
- The signer at the block is [0xb82b…3708](https://etherscan.io/address/0xb82b9b7344f9d18de0d462e91e0efe4b74a63708), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (contracts/Casino.sol, line 131) recovers a signer on line 140 and tests it on line 141 against the signer it keeps in storage (signerAddress() returns 0xb82b9b7344f9d18de0d462e91e0efe4b74a63708). Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/Casino.sol, line 189) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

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
