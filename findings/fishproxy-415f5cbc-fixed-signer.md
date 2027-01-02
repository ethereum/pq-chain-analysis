---
id: fishproxy-415f5cbc-fixed-signer
format: 2
title: Account unlock stops working if its lock key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, receipt holders lose the unlock and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x415f5cbc212070719f607d18b620a6f7415dff74'
  name: FishProxy
  code: verified
  code_url: https://etherscan.io/address/0x415f5cbc212070719f607d18b620a6f7415dff74#code
  copies: 531
  family: 'f35a72f721bb6446ad77e6d9d7c8b7ef'
  upgradeable: 'no'
value:
  usd: 180
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Unlock the account with the lock key's receipt before that key's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x415f5cbc212070719f607d18b620a6f7415dff74'
  file: FishFactory.sol
  line: 109
  has: assert(ecrecover(sha3(uint8(0), target, newOwner), v, _r, _s) == lockAddr);
  says: unlock recovers the receipt's signer with ecrecover and requires it to be the lock key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x415f5cbc212070719f607d18b620a6f7415dff74'
  file: FishFactory.sol
  line: 87
  has: lockAddr = _lockAddr;
  says: the lock key is set when the account is created
  for:
  - action
  - evidence-1
  - justification
  - what
- id: clear
  source: '0x415f5cbc212070719f607d18b620a6f7415dff74'
  file: FishFactory.sol
  lines:
  - 111
  - 112
  has: lockAddr = 0x0;
  says: a successful unlock makes the caller owner and clears the lock key
  for:
  - justification
  - what
