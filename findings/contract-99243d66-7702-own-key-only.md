---
id: contract-99243d66-7702-own-key-only
format: 2
title: Batch-executor account loses ERC-1271 signing once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works while delegated; an account that takes this logic as real code can no longer sign by ERC-1271.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99243d667a73e8ebb1c4d967138c5164049be99d'
  code: verified
  code_url: https://etherscan.io/address/0x4986579bcdd269b3f3c51eb0954114b2694afcf4#code
  copies: 591
  family: '0x9b72862477a1c4cf93f6400d4ace95baee7532592e1ab4e4cf95e4a1d219686a'
value:
  usd: 403
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Keep these accounts on their EIP-7702 delegation, or give the logic a post-quantum ERC-1271 key before any
  account moves to real code.
evidence_level: source
checks:
- id: deleg
  code: '0x99243d667a73e8ebb1c4d967138c5164049be99d'
  is: delegation
  target: '0x4986579bcdd269b3f3c51eb0954114b2694afcf4'
  says: the address is an account delegated by EIP-7702 to UDABatchExecutor
  for:
  - action
  - justification
  - what
- id: sig
  source: '0x4986579bcdd269b3f3c51eb0954114b2694afcf4'
  file: src/UDABatchExecutor.sol
  lines:
  - 95
  - 101
  has: signer == address(this)
  says: isValidSignature returns the magic value only when the signature recovers to the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x4986579bcdd269b3f3c51eb0954114b2694afcf4'
  file: src/UDABatchExecutor.sol
  lines:
  - 77
  - 89
  has: return _isAllowlistedExecutor(caller);
  says: execute is authorised by the relayer allowlist alone
  for:
  - evidence-2
  - what
- id: allow
  source: '0x4986579bcdd269b3f3c51eb0954114b2694afcf4'
  file: src/UDABatchExecutor.sol
  lines:
  - 119
  - 121
  has: isExecutor(caller)
  says: the allowlist is the admin contract's isExecutor
  for:
  - evidence-2
- id: execbase
  source: '0x4986579bcdd269b3f3c51eb0954114b2694afcf4'
  file: lib/openzeppelin-contracts/contracts/account/extensions/draft-ERC7821.sol
  lines:
  - 30
  - 33
  has: _erc7821AuthorizedExecutor(msg.sender, mode, executionData)
  says: the base execute checks only the authorised-executor hook and the mode
  for:
  - evidence-2
  - what
- id: admin
  call: '0x99243d667a73e8ebb1c4d967138c5164049be99d'
  fn: ADMIN()(address)
  is: '0x1d28E7f3eAdFa2507B4208BDC60365C03678cA0F'
  says: the account's logic asks this admin contract
  for:
  - evidence-2
- id: relayer
  call: '0x1d28e7f3eadfa2507b4208bdc60365c03678ca0f'
  fn: isExecutor(address)(bool)
  args:
  - '0x5fd865125ff5a97eac2bde6a5dfd6b9496bafb32'
  is: 'true'
  says: the sender of the account's latest traced batch is an allowlisted relayer
  for:
  - evidence-3
  - what
- id: paused
  call: '0x1d28e7f3eadfa2507b4208bdc60365c03678ca0f'
  fn: isPaused()(bool)
  is: 'false'
  says: the admin contract is not paused
  for:
  - what
- id: revoked
  call: '0x1d28e7f3eadfa2507b4208bdc60365c03678ca0f'
  fn: isRevoked(address)(bool)
  args:
  - '0x99243d667a73e8ebb1c4d967138c5164049be99d'
  is: 'false'
  says: this account is not revoked
  for:
  - what
