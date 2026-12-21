---
id: contract-a5ba9d68-rotate-signer-before-migrating
format: 2
title: Multisig owners must replace their keys before two move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if owners move to real code; until then two owners can sign a call that replaces the
  owners.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  code: decompiled
  code_url: code/0x07b3f53972c8db2350f1f20fa04161765e6ece5e15dcfb59241516130f98132c.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Before an owner moves to real code, have two owners sign an execute to the wallet itself calling setOwners
  to drop or replace that key.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  has: 6080604052600436106100595760003560e01c806342cde4e81461009b578063a0ab9653146100c2578063aa5df9e21461031f578063affe39c114610365578063affed0e0146103ca578063f3182e85146103df57610096565b
  says: the dispatcher lists six functions, including execute (0xa0ab9653) and setOwners (0xf3182e85)
  for:
  - what
- id: thr
  call: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  fn: threshold()(uint256)
  is: 2
  says: two owner signatures are needed
  for:
  - action
  - justification
  - what
- id: thrc
  bytecode: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  has: 600154875110156104f2
  says: fewer signatures than the threshold (slot 1) revert
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  has: 6020604051602081039080840390855afa15801561
  says: each signature is recovered by the precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: isown
  bytecode: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  has: 6001600160a01b03811660009081526002602052604090205460ff16
  says: each recovered address must be flagged in the owner mapping (slot 2)
  for:
  - evidence-1
  - justification
  - what
- id: selfonly
  bytecode: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  has: 5b333014610a5d576040805162461bcd
  says: setOwners requires the caller to be the wallet itself
  for:
  - action
  - justification
  - what
- id: setown
  bytecode: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  has: 826001819055507fdb6013df
  says: setOwners writes a new threshold (slot 1) and emits OwnersSet
  for:
  - action
  - justification
  - what
- id: o0
  call: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  fn: ownersArr(uint256)(address)
  args:
  - 0
  is: '0x175dcb0001bdc23d0da15dcbb6baf79da650d563'
  says: owner 1
  for:
  - action
  - justification
  - what
- id: o1
  call: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  fn: ownersArr(uint256)(address)
  args:
  - 1
  is: '0x3486ba63e1de3628ffa38b3497d55655de57195f'
  says: owner 2
  for:
  - action
  - justification
  - what
- id: o2
  call: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  fn: ownersArr(uint256)(address)
  args:
  - 2
  is: '0x8431d31b37f812819fc6e07e6ac9b88f6b45ac52'
  says: owner 3
  for:
  - action
  - justification
  - what
- id: olen
  storage: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the owner array holds three owners
  for:
  - action
  - justification
  - what
- id: f0
  storage: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  slot: '0xa4a3a3e55adf8c8dacbe7cc98308d8384726bcdfdc8125446fef6e6d1333c0b8'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 1 is flagged as an owner
  for:
  - action
  - justification
  - what
- id: f1
  storage: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  slot: '0x50b0b541cd7c92cd18ada03c83a690aa5adcb9e21038ad9a58ec37b85eac4891'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 2 is flagged as an owner
  for:
  - action
  - justification
  - what
- id: f2
  storage: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  slot: '0xfdf5599400163ea1647f39787456e32bc9e1d451562179309f1f3af2c57c906b'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 3 is flagged as an owner
  for:
  - action
  - justification
  - what
- id: c0
  code: '0x175dcb0001bdc23d0da15dcbb6baf79da650d563'
  is: empty
  says: owner 1 has no code
  for:
  - action
  - justification
- id: c1
  code: '0x3486ba63e1de3628ffa38b3497d55655de57195f'
  is: empty
  says: owner 2 has no code
  for:
  - action
  - justification
- id: c2
  code: '0x8431d31b37f812819fc6e07e6ac9b88f6b45ac52'
  is: empty
  says: owner 3 has no code
  for:
  - action
  - justification
- id: n1
  nonce: '0x3486ba63e1de3628ffa38b3497d55655de57195f'
  is: 77
  says: owner 2 has sent 77 transactions
  for:
  - notes
- id: nonce
  call: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  fn: nonce()(uint256)
  is: 74
  says: the wallet has executed 74 signed calls
  for:
  - notes
- id: no1271a
  bytecode: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no1271b
  bytecode: '0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a5ba9d68, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified 2-of-3 wallet (ECDSA only): two owners can replace the owner set through a signed call
    from the wallet to its own setOwners, so owners rotate before migrating (the old removal was wrong). Moved to
    rotate-signer-before-migrating, PQ-17, INFORMATIONAL; the third owner, never seen signing, counted. Refuter
    agreed with no objection (second refuter after a refused session).'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: whoever holds the owners'' signatures submits the spend after calling each signing owner''s wallet first in the same transaction, whose code vouches for that signature; the payout is a general call with no fixed gas, so nothing else locks'
related: []
---

## What happens

This wallet executes calls on ECDSA signatures from two of its three owners; such a signed call to the wallet's own setOwners replaces the owners. An owner whose account takes real code can no longer sign; a delegation still works. Once two owners take real code unreplaced, its holdings are locked.

## Evidence

- [The wallet's code](https://etherscan.io/address/0xa5ba9d68890d0ba1c7d5c6d1ae9b2836a5c4f4f1#code) recovers each signature with ecrecover and requires each to be a flagged owner.

## Reviewer notes

### Mechanism

Unverified SimpleMultiSig-style code (revert strings 'Signature threshold is not met', 'Executor must be Zero address or message sender', 'Sender must be this contract'), read from the disassembly and decompiler. execute (0xa0ab9653) requires at least threshold (slot 1, value 2) signatures, recovers each with the precompile (STATICCALL, all remaining gas) and requires each recovered address to be flagged in the owner mapping (slot 2) and not repeated, increments the nonce (slot 0, 74 at the block) and makes the call. setOwners (0xf3182e85) requires msg.sender to be the wallet itself, then rewrites the owner array (slot 3), the owner flags and the threshold and emits OwnersSet. The array holds three owners, all flagged, all empty accounts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: neither ERC-1271 selector is in the code.
- Ruled out: the earlier removal as not affected: a settable owner set makes this a rotate-before-migrating notice, not a disproof; the recovery still decides every call.
- Ruled out: owners already with code: all three owners are empty accounts at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
