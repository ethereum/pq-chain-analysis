---
id: contract-0cc45d55-7702-own-key-only
format: 2
title: Account's own-key withdrawal logic stops if the account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the holder moves this account to real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0cc45d5520ff41bfca3d4596518c33ebb6876c7e'
  code: decompiled
  code_url: code/0x71ac5f23d3c95afe4f1241265376e2f0f6a19455977060a6e159535a5e03b8ed.sol
  copies: 9
  family: '0x9f05b530b338eed4a34483a9a2224423de98c5fd693ed041c04baca8733641ed'
value:
  usd: 5
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-locked
action: Keep the EIP-7702 delegation, or move funds and pending withdrawals out, before giving this account real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x0cc45d5520ff41bfca3d4596518c33ebb6876c7e'
  is: delegation
  target: '0xcc779f8541197d47a116eacb4f1143ab7c97fdad'
  says: the account is an EIP-7702 delegated account running the code at 0xcc779f85
  for:
  - justification
  - what
  - whose
- id: ecrecover
  bytecode: '0xcc779f8541197d47a116eacb4f1143ab7c97fdad'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) by STATICCALL with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: sig-self
  bytecode: '0xcc779f8541197d47a116eacb4f1143ab7c97fdad'
  has: '306102526102178888888861028956'
  says: the signed entry point compares the recovered signer with ADDRESS, the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-self-2
  bytecode: '0xcc779f8541197d47a116eacb4f1143ab7c97fdad'
  has: 5b6001600160a01b031614610278576040516282b42960e81b
  says: a recovered signer other than the account reverts with Unauthorized
  for:
  - evidence-1
- id: self-call
  bytecode: '0xcc779f8541197d47a116eacb4f1143ab7c97fdad'
  has: 33301461041e57
  says: the unsigned entry point requires the caller to be the account itself
  for:
  - action
  - evidence-1
  - what
- id: outbox
  bytecode: '0xcc779f8541197d47a116eacb4f1143ab7c97fdad'
  has: 73d4b80c3d7240325d18e645b49e6535a3bf95cc586308635a95
  says: the action calls executeTransaction on the fixed outbox 0xd4b80c3d
  for:
  - what
- id: recipient
  bytecode: '0xcc779f8541197d47a116eacb4f1143ab7c97fdad'
  has: 730f2be857bb10a152d54a0568394e960cc333c02890
  says: the withdrawn amount is sent to the fixed address 0x0f2be857
  for:
  - what
- id: recipient-call
  call: '0x0cc45d5520ff41bfca3d4596518c33ebb6876c7e'
  data: '0x0d9019e1'
  is: '0x0000000000000000000000000f2be857bb10a152d54a0568394e960cc333c028'
  says: the account reports 0x0f2be857 as its fixed recipient
  for:
  - what
- id: tx
  tx: '0x35af054e162770332e6a49117871ed108d0c864947c5ac0465077ba10f874586'
  to: '0x0cc45d5520ff41bfca3d4596518c33ebb6876c7e'
  ok: true
  says: a signed call to the account succeeded at block 26,080,798
  for:
  - evidence-2
- id: nonce-used
  storage: '0x0cc45d5520ff41bfca3d4596518c33ebb6876c7e'
  slot: '0x700aa069e3fd172e0a0d9177041dd544a5bc90331b80259fd0a981bf29bbda46'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the account''s execution nonce is 1: one signed withdrawal ran'
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0cc45d55, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-20: an EIP-7702 account whose withdrawal logic accepts only its own signature
    or its own call. Author and refuter agree; verify_card accepted.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show the signed entry compares the ecrecover result with ADDRESS and the other entry needs CALLER == ADDRESS; delegation, fixed outbox and recipient, nonce 1 and the tx hold"
  claims: "337d1ae98d5f3de844bc957becf7f48f0e3cd19443324ca83c7eb3865326b2ae"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The delegate code requires the recovered signer to be the account itself, or the caller to be the account. All 10 checks re-ran ok on the node at block 26,438,999."
  claims: "2e64c6a08a255a31d5748dd1b6c5800430f4cf00e682622e4ef23ec4cd489f8b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 9, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "2121bb5fe7ebef176b12b5e5e5a038ee5b1d1c062a61589a1a522930a629ea57"
related: []
---

## What happens

This account delegates to code that takes ETH out of a bridge outbox and sends it to one fixed address. It acts only on the account's own signature or a call from the account itself. If the account takes this logic as real code, its signatures stop counting; the delegation keeps working.

## Evidence

- The [delegate code](https://etherscan.io/address/0xcc779f8541197d47a116eacb4f1143ab7c97fdad#code) requires the recovered signer to be the account itself, or the caller to be the account.
- [This transaction](https://etherscan.io/tx/0x35af054e162770332e6a49117871ed108d0c864947c5ac0465077ba10f874586) ran the signed withdrawal through the account's delegation.

## Reviewer notes

### Mechanism

The account (EIP-7702 delegation to 0xcc779f85) runs unverified code with two entry points to one action. 0x5f124ba4 checks an optional relayer (must be msg.sender when set), a deadline and a stored execution nonce, builds an EIP-712 hash, recovers it with the ecrecover precompile (STATICCALL to 0x01 with all gas) and requires the result to equal ADDRESS (bytes at 0x208 and 0x252). 0x936e058e requires CALLER == ADDRESS (0x400). Both run 0x454: chain id 1, a nonzero amount, a reentrancy flag, a call to the fixed outbox 0xd4b80c3d with executeTransaction (0x08635a95), a balance check, then a CALL sending the amount to the fixed recipient 0x0f2be857. The stored nonce is 1 at the block: one signed execution happened.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 accounts delegate to this code.
- Ruled out: an ERC-1271 or stored-key path: the only checks are recovered == ADDRESS and CALLER == ADDRESS; no other key is read from storage.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile passes GAS, so nothing breaks under EIP-8151 with nobody migrating; the family lists no replays.
- Ruled out: a fault usable today: the recipient is a constant and the action needs the account's signature or its own call.
- Ruled out: the other 9 addresses running this code: each is its own account with its own state and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 10 -> 9, every account on the delegate at block 26,438,999 (#3670).