- id: tx
  tx: '0x469665c8633561c03feff50b83c9e6f5bc68b2ee2d93a1deaac30e2d1974c09c'
  to: '0x99243d667a73e8ebb1c4d967138c5164049be99d'
  ok: true
  says: a batch ran on this account
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x99243d667a73e8ebb1c4d967138c5164049be99d'
  is: '223524507797382397'
  says: the account holds about 0.2235 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-99243d66, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An account delegated by EIP-7702 to UDABatchExecutor: its ERC-1271 check accepts only a signature
    that recovers to the account itself, so as real code it can no longer sign (PQ-20), re-rated from the old LOW
    to INFORMATIONAL. Impact liveness, not funds-locked: execute needs no signature, only a relayer the admin allows,
    and those relayers can still move its 0.2235 ETH (a real batch confirms it). The refuter agreed. The dossier
    names no other account on this code in use.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature accepts only signer == address(this) (UDABatchExecutor.sol:95-101); execute is gated by ADMIN isExecutor alone; 7702 delegation and relayer tx sender confirmed on node"
  claims: "c5578fcdf83c1211b5d734968f309e78f3ba4435671cc169065ceadceadf018d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 591, the accounts on the delegate at block 26,590,000, each read on the node and in its list. Judgment unchanged."
  claims: "80c7f55727e5093e8694cc234792498a08fed48d9b3c7f69156ce82b29b4be2d"
related: []
---

## What happens

This account is delegated by EIP-7702 to a batch executor: allowlisted relayers run its batches, and its ERC-1271 check accepts only signatures that recover to the account itself. As real code it can sign nothing; allowlisted relayers can still move what it holds. The delegation keeps working.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x4986579bcdd269b3f3c51eb0954114b2694afcf4#code) accepts a signature only when it recovers to the account's own address.
- [execute](https://etherscan.io/address/0x4986579bcdd269b3f3c51eb0954114b2694afcf4#code) asks for no signature: its caller must be a relayer on the admin contract's allowlist.
- [A recent batch](https://etherscan.io/tx/0x469665c8633561c03feff50b83c9e6f5bc68b2ee2d93a1deaac30e2d1974c09c) on this account, sent by a relayer the admin contract allows.

## Reviewer notes

### Mechanism

The address holds an EIP-7702 delegation to UDABatchExecutor (0x4986...afcf4). isValidSignature (src/UDABatchExecutor.sol, lines 95-101) recovers the hash with OpenZeppelin ECDSA.tryRecover and returns the ERC-1271 magic value only when the recovered address equals address(this). Under EIP-8151 ecrecover returns nothing for an account with real code, so an account that took this logic as real code answers every signature as invalid; as a delegation it still recovers. execute (lines 62-74, base ERC7821 lines 30-33) is authorised by _erc7821AuthorizedExecutor (lines 77-89), which asks the immutable ADMIN (0x1d28...cA0F) isExecutor(caller) (lines 119-121) and checks isPaused and isRevoked(address(this)) (lines 113-117); no signature is involved, so relayers keep moving the account's assets either way. At the block the admin is not paused and this account is not revoked; the relayer of the account's latest traced batch is allowlisted.

### Checks

- Header facts: this address alone, at block 26,438,999; 591 accounts delegate to this code at block 26,590,000.
- Ruled out: funds-locked: execute needs no signature, only an allowlisted relayer (lines 77-89, 119-121), so an account with real code is not locked by this logic; impact is liveness (its ERC-1271 signatures).
- Ruled out: a second signed path or an ERC-1271 call to another signer: the only recovery is in isValidSignature, compared with address(this) (line 97).
- Ruled out: unused implementation: this address is a user account with its own delegation, holding about 0.2235 ETH and called seven times in the 90 days to the block.
- Ruled out: breaks with nobody migrating: tryRecover forwards all gas to the precompile, the scanner found no constant gas, and the family has no replays.
- Ruled out: paused or revoked: the admin contract is not paused and this account is not revoked at the block.
- Ruled out: copies: 572 other addresses delegate to the same code (the study's family); each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 573 -> 591, every account on the delegate at block 26,590,000 (#3670).
