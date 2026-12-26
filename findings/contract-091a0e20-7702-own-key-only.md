---
id: contract-091a0e20-7702-own-key-only
format: 2
title: Account's funds lock if it takes its batch-execution logic as real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x091a0e205fb99a789e899b2cc67b05cb42e8477e'
  code: bytecode
  code_url: https://etherscan.io/address/0x091a0e205fb99a789e899b2cc67b05cb42e8477e#code
  copies: 7
  family: '0x1757e1c19c275ebf051cc63905eb9212d75310d3fab2b9ca72214a6fa0221ce4'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep this account's EIP-7702 delegation, or move it to logic with another key, before giving it real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x091a0e205fb99a789e899b2cc67b05cb42e8477e'
  is: delegation
  target: '0x4d1b454258c2871935f34cbfc3612894ac21a47d'
  says: the account's code is an EIP-7702 delegation to logic 0x4d1b...a47d
  for:
  - justification
  - what
  - whose
- id: nonce
  nonce: '0x091a0e205fb99a789e899b2cc67b05cb42e8477e'
  is: 88
  says: 'the account nonce is 88 (transactions and processed EIP-7702 authorizations): an EOA in use'
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x091a0e205fb99a789e899b2cc67b05cb42e8477e'
  is: '75984421309925'
  says: the account holds 0.000076 ETH
  for:
  - evidence-3
- id: ownbc
  bytecode: '0x4d1b454258c2871935f34cbfc3612894ac21a47d'
  has: 3073ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610358
  says: the signed batch compares the recovered address with the account's own address (ADDRESS) and reverts otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selfbc
  bytecode: '0x4d1b454258c2871935f34cbfc3612894ac21a47d'
  has: 3073ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146100db
  says: the unsigned batch requires the caller to be the account itself
  for:
  - action
  - evidence-2
  - what
- id: badsig
  call: '0x091a0e205fb99a789e899b2cc67b05cb42e8477e'
  data: '0xe2ca88660000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000016345785d89ffff000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041cfd18ee918d6729134adbc61212142cf71fcf186dfc3123cfca8f7062e0fad5a703cc467d9857349ddb6e148bd1663f5050f3f6b9d788d64349c357f14eb4a5f1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: Invalid signature
  says: a signed batch whose signature recovers another address reverts, whoever submits it
  for:
  - evidence-1
  - what
- id: selfno
  call: '0x091a0e205fb99a789e899b2cc67b05cb42e8477e'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: Invalid authority
  says: the unsigned batch reverts for any caller but the account
  for:
  - evidence-2
  - what
- id: selfok
  call: '0x091a0e205fb99a789e899b2cc67b05cb42e8477e'
  data: '0x3f707e6b00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x091a0e205fb99a789e899b2cc67b05cb42e8477e'
  is: 0x
  says: the unsigned batch succeeds when the account calls itself
  for:
  - evidence-2
  - what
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
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-091a0e20, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: nonce 88 includes at least one EIP-7702 authorization (the delegation in place),
    so the account has sent at most 87 transactions; the card should say its nonce is 88 (or that it has used its
    key), not that it sent 88 transactions (the card was edited after this answer)'
