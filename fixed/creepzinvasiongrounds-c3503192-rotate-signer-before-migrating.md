---
id: creepzinvasiongrounds-c3503192-rotate-signer-before-migrating
format: 2
title: 'CreepzInvasionGrounds: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3503192343eae4b435e4a1211c5d28bf6f6a696'
  name: CreepzInvasionGrounds
  code: verified
  code_url: https://etherscan.io/address/0xc3503192343eae4b435e4a1211c5d28bf6f6a696#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa6b9abfac3cd3cf4a4bf92afc6408572683381ac'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc3503192343eae4b435e4a1211c5d28bf6f6a696'
  file: contracts/staking/CBCStaking.sol
  line: 303
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc3503192343eae4b435e4a1211c5d28bf6f6a696'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc3503192343eae4b435e4a1211c5d28bf6f6a696'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc3503192343eae4b435e4a1211c5d28bf6f6a696'
  file: contracts/staking/CBCStaking.sol
  line: 304
  has: return (receivedAddress != address(0) && receivedAddress == signerAddress);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc3503192343eae4b435e4a1211c5d28bf6f6a696'
  file: contracts/staking/CBCStaking.sol
  line: 400
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc3503192343eae4b435e4a1211c5d28bf6f6a696'
  fn: signerAddress()(address)
  is: '0x3f2c152b91d1ca6ab86a94f113e778aa2ee8dffc'
  says: The signer it keeps in storage is 0x3f2c152b91d1ca6ab86a94f113e778aa2ee8dffc at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x3f2c152b91d1ca6ab86a94f113e778aa2ee8dffc'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xc3503192343eae4b435e4a1211c5d28bf6f6a696'
  file: 'CBCStaking.sol'
  line: 109
  has: 'require(!depositPaused, "Deposit paused");'
  says: 'deposit reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xc3503192343eae4b435e4a1211c5d28bf6f6a696'
  fn: 'depositPaused()(bool)'
  is: true
  says: 'depositPaused at the block: deposit is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xc3503192343eae4b435e4a1211c5d28bf6f6a696'
  file: 'CBCStaking.sol'
  lines: [393, 394]
  has: 'function pauseDeposit(bool _pause) public onlyOwner { depositPaused = _pause;'
  says: 'the owner can unpause it with pauseDeposit'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xc3503192343eae4b435e4a1211c5d28bf6f6a696'
  fn: 'owner()(address)'
  is: '0xa6b9abfac3cd3cf4a4bf92afc6408572683381ac'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit is shut at the block (depositPaused() read; CBCStaking.sol:109); the owner can reopen it with pauseDeposit (line 393); recovery against the signer, no 1271 selector."
  claims: "0320bb6c4453638172f284662aa0d4685456780099a16aaf4a96d40819536a20"
related: []
---

## What happens

CreepzInvasionGrounds's deposit checks the stored signer's ECDSA signature, and at the block deposit is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks deposit. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xc3503192343eae4b435e4a1211c5d28bf6f6a696#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignerAddress and pauseDeposit](https://etherscan.io/address/0xc3503192343eae4b435e4a1211c5d28bf6f6a696#code) change the signer and reopen deposit, which is shut at the block.
- The signer at the block is [0x3f2c…dffc](https://etherscan.io/address/0x3f2c152b91d1ca6ab86a94f113e778aa2ee8dffc), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (contracts/staking/CBCStaking.sol, line 294) recovers a signer on line 303 and tests it on line 304 against the signer it keeps in storage (signerAddress() returns 0x3f2c152b91d1ca6ab86a94f113e778aa2ee8dffc). Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/staking/CBCStaking.sol, line 400) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: depositPaused() is true at the block, so deposit reverts (line 109). The owner, an account without code that has sent transactions, can unpause it with pauseDeposit (line 393); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
