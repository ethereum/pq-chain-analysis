---
id: contract-94a1b523-fixed-signer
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
  address: '0x94a1b52369b9409f958105eda441af3c3eca50d3'
  code: bytecode
  code_url: https://etherscan.io/address/0x94a1b52369b9409f958105eda441af3c3eca50d3#code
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
action: Move out what this contract holds and stop using it before the owner's account takes real code; its key
  cannot be replaced.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x94a1b52369b9409f958105eda441af3c3eca50d3'
  has: 5f3560e01c806356c91c6f1161004d57806356c91c6f146102855780638da5cb5b146102a457806395d89b41146102dd578063b07c411f146102f1576100bd565b806306fdde031461020057806318160ddd1461022a578063313ce5671461024b57806354fd4d5014610271576100bd56
  says: 'the dispatcher lists eight functions: the signed withdrawal 0x56c91c6f, owner, used and five token-style
    getters; none sets the owner'
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x94a1b52369b9409f958105eda441af3c3eca50d3'
  fn: owner()(address)
  is: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: owner() returns 0x3ef4...f0fd
  for:
  - evidence-1
  - what
  - whose
- id: owner-recover
  bytecode: '0x94a1b52369b9409f958105eda441af3c3eca50d3'
  has: 5b5f80546002546001805460408051868152602081018083527fa2538e6a0dc944c66603cabd3f5cd3d42a9170bb528ae299f9460e8b43fb7f14
  says: owner() loads storage slots 0, 2 and 1 and recovers them against a constant hash
  for:
  - action
  - evidence-1
  - justification
- id: owner-unrecoverable
  call: '0x94a1b52369b9409f958105eda441af3c3eca50d3'
  data: '0x8da5cb5b'
  override:
    '0x94a1b52369b9409f958105eda441af3c3eca50d3':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: when the stored signature recovers nothing (v set to 0), owner() returns the zero address
  for:
  - what
- id: owner-eoa
  code: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-1
  - what
- id: owner-live
  nonce: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  min: 3700
  says: the owner key has sent 3,700 transactions
  for:
  - what
- id: batch-check
  bytecode: '0x94a1b52369b9409f958105eda441af3c3eca50d3'
  has: 61042561071d565b73ffffffffffffffffffffffffffffffffffffffff16600182878a8a6040515f8152602001604052604051610476949392919093845260ff9290921660208401526040830152606082015260800190565b6020604051602081039080840390855afa158015610496573d5f5f3e3d5ffd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff16146104ca57
  says: the fallback's signed path recovers the signer with all gas and goes on only if it equals owner()
  for:
  - evidence-2
  - notes
  - what
- id: batch-call
  bytecode: '0x94a1b52369b9409f958105eda441af3c3eca50d3'
  has: 5b5f604051808303815f865af1
  says: each listed call is made with no ETH and all gas
  for:
  - what
- id: withdraw
  bytecode: '0x94a1b52369b9409f958105eda441af3c3eca50d3'
  has: 5b5f61068f61071d565b90505f8173ffffffffffffffffffffffffffffffffffffffff16476040515f6040518083038185875af1
  says: 0x56c91c6f sends the contract's whole balance to owner()
  for:
  - action
  - what
  - whose
- id: withdraw-sig
  bytecode: '0x94a1b52369b9409f958105eda441af3c3eca50d3'
  has: 5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff1614610946576040517f5cd5d233
  says: 0x56c91c6f reverts with 0x5cd5d233 unless the recovered signer equals owner()
  for:
  - evidence-2
  - what
- id: junk-today
  call: '0x94a1b52369b9409f958105eda441af3c3eca50d3'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000070000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x5cd5d233'
  says: today a junk signature (v = 0) to the withdrawal is refused
  for:
  - evidence-2
  - what
- id: junk-zero
  call: '0x94a1b52369b9409f958105eda441af3c3eca50d3'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000070000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x94a1b52369b9409f958105eda441af3c3eca50d3':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: with owner() reading zero, the same junk signature withdraws
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x94a1b52369b9409f958105eda441af3c3eca50d3'
  is: 150000000
  says: the contract holds 150,000,000 wei
  for:
  - action