- who: reader-39, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EOA delegated (EIP-7702) to unverified logic 0x4d1b454258: the signed batch runs only when the signature
    recovers the account itself, the unsigned batch only on a self-call; guards (used orderId, caller deadline)
    have no setter, so the path is open. Holds 0.000076 ETH. Refuter objected that nonce 88 includes the processed
    delegation authorization, so ''sent 88 transactions'' overstates: corrected by the reader to give the nonce.
    Candidate (bytecode). PQ-20, INFORMATIONAL.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EOA delegated (EIP-7702) to unverified logic 0x4d1b454258: the signed batch runs only when the signature recovers the account itself, the unsigned batch only on a self-call; guards (used orderId, c..."
  claims: "cb8852a7adf19b3a304b6f9395a16ce287f230ea1c682f8a449c9076ab127b6a"
- who: "skylenet:T-01a260d3-9ae5-755b-8608-cd8613e294f0, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EOA delegated to 0x4d1b4542: the signed batch needs the account's own key and the unsigned batch a self-call; as real code it can neither sign nor send, so its 0.000076 ETH locks."
  claims: "cb8852a7adf19b3a304b6f9395a16ce287f230ea1c682f8a449c9076ab127b6a"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (8 ok, 2 written records); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness."
  claims: "5f4f377941bf3209a81587dda8c8bd83227aa3831f77d25b6fd6d8feeb56ab0d"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 7, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "686239ec0a08c96a6abc572a5f74e8c9fc405879a4b525049d4c2c43b61389fc"
related: []
---

## What happens

This account runs batch-execution logic through an EIP-7702 delegation, which keeps working. A batch runs when its signature recovers to the account itself, or when the account calls itself. As real code it could neither sign nor send: its funds lock.

## Evidence

- The [delegated logic](https://etherscan.io/address/0x4d1b454258c2871935f34cbfc3612894ac21a47d#code) runs a signed batch only when the signature recovers the account's own address.
- Its [unsigned batch](https://etherscan.io/address/0x4d1b454258c2871935f34cbfc3612894ac21a47d#code) runs only when the caller is the account itself.
- The [account](https://etherscan.io/address/0x091a0e205fb99a789e899b2cc67b05cb42e8477e) is in use (nonce 88) and holds 0.000076 ETH.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 88) whose code is the EIP-7702 indicator to unverified logic 0x4d1b...a47d (5,340 bytes, no proxy, no storage key, no owner). The logic has two selectors. execute((address,uint256,bytes)[]) (0x3f707e6b) requires CALLER == ADDRESS (offset 0x6d, revert 'Invalid authority') and runs the calls. execute(uint256 orderId, uint256 deadline, (address,uint256,bytes)[] calls, bytes signature) (0xe2ca8866) takes any caller; it rejects a used orderId ('Invalid orderId', a storage mapping), a deadline below block.timestamp * 1000 ('InvalidSIGTimestamp'), hashes orderId, deadline and the packed calls, wraps the hash as an Ethereum signed message, recovers it with the ecrecover precompile through a STATICCALL that forwards all gas (offset 0x89c), and requires the recovered address to equal ADDRESS (offset 0x2eb, revert 'Invalid signature'); it then runs the calls, marks the orderId used and emits an event. Unknown selectors and plain transfers stop without reverting. There is no ERC-1271 path and no stored key beside the account's own key. As a delegation the account keeps signing under EIP-8151. As real code, ecrecover returns nothing for it, so signed batches fail, and EIP-3607 stops it from sending, so the unsigned batch cannot be reached: what it holds locks.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 accounts delegate to this code.
- Ruled out: erc1271 or stored key: the logic has only the two execute selectors; the signed path compares the recovered address with ADDRESS only (offset 0x2eb).
- Ruled out: direct path for another party: execute(calls) reverts 'Invalid authority' for any caller but the account; a signed batch with a signature that does not recover the account reverts 'Invalid signature'.
- Ruled out: breaks-by-itself: the recovery is a STATICCALL to the precompile with all remaining gas (GAS before STATICCALL), so no fixed gas amount; the dossier lists no replays for this code.
- Ruled out: path-closed / reopened: the signed path's guards are a per-orderId used flag, a caller-supplied deadline and the signature; none has a setter or an owner, so the path is open at the block.
- Ruled out: unused-implementation: this address is a live EOA (nonce 88) with its own delegation, not the logic; the dossier counts 8 addresses with this code (richest 0x3971d24efbe79a055e78f8dccc35e47852d6e0bb, about 72 USD in the study's data, not read here); EIP-7702 accounts get no per-copy rows.
- Ruled out: old card: filed LOW with liveness; an own-key notice is INFORMATIONAL, and with no exit but the own key it is funds-locked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 8 -> 7, every account on the delegate at block 26,438,999 (#3670).