- id: transfer
  source: '0x415f5cbc212070719f607d18b620a6f7415dff74'
  file: FishFactory.sol
  lines:
  - 36
  - 38
  has: function transferOwnership(address newOwner) onlyOwner {
  says: the owner can hand the account to a new owner without the lock key
  for:
  - evidence-2
  - what
- id: forward
  source: '0x415f5cbc212070719f607d18b620a6f7415dff74'
  file: FishFactory.sol
  lines:
  - 56
  - 58
  has: function forward(address _destination, uint256 _value, bytes _data) onlyOwner {
  says: the owner can send the account's ETH and make calls from it
  for:
  - evidence-2
  - what
- id: locked
  call: '0x415f5cbc212070719f607d18b620a6f7415dff74'
  fn: isLocked()(bool)
  is: true
  says: the lock key is still set at the block
  for:
  - what
- id: lock
  storage: '0x415f5cbc212070719f607d18b620a6f7415dff74'
  slot: '0x1'
  is: '0x000000000000000000000000eaaa9055cd3ec255ecad3e3620705a2f99d8d032'
  says: the lock key is 0xeaaa9055cd3ec255ecad3e3620705a2f99d8d032
  for:
  - what
- id: lockcode
  code: '0xeaaa9055cd3ec255ecad3e3620705a2f99d8d032'
  is: empty
  says: the lock key's account has no code at the block
  for:
  - what
- id: locknonce
  nonce: '0xeaaa9055cd3ec255ecad3e3620705a2f99d8d032'
  is: 0
  says: the lock key has never sent a transaction
  for:
  - what
- id: owner
  call: '0x415f5cbc212070719f607d18b620a6f7415dff74'
  fn: getOwner()(address)
  is: '0x4b678e549c71e1b15d257a67aac281df5f006f7d'
  says: the current owner
  for:
  - evidence-2
  - what
- id: ownercode
  code: '0x4b678e549c71e1b15d257a67aac281df5f006f7d'
  is: empty
  says: the owner is an account with no code
  for:
  - what
- id: cap
  source: '0x415f5cbc212070719f607d18b620a6f7415dff74'
  file: FishFactory.sol
  line: 122
  has: assert(lockAddr == address(0) || this.balance <= 1e17);
  says: while locked, a deposit that takes the balance over 0.1 ETH fails
  for:
  - justification
  - what
- id: "who-sends"
  source: "0x415f5cbc212070719f607d18b620a6f7415dff74"
  file: "FishFactory.sol"
  line: 94
  has: "function unlock(bytes32 _r, bytes32 _s, bytes32 _pl) {"
  says: "unlock has no gate on its sender: whoever holds the receipt brings it"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  source: "0x415f5cbc212070719f607d18b620a6f7415dff74"
  file: "FishFactory.sol"
  line: 56
  has: "function forward(address _destination, uint256 _value, bytes _data) onlyOwner {"
  says: "the account's owner spends the ETH it holds"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-415f5cbc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the owner''s transfer is not an alternative to unlock: it leaves the lock set, and while
    locked the account refuses any ETH deposit over its 0.1 ETH balance cap (line 122, balance already at 0.1 ETH);
    the card should say that if the lock key migrates first the account stays capped for good, and that only unlock
    lifts it (the card was edited after this answer)'
- who: reader-34, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to the root issue fixed-signer: a FishProxy account (verified FishFactory code) whose unlock
    hands ownership to a caller with a receipt signed by the lock key set at creation; only the constructor writes
    it and unlock clears it, and there is no ERC-1271 path. If that key takes real code, unlock fails for good:
    a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact liveness. The refuter objected
    that an owner''s transfer is no alternative to unlock: the lock stays set, and while locked the account refuses
    ETH that would take it over 0.1 ETH (FishFactory.sol line 122), which only unlock lifts. The reader agreed and
    rewrote the justification, the action and What happens with that check. 530 other addresses run this code; a
    copies run follows the parent.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlock (FishFactory.sol:109) requires ecrecover == lockAddr, set only at line 87 and cleared at 112; node shows it still set to a codeless, never-used key"
  claims: "88f0f516a6dd29613383b1b1fc55554b200e4507211b510e398d5a92576f2242"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unlock only moves ownership of the account; the owner can still transfer and forward its ETH (transfer, forward checks), so no funds sit behind the signature; no setter for the lock key."
  claims: "d50ff475aa531252a79330177da9a5b74fe59f6a45a287793825aba6676b685c"
related: []
---

## What happens

This account gives ownership to a caller with a receipt signed by its lock key, set at creation and still set. If that key takes real code, unlock fails for good. Receipt holders cannot make it vouch. The owner can still transfer it and move funds out; only unlock lifts its 0.1 ETH deposit cap.

## Evidence

- [unlock](https://etherscan.io/address/0x415f5cbc212070719f607d18b620a6f7415dff74#code) recovers the receipt's signer with ecrecover and requires the lock key stored at creation.
- [transferOwnership and forward](https://etherscan.io/address/0x415f5cbc212070719f607d18b620a6f7415dff74#code) let the current owner hand over the account or move its funds without the lock key.

## Reviewer notes

### Mechanism

unlock (FishFactory.sol, lines 94-113) reads v, a target and a new owner from calldata, requires the target to be this address and the new owner to be the caller, and recovers the signer of sha3(uint8(0), target, newOwner) with ecrecover; it must equal lockAddr. On success the caller becomes owner and lockAddr is cleared (line 112). lockAddr is written only by the constructor (line 87) and cleared by unlock: no function replaces it. At the block lockAddr (storage slot 1) is 0xeaaa9055cd3ec255ecad3e3620705a2f99d8d032, an account with no code that has never sent a transaction. While lockAddr is set the fallback refuses deposits above a 0.1 ETH balance (line 122); the address holds 0.1 ETH. If the lock key's account takes real code, unlock can never succeed, lockAddr stays set, and the deposit cap stays. The owner (0x4b678e549c71e1b15d257a67aac281df5f006f7d, an account with no code) keeps transferOwnership (lines 36-38) and forward (lines 56-58), so nothing is locked. Amended text: receipt holders need the key's signature and lose the unlock when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 531 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a lock key with code: unlock has none (lines 94-113).
- Ruled out: a function that replaces lockAddr: only the constructor (line 87) writes it and unlock clears it (line 112), so the issue is a key with no way to replace it, not a rotation.
- Ruled out: a gas amount fixed in the code: the scanner reports no constant gas on the recovery, and the source calls ecrecover directly.
- Ruled out: a path closed for good: isLocked() is true and the lock key has no code at the block, so unlock still works today.
- Ruled out: other copies: the study counts 530 more addresses running this code; each has its own owner and lock key and is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).
