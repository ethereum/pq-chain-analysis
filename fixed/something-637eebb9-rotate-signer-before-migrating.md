---
id: something-637eebb9-rotate-signer-before-migrating
format: 2
title: 'Something: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Signing is off in the current sale period. If the owner turns it on, a signer with real code breaks mint.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e'
  name: Something
  code: verified
  code_url: https://etherscan.io/address/0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6a5d63f2a5dfdd36f9b9af3348b6e9db08fe39bf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e'
  file: contracts/Something.sol
  line: 108
  has: address signer = ECDSA.recover(message, sign);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e'
  file: contracts/Something.sol
  line: 109
  has: require(signer == owner(), "illegal signature");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e'
  fn: owner()(address)
  is: '0x6a5d63f2a5dfdd36f9b9af3348b6e9db08fe39bf'
  says: Its owner is 0x6a5d63f2a5dfdd36f9b9af3348b6e9db08fe39bf at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x6a5d63f2a5dfdd36f9b9af3348b6e9db08fe39bf'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e'
  file: 'contracts/Something.sol'
  line: 105
  has: 'if (period.info.sign) {'
  says: 'mint recovers a signature only when the current period has signing on'
  for: [what, justification, notes]
- id: shut-state
  call: '0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e'
  fn: 'periodState()(uint256)'
  is: 1
  says: 'the current sale period is period 1 at the block'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e'
  fn: 'periodInfo(uint256)((uint256,uint256,uint256,uint256,bool))'
  args: [1]
  is: [2, 9000, 196, 0, false]
  says: 'period 1 has sign false at the block: the signed path of mint is shut'
  for: [what, evidence-2, justification, notes]
- id: shut-setter
  source: '0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e'
  file: 'contracts/Something.sol'
  lines: [151, 152]
  has: 'function setPeriodSign(uint256 state, bool newSign) external onlyOwner { _getPeriod(state).info.sign = newSign;'
  says: 'the owner can turn signing on with setPeriodSign'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e'
  fn: 'owner()(address)'
  is: '0x6a5d63f2a5dfdd36f9b9af3348b6e9db08fe39bf'
  says: 'the owner, who can call setPeriodSign, is 0x6a5d63f2a5dfdd36f9b9af3348b6e9db08fe39bf'
  for: [what, evidence-2, notes]
- id: shut-owner-live
  nonce: '0x6a5d63f2a5dfdd36f9b9af3348b6e9db08fe39bf'
  min: 1
  says: 'the owner has sent transactions: a live key without code'
  for: [what, evidence-2, notes]
- id: shut-cap
  call: '0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e'
  fn: 'MAX_SUPPLY()(uint256)'
  is: 10000
  says: 'the total cap is 10000'
  for: [notes]
- id: shut-minted
  call: '0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e'
  fn: 'totalSupply()(uint256)'
  is: 1196
  says: '1196 minted at the block: the cap does not close the path for good'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: mint recovers with ECDSA and requires owner() (Something.sol:108-109), no 1271 selector; transferOwnership exists; owner 0x6a5d\u202639bf has no code at the block"
  claims: "ad1ae578ffe4d1616562631a547aeb6ae33f0b42a40ebf0387295b59f4d8d4a3"
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires owner()'s ECDSA signature when period.sign (lines 105-109, no 1271); period 1 has sign off; owner 0x6a5d is a live EOA (nonce 71) that can setPeriodSign and transferOwnership"
  claims: "2dfc50118c850d8a9d913ef8fe7f8b55fb075d217dafded0d781c524148631b8"
related: []
---

## What happens

Something's mint checks its owner's ECDSA signature only in a sale period with signing on, and at the block the current period has it off: the signed path is shut. The owner can turn it on; then an owner with real code breaks it. EIP-7702 delegations still work. The owner can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership](https://etherscan.io/address/0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e#code) changes the signer; only the owner can call it. Signing is off in the current sale period; the owner can turn it on with [setPeriodSign](https://etherscan.io/address/0x637eebb9c2ab4c947eb9189c7a5dfc43f409c04e#code).
- The signer at the block is [0x6a5d…39bf](https://etherscan.io/address/0x6a5d63f2a5dfdd36f9b9af3348b6e9db08fe39bf), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/Something.sol, line 90) recovers a signer on line 108 and tests it on line 109 against its owner (owner() returns 0x6a5d63f2a5dfdd36f9b9af3348b6e9db08fe39bf). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: periodState() is 1 and periodInfo(1) has sign false, so mint skips the recovery (line 105). The owner, an account without code that has sent transactions, can turn signing on with setPeriodSign (line 151); 1196 of the 10000 cap are minted and no stop flag exists, so the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#515) states the shut signed path and how it reopens; migration notice and rating stand.
