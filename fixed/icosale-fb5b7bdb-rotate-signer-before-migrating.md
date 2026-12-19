---
id: icosale-fb5b7bdb-rotate-signer-before-migrating
format: 2
title: 'ICOSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Its round ended on 2026-09-24. If the owner opens one, an owner key with real code stops sales; it can move first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  name: ICOSale
  code: verified
  code_url: https://etherscan.io/address/0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f#code
  copies: 10
  family: 31e6857ceb2bbcd3626a8a2eb2f6d1b9
  upgradeable: 'no'
  admin: '0x0a5e6bc849d8ae040bb56feeaf954a24c855f588'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  file: src/ICOSale.sol
  line: 331
  has: address recoveredAddress = ECDSA.recover(digest, _signature);
  says: _verifyReferralSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  file: src/ICOSale.sol
  line: 333
  has: require(recoveredAddress == owner(), Errors.InvalidSignature());
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  fn: owner()(address)
  is: '0x0a5e6bc849d8ae040bb56feeaf954a24c855f588'
  says: Its owner is 0x0a5e6bc849d8ae040bb56feeaf954a24c855f588 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x0a5e6bc849d8ae040bb56feeaf954a24c855f588'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: round-condition
  source: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  file: src/ICOSale.sol
  lines:
  - 268
  - 269
  has: require(block.timestamp >= r.startTime && block.timestamp <= r.endTime, Errors.InvalidTimeframe());
  says: every purchase needs the current round active and within its time window
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: round-sig
  source: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  file: src/ICOSale.sol
  line: 312
  has: require(_ref.roundId == currentRoundId, Errors.InactiveRound());
  says: a signature is valid only for the current round
  for:
  - what
  - notes
- id: current-round
  call: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  fn: currentRoundId()(uint256)
  is: '2'
  says: round 2 is the current round at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: round-ended
  call: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  fn: rounds(uint256)(uint256,uint256,uint256,uint256,uint256,bool)
  args:
  - '2'
  is:
  - 1764356279
  - 1790276279
  - 14000000000000000
  - 78000000000000000000000000
  - 7787679573116165114285691
  - true
  says: round 2 ends at 1790276279 (2026-09-24), before the block's time
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: not-finalized
  call: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  fn: saleFinalized()(bool)
  is: 'false'
  says: the sale is not finalized, so the owner can still set a new round
  for:
  - what
  - action
  - notes
- id: round-setter
  source: '0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f'
  file: src/ICOSale.sol
  lines:
  - 168
  - 172
  has: require(!saleFinalized, Errors.SaleAlreadyFinalized());
  says: the owner can open a new round with setNewRound while the sale is not finalized
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0x0a5e6bc849d8ae040bb56feeaf954a24c855f588'
  min: 1
  says: the owner has sent transactions
  for:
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: ICOSale.sol:331-333 recovers with ECDSA and requires owner(); there is no 1271 path; transferOwnership is present; owner 0x0a5e\u2026f588 has no code; the sale is not finalized."
  claims: "d36fb81526783e30b995a4dafe7a72095c3735306feb5a00ae66f07287d9a71e"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: round 2 ended 2026-09-24, not finalized; setNewRound onlyOwner; signatures checked vs owner (ICOSale.sol:333), movable by transferOwnership"
  claims: "b58af05443e9089490ccb50321d59c1d51e3a2d66571405b53b8463fdb9f2c34"
related: []
---

## What happens

ICOSale's signed purchases, buyETH and buyToken, are dormant: its current round ended on 2026-09-24. If the owner opens a new round, purchases need the owner's ECDSA signature and fail if the owner's account takes real code; EIP-7702 delegations still work. The owner can move ownership first.

## Evidence

- [buyETH and buyToken](https://etherscan.io/address/0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f#code) check an ECDSA signature against the owner, then need the current round within its time window.
- [setNewRound](https://etherscan.io/address/0xfb5b7bdbf3acb4b7bf3ecd9d5d9bc9542872295f#code) opens a new round while the sale is not finalized; only the owner can call it.
- Round 2 ended on 2026-09-24; the owner is [0x0a5e…f588](https://etherscan.io/address/0x0a5e6bc849d8ae040bb56feeaf954a24c855f588), an account without code.

## Reviewer notes

### Mechanism

_verifyReferralSignature (src/ICOSale.sol, line 310) recovers a signer on line 331 and tests it on line 333 against its owner (owner() returns 0x0a5e6bc849d8ae040bb56feeaf954a24c855f588). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentRoundId is 2 and round 2 ended on 2026-09-24, so lines 268-269 refuse every purchase. The sale is not finalized, and the owner, an account without code that has sent transactions, can open a round with setNewRound (line 168); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states round 2, ended on 2026-09-24, and the owner's setNewRound that reopens sales; migration notice and rating stand.
