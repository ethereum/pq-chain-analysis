---
id: contract-0a34b25d-7702-own-key-only
format: 2
title: Keeper account's ETH locks if it takes KeeperDelegate as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a34b25d1c07b2bddc8638f347f637aadfefc1c5'
  code: verified
  code_url: https://etherscan.io/address/0x3ddcc72bdf7cfc7965d2e5aeb023a776ffc3bc8e#code
  copies: 3
  family: '0xa094d5bc6a1e71e494fafc04e9ccb064dadc1bf1a65ffb879d173ae208887873'
value:
  usd: 540
  whose: users
  basis: held
activity:
  txs_90d: 44
impact: funds-locked
action: Keep this account's EIP-7702 delegation, or move it to logic with another key, before it takes real code.
evidence_level: source
checks:
- id: deleg
  code: '0x0a34b25d1c07b2bddc8638f347f637aadfefc1c5'
  is: delegation
  target: '0x3ddcc72bdf7cfc7965d2e5aeb023a776ffc3bc8e'
  says: the account's code is an EIP-7702 delegation to the verified KeeperDelegate logic
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x0a34b25d1c07b2bddc8638f347f637aadfefc1c5'
  is: 1
  says: the account is a key-held EOA (nonce 1)
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0a34b25d1c07b2bddc8638f347f637aadfefc1c5'
  is: '299082412349043114'
  says: the account holds 0.299 ETH
  for:
  - evidence-2
  - what
  - whose
- id: own
  source: '0x3ddcc72bdf7cfc7965d2e5aeb023a776ffc3bc8e'
  file: src/KeeperDelegate.sol
  lines:
  - 60
  - 61
  has: if (_signer != address(this)) revert BadSignature();
  says: a signed batch runs only when ECDSA recovers the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: exec
  source: '0x3ddcc72bdf7cfc7965d2e5aeb023a776ffc3bc8e'
  file: src/KeeperDelegate.sol
  lines:
  - 37
  - 42
  has: ) external nonReentrant {
  says: 'execute has no caller check: anyone may submit a signed batch'
  for:
  - what
- id: exsel
  selector: '0x3ddcc72bdf7cfc7965d2e5aeb023a776ffc3bc8e'
  fn: execute((address,uint256,bytes)[],uint256,uint64,bytes)
  says: the logic exposes the signed execute
  for:
  - evidence-1
- id: no1271
  selector: '0x3ddcc72bdf7cfc7965d2e5aeb023a776ffc3bc8e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 reply
  for:
  - evidence-1
  - what
- id: usetx
  tx: '0xa77d3368f4db43ac633ec754490ea8862518619414ff9779dc6ea1f7fe8902c9'
  to: '0x0a34b25d1c07b2bddc8638f347f637aadfefc1c5'
  ok: true
  says: a relayer ran a signed batch of this account at block 26,419,724
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-0a34b25d, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the header leaves whose empty (''whose funds not established''); set value.whose to operator,
    backed by source checks: KeeperDelegate.sol line 13 ''Shared EIP-7702 delegate for keeper EOAs'' and line 74
    ''values paid from this address''s balance'' (the ETH is the keeper account''s own).; what-3 wording: ''As real
    code this logic could not sign'' is literally off (logic never signs). Say: ''With this logic as real code,
    the account''s own signatures stop counting, and EIP-3607 stops it sending: its ET (the card was edited after
    this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 keeper account on verified KeeperDelegate (4 addresses): signed batches run only if
    the signature recovers to the account itself; no owner, rescue or other exit; if it adopts the logic as real
    code its 0.299 ETH locks. The account''s own balance (users; the refuter''s operator suggestion rested on source
    comments). LOW -> INFORMATIONAL PQ-20, funds-locked. Refuter''s what-3 wording applied by the reader; resubmitted
    ACCEPTED.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 3, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "3541d2a55253247ee7abc221297afc26855514b528c14cef51435a2118fde248"
related: []
---

## What happens

This account runs KeeperDelegate through an EIP-7702 delegation, which keeps working. Anyone may submit its signed batches, but they run only if the signature recovers to the account itself. As real code, its own signatures stop counting and EIP-3607 stops it sending: its ETH locks.

## Evidence

- The [verified logic](https://etherscan.io/address/0x3ddcc72bdf7cfc7965d2e5aeb023a776ffc3bc8e#code) runs a signed batch only when ECDSA recovers the account's own address; it has no ERC-1271 reply.
- The [account](https://etherscan.io/address/0x0a34b25d1c07b2bddc8638f347f637aadfefc1c5) delegates to it, holds 0.299 ETH, and a relayer ran [a signed batch](https://etherscan.io/tx/0xa77d3368f4db43ac633ec754490ea8862518619414ff9779dc6ea1f7fe8902c9) through it.

## Reviewer notes

### Mechanism

0x0a34b25d is an EOA (nonce 1) whose code is the EIP-7702 indicator to 0x3ddcc72bdf7cfc7965d2e5aeb023a776ffc3bc8e (KeeperDelegate, verified, no owner, no upgrade path). execute(Call[],uint256,uint64,bytes) (lines 37-79) is open to any caller: it checks the deadline, builds the EIP-712 digest under a domain bound to address(this), and requires ECDSA.tryRecoverCalldata(digest, signature) == address(this) (lines 60-61); then it spends the nonce and makes the calls from the account's balance. The only other functions are getNonce, the ERC-721/ERC-1155 receiver hooks, supportsInterface, eip712Domain and receive. Under EIP-8151 the recovery keeps returning the account while it holds a delegation; if the account took this logic as real code, the recovery would return nothing, execute would always revert BadSignature, and EIP-3607 would stop the key from sending, so its 0.299 ETH would have no exit.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 accounts delegate to this code.
- Ruled out: an ERC-1271 or stored-key path: the logic has no isValidSignature selector and compares the recovery only with address(this) (line 61); its only storage is the nonce store.
- Ruled out: a direct path: no function moves funds without the signature; today the key also sends ordinary transactions as a delegated EOA, which real code would stop (EIP-3607).
- Ruled out: breaks-by-itself: scan.window shows 43 recoveries in the two weeks before the block, all returning this account; the family replay 0xb4a34353...64ef (another account, 0x2aa22bc3...c6c2) succeeds under EIP-8151 alone (+200 gas, the account is warm as the transaction's target), and the call forwards all but 1/64 of the gas, so no gas amount is fixed for the recovery. The same replay reverts with the logic placed as real code at that account.
- Ruled out: use: 44 transactions called this account in the 90 days to the block; the cited batch 0xa77d...02c9 (block 26,419,724) succeeded from relayer 0x1afc...3644.
- Ruled out: copies: the study counts 4 accounts delegated to this logic; EIP-7702 accounts get no copy rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 4 -> 3, every account on the delegate at block 26,438,999 (#3670).
