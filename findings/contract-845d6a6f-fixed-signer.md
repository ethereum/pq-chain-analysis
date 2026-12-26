---
id: contract-845d6a6f-fixed-signer
format: 2
title: 'Fixed owner key: if it takes code, anyone could pass with a junk signature'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner key takes code; it cannot vouch in a stranger's transaction, so a junk signature
  would pass.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  code: bytecode
  code_url: https://etherscan.io/address/0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
unfixed: third-party
action: Sweep the ETH and stop using this contract before the owner's account takes real code; its key cannot be
  replaced.
evidence_level: bytecode
checks:
- id: sweep-sel
  bytecode: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  has: 6356c91c6f
  says: the dispatcher has selector 0x56c91c6f, the signed sweep
  for:
  - what
- id: sweep-pay
  bytecode: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  has: 60015afa156103e6575f5173ffffffffffffffffffffffffffffffffffffffff80610396610720565b169116036103be575f8080806103aa610720565b47905af1
  says: the sweep recovers with the precompile and all gas, compares the signer with owner() (0x720) and then sends
    the whole balance to owner()
  for:
  - action
  - evidence-1
  - notes
  - what
  - whose
- id: batch-cmp
  bytecode: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  has: 838052039060015afa156103e6575f5173ffffffffffffffffffffffffffffffffffffffff8061089b610720565b169116036108be57
  says: the batch path recovers its signature with all gas and compares the signer with owner() (0x720)
  for:
  - evidence-1
  - what
- id: batch-call
  bytecode: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  has: 3560601c5af1
  says: the batch path calls an address read from the calldata with all gas
  for:
  - what
- id: sstore
  bytecode: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  has: 600160ff19825416179055
  says: the storage write that sets the used flag in the mapping at slot 3
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  fn: owner()(address)
  is: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: owner() returns 0x3ef4…f0fd at the block
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
  - whose
- id: slot0
  storage: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000000000000000001b'
  says: slot 0 holds v = 27 of the stored owner signature
  for:
  - evidence-1
  - what
- id: slot1
  storage: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x4f1b0fc51d06a7e9465be1161365b91e54a63bdec344e00951b1bb4b775439b7'
  says: slot 1 holds r of the stored owner signature
  for:
  - evidence-1
  - what
- id: slot2
  storage: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x39b6f361754d21125ba1e79b7208ba9f33caf42d6575262b324eaba21cf463f9'
  says: slot 2 holds s of the stored owner signature
  for:
  - evidence-1
  - what
- id: owner-zero
  call: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  data: '0x8da5cb5b'
  override:
    '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'when the precompile returns nothing for the stored signature (here v set to 0), owner() is zero: the owner
    is recovered, not stored'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sweep-today
  call: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  from: '0x00000000000000000000000000000000000000aa'
  data: '0x56c91c6f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000aa'
  reverts_with: '0x5cd5d233'
  says: today a sweep with an invalid signature (v = 0) is refused as a bad signature
  for:
  - evidence-2
  - what
- id: sweep-owner
  call: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  from: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000003ef438c34ce51a697a24247fe033c4562c94f0fd'
  reverts_with: '0x5cd5d233'
  says: the owner itself, calling with an invalid signature, is refused too
  for:
  - evidence-2
- id: sweep-open
  call: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  from: '0x00000000000000000000000000000000000000aa'
  data: '0x56c91c6f000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000aa'
  override:
    '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: with owner() read as zero, as when the owner account has real code under EIP-8151, the same invalid-signature
    sweep from any caller succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
- id: no-1271-legacy
  selector: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes)
  for:
  - evidence-1
- id: owner-code
  code: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: 3700
  says: the owner account has sent 3,700 transactions
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  is: '150000000'
  says: the contract holds 150,000,000 wei
  for:
  - notes
- id: caller-bind
  call: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  from: '0x00000000000000000000000000000000000000aa'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000003ef438c34ce51a697a24247fe033c4562c94f0fd'
  reverts_with: '0x3cb9597b'
  says: a sweep naming an address other than the caller is refused with 0x3cb9597b
  for:
  - notes
- id: used-err
  bytecode: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  has: 7f1f6d5aef
  says: the code has the 0x1f6d5aef error raised for a hash already marked used
  for:
  - notes
