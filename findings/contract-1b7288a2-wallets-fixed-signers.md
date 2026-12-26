---
id: contract-1b7288a2-wallets-fixed-signers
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
  address: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  code: bytecode
  code_url: https://etherscan.io/address/0x1b7288a2fd231b35b693d616c3440c5d775bf02a#code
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
action: 'No function replaces the owner: move what it holds out and stop using it before the owner key''s account
  takes real code.'
evidence_level: bytecode
checks:
- id: code
  code: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  is: contract
  bytes: 3078
  says: the address runs the 3,078-byte code read here
  for:
  - notes
- id: sel-used
  selector: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  fn: used(bytes32)
  says: the code keeps a public used-nonce mapping
  for:
  - notes
- id: sel-owner
  selector: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  fn: owner()
  says: the code has owner()
  for:
  - notes
- id: no-1271
  selector: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 entry point
  for:
  - notes
- id: owner-derive
  bytecode: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  has: 600080546002546001805460408051868152602081018083527fa2538e6a0dc944c66603cabd3f5cd3d42a9170bb528ae299f9460e8b43fb7f14905260ff90951690850152606084019290925260808301919091529060a0016020604051602081039080840390855afa
  says: owner() returns ecrecover of a fixed hash with v, r and s from storage slots 0, 1 and 2
  for:
  - evidence-1
  - justification
  - notes
  - what
- id: cmp-fallback
  bytecode: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  has: 6020604051035173ffffffffffffffffffffffffffffffffffffffff16146104e657
  says: the batch path compares the recovered address with owner() and stops the batch on a mismatch
  for:
  - evidence-1
  - what
- id: cmp-withdraw
  bytecode: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  has: 6020604051035173ffffffffffffffffffffffffffffffffffffffff1614610974576040517f5cd5d233
  says: the withdrawal compares the recovered address with owner() and reverts BadSignature on a mismatch
  for:
  - evidence-1
  - what
- id: send-owner
  bytecode: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  has: 60006106af610743565b905060008173ffffffffffffffffffffffffffffffffffffffff164760405160006040518083038185875af1
  says: the withdrawal sends the whole ETH balance (SELFBALANCE) to owner()
  for:
  - action
  - what
  - whose
- id: exec-call
  bytecode: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  has: 6000604051808303816000865af1
  says: each call of a batch is made with value 0 to a target named in the batch
  for:
  - what
- id: sstore-batch
  bytecode: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  has: 600090815260036020526040902080547fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00166001908117909155
  says: the batch path's only storage write marks a nonce used in the mapping at slot 3
  for:
  - action
  - what
- id: sstore-withdraw
  bytecode: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  has: 5b600081815260036020908152604080832080547fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00166001179055
  says: the withdrawal's only storage write marks a nonce used in the mapping at slot 3
  for:
  - action
  - what
- id: owner
  call: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  fn: owner()(address)
  is: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: the owner the stored signature recovers at the block
  for:
  - what
  - whose
- id: owner-code
  code: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: empty
  says: the owner's account has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: 3700
  says: the owner key has sent 3,700 transactions
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  is: 150000000
  says: the contract holds 150,000,000 wei
  for:
  - notes
- id: caller-exec
  bytecode: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  has: 3560601c33811461037357
  says: the batch path compares the caller with an executor address read from the calldata
  for:
  - notes
- id: owner-zero
  call: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  fn: owner()(address)
  override:
    '0x1b7288a2fd231b35b693d616c3440c5d775bf02a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000'
  says: 'hypothetical (slot 0 zeroed, standing in for EIP-8151 with the owner''s account holding real code): owner()
    reads zero'
  for:
  - evidence-2
  - justification
  - what
- id: withdraw-open
  call: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000a11ce0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x1b7288a2fd231b35b693d616c3440c5d775bf02a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: 'same hypothetical: a stranger''s withdrawal with an invalid signature succeeds, paying owner(), the zero
    address'
  for:
  - evidence-2
  - justification
  - what
- id: withdraw-today
  call: '0x1b7288a2fd231b35b693d616c3440c5d775bf02a'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000a11ce0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x5cd5d233'
  says: without the override, the same withdrawal reverts BadSignature today
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1b7288a2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern/impact: the contract does not refuse a migrated owner, it fails open; owner() is itself
    an ecrecover and returns zero once the owner has code, so any invalid signature matches and anyone can run calls
    as the contract or send its balance to address zero; impact is funds-loss, not none; title/action: migrating
    after emptying the contract is not safe either, since it stays open to anyone afterwards; the card should say
    never to migrate the owner key while the contract is in use, or to aband (the card was edited after this answer)'
