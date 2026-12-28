---
id: contract-98149f97-fixed-signer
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
  address: '0x98149f976e90aa35013844d985eb24d462ebb947'
  code: bytecode
  code_url: https://etherscan.io/address/0x98149f976e90aa35013844d985eb24d462ebb947#code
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
action: Withdraw what it holds and retire it before the owner's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: dispatcher
  bytecode: '0x98149f976e90aa35013844d985eb24d462ebb947'
  has: 60003560e01c806356c91c6f1161004e57806356c91c6f146102925780638da5cb5b146102b257806395d89b41146102ec578063b07c411f14610301576100be565b806306fdde031461020857806318160ddd14610233578063313ce5671461025657806354fd4d501461027d576100be56
  says: 'the dispatcher has eight selectors: the signed withdrawal 0x56c91c6f and views; others go to the fallback'
  for:
  - what
- id: owner-slots
  bytecode: '0x98149f976e90aa35013844d985eb24d462ebb947'
  has: 5b6000805460025460018054
  says: owner() reads storage slots 0, 2 and 1 as the v, s and r it passes to the recovery
  for:
  - evidence-1
  - justification
  - what
- id: owner-hash
  bytecode: '0x98149f976e90aa35013844d985eb24d462ebb947'
  has: 7fa2538e6a0dc944c66603cabd3f5cd3d42a9170bb528ae299f9460e8b43fb7f14
  says: owner() recovers the signer of this constant hash
  for:
  - evidence-1
  - justification
  - what
- id: slot0
  storage: '0x98149f976e90aa35013844d985eb24d462ebb947'
  slot: '0x0'
  is: '0x1b'
  says: the stored v is 27
  for:
  - what
- id: slot1
  storage: '0x98149f976e90aa35013844d985eb24d462ebb947'
  slot: '0x1'
  is: '0x4f1b0fc51d06a7e9465be1161365b91e54a63bdec344e00951b1bb4b775439b7'
  says: the stored r
  for:
  - what
- id: slot2
  storage: '0x98149f976e90aa35013844d985eb24d462ebb947'
  slot: '0x2'
  is: '0x39b6f361754d21125ba1e79b7208ba9f33caf42d6575262b324eaba21cf463f9'
  says: the stored s
  for:
  - what
- id: owner-now
  call: '0x98149f976e90aa35013844d985eb24d462ebb947'
  fn: owner()(address)
  is: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: the recovered owner at the block is 0x3ef4...f0fd
  for:
  - what
  - whose
- id: owner-eoa
  code: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: 3700
  says: the owner's account has sent 3,700 transactions
  for:
  - notes
- id: no-transfer-owner
  selector: '0x98149f976e90aa35013844d985eb24d462ebb947'
  fn: transferOwnership(address)
  absent: true
  says: no transferOwnership function
  for:
  - justification
  - what
- id: no-set-owner
  selector: '0x98149f976e90aa35013844d985eb24d462ebb947'
  fn: setOwner(address)
  absent: true
  says: no setOwner function
  for:
  - justification
  - what
- id: no-1271
  selector: '0x98149f976e90aa35013844d985eb24d462ebb947'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: batch-compare
  bytecode: '0x98149f976e90aa35013844d985eb24d462ebb947'
  has: 73ffffffffffffffffffffffffffffffffffffffff16146104e657
  says: the fallback's batch check compares the recovered signer with owner() and nothing else
  for:
  - evidence-1
  - what
- id: batch-call
  bytecode: '0x98149f976e90aa35013844d985eb24d462ebb947'
  has: 6000604051808303816000865af1
  says: the fallback then makes each listed call with zero value and all remaining gas
  for:
  - what
- id: withdraw-caller
  bytecode: '0x98149f976e90aa35013844d985eb24d462ebb947'
  has: 3373ffffffffffffffffffffffffffffffffffffffff8216146105ee576040517f3cb9597b
  says: 0x56c91c6f requires the caller to be the address named in the call
  for:
  - notes
- id: withdraw-sig
  bytecode: '0x98149f976e90aa35013844d985eb24d462ebb947'
  has: 73ffffffffffffffffffffffffffffffffffffffff1614610925576040517f5cd5d2
  says: 0x56c91c6f reverts with BadSignature unless the recovered signer equals owner()
  for:
  - evidence-1
  - what
- id: withdraw-send
  bytecode: '0x98149f976e90aa35013844d985eb24d462ebb947'
  has: 73ffffffffffffffffffffffffffffffffffffffff164760405160006040518083038185875af1
  says: 0x56c91c6f then sends the contract's whole ETH balance to owner()
  for:
  - action
  - what
  - whose