- id: used-sel
  selector: '0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd'
  fn: used(bytes32)
  says: the code exposes the used(bytes32) mapping
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-845d6a6f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified contract whose owner is recovered from a stored signature and can never be replaced;
    its sweep and batch paths need that owner''s ECDSA signature, no ERC-1271. The issue is fixed-signer, not signed-shortcut-lost.
    INFORMATIONAL PQ-17 candidate; live. Refuter agreed; after verification a notes claim about the batch path was
    narrowed to the checked sweep.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner() recovered from slots 0-2 (owner, owner-zero); runtime's only 2 SSTOREs set slot-3 used flag, no DELEGATECALL; sweep-today refuses, sweep-open passes with owner zero: live"
  claims: "76591439265326dec25a5b30fad6c6d7d688aac3498adbdfda453f8bdbeb7ded"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: owner() recovers a fixed digest from a stored signature with all remaining gas, the recovery output is zeroed so an empty answer reads as the zero address, no function rewrites the stored signature, and the override checks show a junk signature passing once owner() reads zero. Under the amended text this is the third-party case AGENTS.md names (a contract that reads an empty answer as its unset owner): the stranger who sends gains, and the owner's code cannot run first in that transaction to vouch."
  claims: "2de203d4ca3dafe3b054f91dc847c742474fc4a3381af75aff9adb2e502d585e"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner recovered from storage with no ERC-1271 (owner-zero opens it), owner key live with no code; ETH goes only to the owner on its signature, so only the holder loses"
  claims: "e0f0c7f563ceb108b2bfa756055761687b1ffae3402d5dce78a55bd70a8817e1"
related: []
---

## What happens

It sends all its ETH to its owner, or makes listed calls, only on that owner's signature; the key is fixed at deployment. If the owner takes code, the stored signature recovers nothing and cannot vouch in a stranger's transaction, so a junk signature would pass. The ETH is the owner's own.

## Evidence

- [The code](https://etherscan.io/address/0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd#code) is unverified; it recovers its owner from a signature in its storage and compares each signer with it, with no ERC-1271.
- [At the block](https://etherscan.io/address/0x845d6a6f27d34f989c2b31fb8e1a9b2f07459bdd) an invalid signature is refused, even from the owner; with the owner key read as zero, the same call goes through.
- [The owner account](https://etherscan.io/address/0x3ef438c34ce51a697a24247fe033c4562c94f0fd) has no code at the block and has sent 3,700 transactions.

## Reviewer notes

### Mechanism

owner() is not stored: it recovers, with the precompile at 0x01 and all remaining gas, the signer of a constant hash from v, r and s kept in slots 0 to 2, and returns zero when the precompile returns nothing. Selector 0x56c91c6f takes r, s, v, a number and an address that must be the caller (else 0x3cb9597b), hashes them with the chain id and this address, refuses a hash already marked used (0x1f6d5aef), marks it, recovers the signer of its EIP-191 form and requires it to equal owner() (else 0x5cd5d233); it then sends the whole balance to owner() with all gas. Calldata of 0x75 bytes or more that matches no selector is a batch: a 65-byte signature, a 32-byte id and the caller's address, checked the same way against owner(), then calls to the listed targets. The runtime has two storage writes, both the used flag in the mapping at slot 3, so nothing rewrites slots 0 to 2. Under EIP-8151 an owner with real code makes owner() read zero, which a junk signature also recovers; the vouch would not help, as a stranger's transaction runs no owner code and the stranger would gain. Recoveries get all gas, so 5,900 gas cold would stop nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: neither isValidSignature selector is in the runtime code.
- Ruled out: a fixed gas amount: every recovery gets all remaining gas.
- Ruled out: a way to replace the key: the only storage writes set the used flag in slot 3, and the address is not a proxy.
- Ruled out: a direct call that pays out without a signature: the owner's own call with an invalid signature is refused.
- Ruled out: a closed path: with only the key changed, the sweep goes through at the block, so no other guard stops it.

### Questions

- Which tokens does this address hold, and which allowances have accounts granted it? The batch path can move them on the owner's signature, and listing them needs transfer and approval logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151.
- 2026-12-26: #5535: Part B: the ETH paid out is the owner's own; INFORMATIONAL, funds-loss and unfixed third-party stand.