- who: reader-105, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from PQ-19 to PQ-17 INFORMATIONAL (a key holder''s own migration notice): the owner is fixed
    at deployment by ecrecover over stored data and no function replaces it; every signed function needs the owner''s
    signature. Per the lead''s revised ruling, the card states that if the owner''s account takes real code the
    recovered owner and an invalid signature both read zero, so the signed functions accept anyone (impact funds-loss),
    backed by state-override checks with a control that reverts today; action: move holdings out and stop using
    it first, since no function replaces the owner. Refuter objections (impact and action) resolved by that revision,
    using the refuter''s own override checks; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner fixed by ecrecover over stored data, no setter; override checks show owner() and an invalid signature read zero, so a withdrawal passes; control reverts today"
  claims: "9735d3e6751865982fd3fb7611185fb10e6e95e002b783d57135466a0cd74e4e"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: owner() recovers a fixed digest from a stored signature with all remaining gas, the recovery output is zeroed so an empty answer reads as the zero address, no function rewrites the stored signature, and the override checks show a junk signature passing once owner() reads zero. Under the amended text this is the third-party case AGENTS.md names (a contract that reads an empty answer as its unset owner): the stranger who sends gains, and the owner's code cannot run first in that transaction to vouch."
  claims: "24079e286f81a0e3b3bb099d8736e14ad10983e82a62a2a60b1f9add208c640a"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Junk signature passes once owner() reads zero (owner-zero, withdraw-open vs withdraw-today); send-owner pays only owner(), so only the key holder loses; a stranger sends, so third-party."
  claims: "340fb7f5d20c1645e2c183d53c42fec0e12f44707dd122b146bae14ffad2bab2"
related: []
---

## What happens

It runs batches of calls as itself, and sends its ETH to its owner, on the owner's ECDSA signature. If the owner takes code, the stored signature recovers nothing and cannot vouch in a stranger's transaction, so a junk signature would pass. The ETH is the owner's own.

## Evidence

- [Bytecode](https://etherscan.io/address/0x1b7288a2fd231b35b693d616c3440c5d775bf02a#code) derives the owner by ecrecover from stored values and checks each batch and withdrawal signature against it.
- [Bytecode](https://etherscan.io/address/0x1b7288a2fd231b35b693d616c3440c5d775bf02a#code): once the stored recovery yields nothing, a withdrawal with an invalid signature passes; today it reverts.

## Reviewer notes

### Mechanism

From the runtime bytecode. owner() returns ecrecover of a fixed hash 0xa2538e6a... with v from slot 0 and r, s from slots 1 and 2; the constructor writes these slots and reverts InvalidOwner on a zero owner. At runtime the only two SSTOREs mark a nonce used in the mapping at slot 3, so the owner never changes. The fallback (calldata of 0x75 bytes or more) reads r, s, v, a nonce and an executor, requires caller == executor and an unused nonce, hashes chainid, this address, executor, nonce and the batch under the Ethereum signed-message prefix, recovers and compares with owner(); on a match it marks the nonce and makes each call of the batch with value 0, emitting CallExecuted, else it emits EtherReceived and stops. Selector 0x56c91c6f (r, s, v, nonce, executor) makes the same checks (ExecutorMismatch, NonceUsed, BadSignature) and sends the whole ETH balance to owner(). At the block the owner is 0x3ef438c34ce51a697a24247fe033c4562c94f0fd, an account with no code and 3,700 transactions; the contract holds 150,000,000 wei. Under EIP-8151 an owner with real code makes owner() read zero, which a junk signature also recovers; the vouch would not help, as a stranger's transaction runs no owner code and the stranger would gain. Recoveries get all gas, so 5,900 gas cold would stop nothing. The override checks stand in for this by zeroing slot 0 (v).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path for the owner (the row's signed-shortcut claim): the only two CALLER comparisons in the code (at 0x35f and 0x5be) are with the executor named in the calldata, so every act needs the owner's signature.
- Ruled out: an ERC-1271 path: isValidSignature(bytes32,bytes) is absent, and both STATICCALLs go to the recovery precompile.
- Ruled out: an upgrade or self-destruct: the runtime code has no DELEGATECALL, CALLCODE or SELFDESTRUCT.
- Ruled out: a fixed gas amount: both recoveries forward GAS to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151.
- 2026-12-26: #5535: Part B: the ETH paid out is the owner's own; INFORMATIONAL, funds-loss and unfixed third-party stand.