- id: no-1271
  bytecode: '0x94a1b52369b9409f958105eda441af3c3eca50d3'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: all-gas
  bytecode: '0x94a1b52369b9409f958105eda441af3c3eca50d3'
  has: 855afa15
  says: the recoveries forward all gas
  for:
  - notes
- id: no-proxy
  storage: '0x94a1b52369b9409f958105eda441af3c3eca50d3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-94a1b523, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified contract whose owner key is recovered from a stored signature and cannot be replaced;
    its signed calls and ETH withdrawal need that owner''s ECDSA signature, no ERC-1271. The issue is fixed-signer,
    not signed-shortcut-lost: no direct path does the same act. INFORMATIONAL PQ-17 candidate; live. Refuter agreed;
    no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner() recovers fixed slots 0-2 (owner-recover), both SSTOREs write a hashed mapping slot, owner is a live EOA (nonce 3700, no code), and junk-zero shows a junk signature passing once owner() reads 0"
  claims: "18c8362c35319ff6bd599d838c367cd6c5c9aaaf9adef660c958d66e7f3bc3b1"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: owner() recovers a fixed digest from a stored signature with all remaining gas, the recovery output is zeroed so an empty answer reads as the zero address, no function rewrites the stored signature, and the override checks show a junk signature passing once owner() reads zero. Under the amended text this is the third-party case AGENTS.md names (a contract that reads an empty answer as its unset owner): the stranger who sends gains, and the owner's code cannot run first in that transaction to vouch."
  claims: "efc0f672f3bf3bbb7b637019d7fc560b333aef981f7565661b7f24643f13db5c"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner() recovers a stored signature (owner-recover), no setter or ERC-1271; junk-today refused, junk-zero withdraws to the owner; owner is a live key with no code; every claim backed"
  claims: "386b00b8e389ad142e236450ce5e0d8b88514c1d4a01452a1470f89f6e50682d"
related: []
---

## What happens

It makes calls, and sends its ETH to its owner, on the owner's ECDSA signature. If the owner takes code, the stored signature recovers nothing and cannot vouch in a stranger's transaction, so a junk signature would pass.

## Evidence

- [Bytecode](https://etherscan.io/address/0x94a1b52369b9409f958105eda441af3c3eca50d3#code): owner() recovers a stored signature over a fixed hash and returns 0x3ef438c34ce51a697a24247fe033c4562c94f0fd, an account with no real code.
- [Bytecode](https://etherscan.io/address/0x94a1b52369b9409f958105eda441af3c3eca50d3#code): signed calls and the ETH withdrawal compare the recovered signer with owner(); when owner() reads zero, a junk signature withdraws.

## Reviewer notes

### Mechanism

Read from the disassembly. owner() runs ecrecover on a constant hash with v, r, s from storage slots 0, 2 and 1, so the owner key is fixed; the only two SSTOREs write the used-nonce mapping (slot 3), and the dispatcher has eight selectors, none a setter. The fallback, given 0x75 bytes or more, reads r, s, v, a nonce and an address that must equal the caller, hashes chain id, this address, nonce, caller and the rest of the calldata with the EIP-191 prefix, recovers it and requires the result to equal owner(); it then marks the nonce and makes each listed call with no ETH and all gas. 0x56c91c6f(r, s, v, nonce, to) requires to == caller, recovers a similar hash, reverts 0x5cd5d233 unless it equals owner(), and sends the whole balance to owner(). Both recoveries zero their output word first, so a recovery that returns nothing reads as zero: with slot 0 overridden to 0, owner() returns zero and a junk signature from any caller passes the withdrawal. Amended text: owner() returns the owner only where the owner's code ran first and vouched; a stranger's transaction runs none, and the stranger would gain. Recoveries get all gas, so 5,900 gas cold would stop nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds no 0x1626ba7e.
- Ruled out: a failure with nobody migrating: the owner has no real code at the block and every recovery forwards all gas.
- Ruled out: a proxy: the EIP-1967 implementation slot is empty.

### Questions

- Whose funds this contract holds or can move (who sent its ETH, any tokens or allowances to it) is not established: no check reads it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151.
- 2026-12-26: #5535: Part B: the ETH paid out is the owner's own; INFORMATIONAL, funds-loss and unfixed third-party stand.
- 2026-12-26: census reader on #5648: no check shows whose ETH this is, so the claim that it is the owner's own moved to Questions; the card stays a candidate.
