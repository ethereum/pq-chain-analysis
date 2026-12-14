---
id: pendleeusdsy-7e16e425-signed-shortcut-lost
format: 2
title: SY-eUSD holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e16e4253ce4a1c96422a9567b23b4b5ebc207f1'
  name: PendleEUSDSY
  code: verified
  code_url: https://etherscan.io/address/0x7e16e4253ce4a1c96422a9567b23b4b5ebc207f1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell SY-eUSD holders to call approve directly, not sign permits, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x7e16e4253ce4a1c96422a9567b23b4b5ebc207f1'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x7e16e4253ce4a1c96422a9567b23b4b5ebc207f1'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 54
  - 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must be the holder, and then the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x7e16e4253ce4a1c96422a9567b23b4b5ebc207f1'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 45
  has: require(block.timestamp <= deadline
  says: the only time guard on permit is the signer's own deadline
  for:
  - what
- id: nopause
  source: '0x7e16e4253ce4a1c96422a9567b23b4b5ebc207f1'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 36
  - 44
  has: ) public virtual override {
  says: permit's declaration carries no pause modifier
  for:
  - what
- id: approve
  source: '0x7e16e4253ce4a1c96422a9567b23b4b5ebc207f1'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 135
  - 139
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pause
  source: '0x7e16e4253ce4a1c96422a9567b23b4b5ebc207f1'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 188
  - 200
  has: internal virtual override whenNotPaused {}
  says: the owner's pause guards only token transfers
  for:
  - what
- id: paused
  call: '0x7e16e4253ce4a1c96422a9567b23b4b5ebc207f1'
  fn: paused()(bool)
  is: false
  says: transfers are not paused at the block
  for:
  - what
- id: owner
  call: '0x7e16e4253ce4a1c96422a9567b23b4b5ebc207f1'
  fn: owner()(address)
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the owner who can pause
  for:
  - what
- id: ownercode
  code: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  is: contract
  says: the owner is a contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7e16e425, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SY-eUSD (Pendle SY wrapper) permit checks only ECDSA, with no ERC-1271 path; a holder whose account
    takes real code loses permit but keeps approve. INFORMATIONAL PQ-19; live at the block (the owner''s pause does
    not guard permit, paused() false). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA only and has no pause guard (PendleERC20Permit.sol:36-56), approve stays direct (PendleERC20.sol:135-139); paused() false, so the path is live"
  claims: "541c9a3a9b133d36a7a234d438c473c0973c93d8e46bedb3433dc195a21964e0"
related: []
---

## What happens

SY-eUSD's permit sets an allowance when the holder's ECDSA signature recovers to the holder, before its deadline. It is live: no pause guards it, and transfers are unpaused; the owner, a contract, can pause transfers. A holder whose account takes real code loses permit; approve stays open to it.

## Evidence

- [permit](https://etherscan.io/address/0x7e16e4253ce4a1c96422a9567b23b4b5ebc207f1#code) recovers the signer with ECDSA and requires it to equal the holder; approve sets the caller's allowance.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 36-57) checks the deadline, uses the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover(hash, v, r, s) and requires it to equal owner, then calls _approve. Its declaration carries no whenNotPaused modifier and _approve touches no pause flag. approve (PendleERC20.sol, lines 135-139) sets the allowance of msg.sender with no signature. pause/unpause (SYBase.sol, lines 188-200) are onlyOwner and guard only _beforeTokenTransfer, so a pause stops transfers and transferFrom, not permit or approve. paused() is false at the block; owner() is 0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e, which holds code, and pendingOwner is unset.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit recovers with ECDSA only (line 53) and the verified sources contain no isValidSignature.
- Ruled out: a proxy: the tool read no proxy and upgradeable no; the code runs at this address.
- Ruled out: an effect without migration: the recovery is OpenZeppelin's ecrecover call with all gas forwarded, and the dossier lists no replay that fails under EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
