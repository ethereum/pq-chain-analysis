---
id: simplemultisig-288f0a16-wallets-fixed-signers
format: 2
title: SimpleMultiSig 3-of-4 wallet locks if 2 owners move their accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if owners move their own accounts to real code; the owners are fixed, so funds lock once
  2 of 4 do.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa'
  name: SimpleMultiSig
  code: verified
  code_url: https://etherscan.io/address/0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa#code
  copies: 32
  family: defc300f3f461b49d98326ae22b7aa70
  upgradeable: 'no'
value:
  usd: 180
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
  source: '0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa'
  file: SimpleMultiSig.sol
  line: 72
  has: address recovered = ecrecover(totalHash, sigV[i], sigR[i], sigS[i]);
  says: execute recovers each signature with ECDSA and requires an owner, in ascending order
  for:
  - evidence-1
  - justification
  - what
- id: thr
  source: '0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa'
  file: SimpleMultiSig.sol
  line: 59
  has: require(sigR.length == threshold
  says: execute needs exactly threshold signatures; the caller does not count
  for:
  - evidence-1
  - what
- id: fixed
  source: '0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa'
  file: SimpleMultiSig.sol
  lines:
  - 35
  - 45
  has: ownersArr = owners_;
  says: owners are set only in the constructor; no function changes them
  for:
  - action
  - evidence-1
  - justification
  - what
- id: thrv
  call: '0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa'
  fn: threshold()(uint256)
  is: '3'
  says: threshold is 3
  for:
  - justification
  - what
- id: len
  call: '0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa'
  fn: getOwersLength()(int8)
  is: '4'
  says: ownersArr holds 4 owners
  for:
  - justification
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa'
  is: '100000000000000000'
  says: the wallet holds this ETH at the block
  for:
  - action
  - what
  - whose
- id: own0
  call: '0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa'
  fn: ownersArr(uint256)(address)
  args:
  - '0'
  is: '0x040976dfb070086fcd1140696768207fc6c0716b'
  says: owner 0 is 0x040976dfb070086fcd1140696768207fc6c0716b
  for:
  - justification
  - what
  - whose
- id: own1
  call: '0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa'
  fn: ownersArr(uint256)(address)
  args:
  - '1'
  is: '0x2d093a9df3613518cd9a17fa0028c5f63e12b40e'
  says: owner 1 is 0x2d093a9df3613518cd9a17fa0028c5f63e12b40e
  for:
  - justification
  - what
  - whose
- id: own2
  call: '0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa'
  fn: ownersArr(uint256)(address)
  args:
  - '2'
  is: '0x69148ba058e51106de9a3758493c47302674e8b0'
  says: owner 2 is 0x69148ba058e51106de9a3758493c47302674e8b0
  for:
  - justification
  - what
  - whose
- id: own3
  call: '0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa'
  fn: ownersArr(uint256)(address)
  args:
  - '3'
  is: '0xfc658fb33c4bb257b82e222cda96c2ef39c1f927'
  says: owner 3 is 0xfc658fb33c4bb257b82e222cda96c2ef39c1f927
  for:
  - justification
  - what
  - whose
- id: code0
  code: '0x040976dfb070086fcd1140696768207fc6c0716b'
  is: empty
  says: owner 0x040976dfb070086fcd1140696768207fc6c0716b has no code at the block
  for:
  - what
- id: code1
  code: '0x2d093a9df3613518cd9a17fa0028c5f63e12b40e'
  is: empty
  says: owner 0x2d093a9df3613518cd9a17fa0028c5f63e12b40e has no code at the block
  for:
  - what
- id: code2
  code: '0x69148ba058e51106de9a3758493c47302674e8b0'
  is: empty
  says: owner 0x69148ba058e51106de9a3758493c47302674e8b0 has no code at the block
  for:
  - what
- id: code3
  code: '0xfc658fb33c4bb257b82e222cda96c2ef39c1f927'
  is: empty
  says: owner 0xfc658fb33c4bb257b82e222cda96c2ef39c1f927 has no code at the block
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
  note: 're-rated: SimpleMultiSig (0.1 ETH, never used): 3 of 4 fixed owners must sign; locks once two owners take
    real code (two left are below the threshold). Re-rated HIGH to INFORMATIONAL, PQ-17. Refuter agreed with no
    objection.'
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the fixed owners lose; anyone (or the executor they sign in) sends execute (SimpleMultiSig.sol:56, executor check :61), so a migrated owner sends it itself and its own wallet vouches for its signature first (recovery :72-73); funds leave by call(gasLimit, ...) to a destination the owners sign (:84), no 2,300-gas stipend."
related: []
---

## What happens

This wallet sends funds only with 3 ECDSA signatures from its 4 owners, all keys with no code today. Owners are fixed. Once 2 owners' accounts take real code, the 0.1 ETH it holds locks for good.

## Evidence

- [execute](https://etherscan.io/address/0x288f0a16b4c85f790ce8ca595ba1922f94b7c9fa#code) recovers exactly threshold signatures and requires each to be a stored owner; the owners are written only in the constructor.

## Reviewer notes

### Mechanism

execute (lines 59-74) requires sigR.length == threshold, recovers each signature with ecrecover and requires it to be an owner, strictly ascending; msg.sender is not counted. The owner mapping and ownersArr are written only in the constructor; no function changes owners or threshold. At the block threshold is 3 and ownersArr holds 4 owners, all without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 32 addresses run this code.
- Ruled out: an ERC-1271 or approve-by-call path: execute has none, and the caller never counts.
- Ruled out: a function to replace owners: none; the contract has only execute and the payable fallback.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
