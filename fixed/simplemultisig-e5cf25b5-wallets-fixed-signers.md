---
id: simplemultisig-e5cf25b5-wallets-fixed-signers
format: 2
title: SimpleMultiSig 2-of-3 wallet locks if 2 owners move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if owners move their own accounts to real code; the owners are fixed, so funds lock once
  2 of 3 do.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2'
  name: SimpleMultiSig
  code: verified
  code_url: https://etherscan.io/address/0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2#code
  copies: 30
  family: d688310792885db893bfaabe001f819a
  upgradeable: 'no'
value:
  usd: 304
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move the funds to a new wallet before any owner moves its account to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: rec
  source: '0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2'
  file: SimpleMultiSig.sol
  line: 63
  has: address recovered = ecrecover(totalHash, sigV[i], sigR[i], sigS[i]);
  says: execute recovers each signature with ECDSA and requires an owner, in ascending order
  for:
  - evidence-1
  - justification
  - what
- id: thr
  source: '0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2'
  file: SimpleMultiSig.sol
  line: 53
  has: require(sigR.length == threshold
  says: execute needs exactly threshold signatures; the caller does not count
  for:
  - evidence-1
  - what
- id: fixed
  source: '0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2'
  file: SimpleMultiSig.sol
  lines:
  - 31
  - 41
  has: ownersArr = owners_;
  says: owners are set only in the constructor; no function changes them
  for:
  - action
  - evidence-1
  - justification
  - what
- id: thrv
  call: '0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2'
  fn: threshold()(uint256)
  is: '2'
  says: threshold is 2
  for:
  - justification
  - what
- id: len
  storage: '0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: ownersArr holds 3 owners
  for:
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2'
  is: '168193880000000000'
  says: the wallet holds this ETH at the block
  for:
  - action
  - what
  - whose
- id: own0
  call: '0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2'
  fn: ownersArr(uint256)(address)
  args:
  - '0'
  is: '0x88a622666aff6986e5a802f3f116e7e1bf883edb'
  says: owner 0 is 0x88a622666aff6986e5a802f3f116e7e1bf883edb
  for:
  - justification
  - what
  - whose
- id: own1
  call: '0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2'
  fn: ownersArr(uint256)(address)
  args:
  - '1'
  is: '0xaea5858af39c183cea15cde06aa12b8bea8ddb43'
  says: owner 1 is 0xaea5858af39c183cea15cde06aa12b8bea8ddb43
  for:
  - justification
  - what
  - whose
- id: own2
  call: '0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2'
  fn: ownersArr(uint256)(address)
  args:
  - '2'
  is: '0xcb1470bd0e7122692d7e605ae986403defb25a2e'
  says: owner 2 is 0xcb1470bd0e7122692d7e605ae986403defb25a2e
  for:
  - justification
  - what
  - whose
- id: code0
  code: '0x88a622666aff6986e5a802f3f116e7e1bf883edb'
  is: empty
  says: owner 0x88a622666aff6986e5a802f3f116e7e1bf883edb has no code at the block
  for:
  - what
- id: code1
  code: '0xaea5858af39c183cea15cde06aa12b8bea8ddb43'
  is: empty
  says: owner 0xaea5858af39c183cea15cde06aa12b8bea8ddb43 has no code at the block
  for:
  - what
- id: code2
  code: '0xcb1470bd0e7122692d7e605ae986403defb25a2e'
  is: empty
  says: owner 0xcb1470bd0e7122692d7e605ae986403defb25a2e has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: RefuterB12b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SimpleMultiSig (0.168 ETH): 2 of 3 stored owners (the third, never seen signing, counted) sign
    with ECDSA; no caller path, no setter, no ERC-1271. Locks once two owners take real code. Re-rated HIGH to INFORMATIONAL,
    PQ-17. Refuter agreed with no objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the fixed owners lose; anyone (or the executor they sign in) sends execute (SimpleMultiSig.sol:52, executor check :55), so a migrated owner sends it itself and its own wallet vouches for its signature first (recovery :63-64); funds leave by call(gasLimit, ...) to a destination the owners sign (:73), no 2,300-gas stipend."
related: []
---

## What happens

This wallet sends funds only with 2 ECDSA signatures from its 3 owners, all keys with no code today. Owners are fixed. Once 2 owners' accounts take real code, the 0.168194 ETH it holds locks for good.

## Evidence

- [execute](https://etherscan.io/address/0xe5cf25b503ca5cf7779ad7af9f320b1db1354eb2#code) recovers exactly threshold signatures and requires each to be a stored owner; the owners are written only in the constructor.

## Reviewer notes

### Mechanism

execute (lines 53-65) requires sigR.length == threshold, recovers each signature with ecrecover and requires it to be an owner, strictly ascending; msg.sender is not counted. The owner mapping and ownersArr are written only in the constructor; no function changes owners or threshold. At the block threshold is 2 and ownersArr holds 3 owners, all without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 30 addresses run this code.
- Ruled out: an ERC-1271 or approve-by-call path: execute has none, and the caller never counts.
- Ruled out: a function to replace owners: none; the contract has only execute and the payable fallback.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