- id: all-gas
  bytecode: '0x98149f976e90aa35013844d985eb24d462ebb947'
  has: 855afa15
  says: the recoveries are static calls given all remaining gas, not a fixed amount
  for:
  - notes
- id: today-revert
  call: '0x98149f976e90aa35013844d985eb24d462ebb947'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x5cd5d233'
  says: today a withdrawal with an invalid signature reverts with BadSignature
  for:
  - evidence-2
  - what
- id: zero-owner
  call: '0x98149f976e90aa35013844d985eb24d462ebb947'
  data: '0x8da5cb5b'
  override:
    '0x98149f976e90aa35013844d985eb24d462ebb947':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: when the owner's recovery returns nothing (as EIP-8151 does for an owner with real code), owner() reads
    as the zero address
  for:
  - evidence-2
  - what
- id: zero-pass
  call: '0x98149f976e90aa35013844d985eb24d462ebb947'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x98149f976e90aa35013844d985eb24d462ebb947':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: in that state the same withdrawal with an invalid signature succeeds, from any caller naming itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x98149f976e90aa35013844d985eb24d462ebb947'
  is: 150000000
  says: the contract holds 150,000,000 wei of ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-98149f97, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer: the owner is recovered from a signature stored at deployment and nothing
    replaces it; refuter agrees, PQ-17 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixed owner from stored v,r,s (owner-slots, owner-hash; only SSTOREs hit nonce map slot 3), live EOA owner, no setter or pause; zero-owner and zero-pass show invalid signatures pass"
  claims: "9cd2d0d12b27275880cf5d54658ab81b871f0486b2a537a3d16e99acae983d5c"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: owner() recovers a fixed digest from a stored signature with all remaining gas, the recovery output is zeroed so an empty answer reads as the zero address, no function rewrites the stored signature, and the override checks show a junk signature passing once owner() reads zero. Under the amended text this is the third-party case AGENTS.md names (a contract that reads an empty answer as its unset owner): the stranger who sends gains, and the owner's code cannot run first in that transaction to vouch."
  claims: "9714553e2692a65327fed0c3f9ba7ec24683501857e566024ae0b5eb86599505"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner recovered from stored v,r,s, no setter or ERC-1271; today-revert BadSignature, zero-pass succeeds from a third party; owner key has no code and is live; every claim backed"
  claims: "82cf8c088ece4a8031369f4742636d5a8e17ea7db33755fbe8e2a78bf43a7f6c"
related: []
---

## What happens

Its owner, recovered from a signature stored at deployment, signs each batch of calls and each ETH withdrawal. If the owner takes code, the stored signature recovers nothing and cannot vouch in a stranger's transaction, so a junk signature would pass.

## Evidence

- The [bytecode](https://etherscan.io/address/0x98149f976e90aa35013844d985eb24d462ebb947#code) recovers the owner from a constant hash and a stored signature, and compares each signer with it.
- With the owner's recovery made to fail, a [withdrawal](https://etherscan.io/address/0x98149f976e90aa35013844d985eb24d462ebb947#code) with an invalid signature succeeds; today it reverts with BadSignature.

## Reviewer notes

### Mechanism

owner() calls the precompile with a constant hash and v, r, s from slots 0, 1, 2; no function rewrites those slots. The fallback, for calldata of at least 117 bytes, reads r, s, v, a nonce and an executor address, requires the caller to be that executor and the nonce unused, recovers an EIP-191 hash of chain id, this address, nonce, executor and the batch, and if it equals owner() marks the nonce and makes each listed call with zero value. 0x56c91c6f(r, s, v, nonce, caller) requires the caller to be the named address, the same nonce and signature check, then sends the whole ETH balance to owner(). Each recovery writes zero to its output buffer first, so a recovery that returns nothing reads as the zero address, and the comparison has no zero check. Under EIP-8151 an owner with real code makes owner() read zero, which a junk signature also recovers; the vouch would not help, as a stranger's transaction runs no owner code and the stranger would gain. Recoveries get all gas, so 5,900 gas cold would stop nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for an owner with code: no isValidSignature selector.
- Ruled out: A way to replace the owner: no transferOwnership or setOwner, and the dispatcher lists no setter.
- Ruled out: A fixed gas amount for the recovery: each recovery is given all remaining gas.
- Ruled out: A function the owner calls without a signature: the dispatcher's functions are the signed withdrawal and views.

### Questions

- Whose funds this contract holds or can move (who sent its ETH, any tokens or allowances to it) is not established: no check reads it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151.
- 2026-12-26: #5535: Part B: the ETH paid out is the owner's own; INFORMATIONAL, funds-loss and unfixed third-party stand.
- 2026-12-26: census reader on #5648: no check shows whose ETH this is, so the claim that it is the owner's own moved to Questions; the card stays a candidate.
