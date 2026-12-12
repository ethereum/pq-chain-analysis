---
id: contract-946fbf6f-signed-shortcut-lost
format: 2
title: Safe guard owner's signed approval stops counting once it takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the owner's signed approval is lost; it can still approve by sending the Safe transaction itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x946fbf6f54ab12f4f33f92c9c4411acc56b1ac40'
  code: bytecode
  code_url: https://etherscan.io/address/0x946fbf6f54ab12f4f33f92c9c4411acc56b1ac40#code
  copies: 2
  family: 776540996d54d20f5ad1dfed46e42bfb
  upgradeable: 'no'
  admin: '0x0231c29f2422dc1d1a5eceac4f5cfc8f8a29bb39'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Approve admin changes by sending the Safe transaction from the owner's address, or hand ownership on with
  transferOwnership first.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x946fbf6f54ab12f4f33f92c9c4411acc56b1ac40'
  has: 5f516001600160a01b031684146119d357
  says: the address returned by the recovery (PUSH1 1, GAS, STATICCALL) is compared with a given address, and a
    match ends the loop as approved
  for:
  - evidence-1
  - justification
  - what
- id: owner-slot
  bytecode: '0x946fbf6f54ab12f4f33f92c9c4411acc56b1ac40'
  has: 5f5490929190
  says: the approval helper starts by loading the owner from storage slot 0
  for:
  - evidence-1
  - what
- id: owner
  call: '0x946fbf6f54ab12f4f33f92c9c4411acc56b1ac40'
  fn: owner()(address)
  is: '0x0231c29f2422dc1d1a5eceac4f5cfc8f8a29bb39'
  says: the guard's owner at the block
  for:
  - notes
- id: owner-eoa
  code: '0x0231c29f2422dc1d1a5eceac4f5cfc8f8a29bb39'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
- id: owner-live
  nonce: '0x0231c29f2422dc1d1a5eceac4f5cfc8f8a29bb39'
  min: 2
  says: the owner's account has sent transactions
  for:
  - notes
- id: guard-set
  storage: '0xee22973866cf7c7fbd89096b9f2a0c2265b79b25'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x946fbf6f54ab12f4f33f92c9c4411acc56b1ac40'
  says: the Safe's guard slot holds this address
  for:
  - evidence-2
  - what
- id: owner-exec
  call: '0x946fbf6f54ab12f4f33f92c9c4411acc56b1ac40'
  data: '0x75f0bb52000000000000000000000000ee22973866cf7c7fbd89096b9f2a0c2265b79b250000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e00000000000000000000000000231c29f2422dc1d1a5eceac4f5cfc8f8a29bb3900000000000000000000000000000000000000000000000000000000000000440d582f1300000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xee22973866cf7c7fbd89096b9f2a0c2265b79b25'
  is: 0x
  says: an addOwnerWithThreshold Safe transaction passes the guard with the owner as executor and no signatures
  for:
  - action
  - justification
  - what
- id: taker-exec
  call: '0x946fbf6f54ab12f4f33f92c9c4411acc56b1ac40'
  data: '0x75f0bb52000000000000000000000000ee22973866cf7c7fbd89096b9f2a0c2265b79b250000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000623762e863f417a67b8ae139993093d5ffd5f85700000000000000000000000000000000000000000000000000000000000000440d582f1300000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xee22973866cf7c7fbd89096b9f2a0c2265b79b25'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000024534000000000000000000000000000000000000000000000000000000000000'
  says: the same transaction with the taker as executor and no owner signature is refused with E4 (Error(string)
    "E4")
  for:
  - what
- id: rotate
  call: '0x946fbf6f54ab12f4f33f92c9c4411acc56b1ac40'
  data: '0xf2fde38b0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x0231c29f2422dc1d1a5eceac4f5cfc8f8a29bb39'
  is: 0x
  says: the owner can call transferOwnership to hand the role to another address
  for:
  - action
- id: rotate-only-owner
  call: '0x946fbf6f54ab12f4f33f92c9c4411acc56b1ac40'
  data: '0xf2fde38b0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x623762e863f417a67b8ae139993093d5ffd5f857'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000024532000000000000000000000000000000000000000000000000000000000000'
  says: transferOwnership refuses any caller other than the owner (Error(string) "E2")
  for:
  - action
- id: payout
  tx: '0x99c3ec680942a79730215991283dcef7e1c937d264a8d29d23ed1091416cc37a'
  to: '0xee22973866cf7c7fbd89096b9f2a0c2265b79b25'
  ok: true
  says: the Safe's last transaction before the block, a USDT payout, succeeded through its guard
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-946fbf6f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PQ-17 to PQ-19 INFORMATIONAL candidate on bytecode: Safe guard owner approves admin changes by ECDSA
    signature or by executing directly; direct route simulated; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Safe guard owner's signed approval stops counting once it takes real code: all 11 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card cove"
  claims: "aed97a9d20e4ddbe68b19d7e88202398553bd9326f1ff57c6c7a50c200670fc0"
related: []
---

## What happens

This guard checks every transaction of one Safe; admin changes such as adding an owner need its owner's approval. The owner approves with an ECDSA signature or by sending the transaction itself; if its account takes real code, only the second way works.

## Evidence

- [The guard's code](https://etherscan.io/address/0x946fbf6f54ab12f4f33f92c9c4411acc56b1ac40#code) recovers each signature on the Safe transaction and compares it with the owner it stores.
- [The Safe](https://etherscan.io/address/0xee22973866cf7c7fbd89096b9f2a0c2265b79b25) has this guard set, and its [last payout](https://etherscan.io/tx/0x99c3ec680942a79730215991283dcef7e1c937d264a8d29d23ed1091416cc37a) went through it.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. The Safe (1.4.1) calls checkTransaction (0x75f0bb52). For Safe admin calls (addOwnerWithThreshold, swapOwner and the other selectors the guard lists) it rebuilds the Safe transaction hash with the Safe's nonce() and runs a helper at 0x18c9: it loads the owner (slot 0); it passes when the executor (msgSender) is the owner, or a second stored address (slot 11, zero at the block) when set; otherwise it splits the signatures into 65-byte parts, recovers each with ecrecover (forwarding all gas) and passes when one equals the owner. Failing that, it reverts E4. Simulated at the block: an addOwnerWithThreshold call from the Safe passes with the owner as executor and no signatures, and reverts E4 with the taker as executor. transferOwnership is owner-only (E2) and sets a new owner. State: the guard is set on the Safe, the owner is an EOA (nonce 2), the Safe holds no ETH and no USDT, the guard holds nothing. The signed path is live: no flag or pause stands on it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with real code: the code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a gas amount fixed in the code: the recovery forwards all gas (PUSH1 1, GAS, STATICCALL); the dossier lists no replay.
- Ruled out: money at stake: the Safe holds no ETH and no USDT, and the guard holds nothing, so whose money is not set.
- Ruled out: the old root issue (a stored key to rotate): the owner can still approve by a direct call, so the signed path is a shortcut beside it.

### Questions

- A replay of an admin Safe transaction approved by the owner's signature (not as executor) would confirm, beyond the disassembly, that the recovered address is compared with the stored owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
