---
id: contract-c94f136e-fixed-signer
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
  address: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  code: bytecode
  code_url: https://etherscan.io/address/0xc94f136ea308af6248110276f38bd08b255ac7f9#code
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
action: Retire this contract before the owner's account takes real code, since no function can replace the owner
  key.
evidence_level: bytecode
checks:
- id: owner
  call: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  fn: owner()(address)
  is: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: owner() returns this address at the block
  for:
  - what
  - whose
- id: owner-stub
  call: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  override:
    '0xc94f136ea308af6248110276f38bd08b255ac7f9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'with the stored v zeroed the recovery returns nothing, as under EIP-8151 for an owner with code: owner()
    reads zero'
  for:
  - action
  - evidence-2
  - what
- id: owner-bytes
  bytecode: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  has: 5b5f80546002546001805460408051868152602081018083527fa2538e6a0dc944c66603cabd3f5cd3d42a9170bb528ae299f9460e8b43fb7f14
  says: owner() recovers an address from a constant hash and the signature held in storage slots 0, 2 and 1
  for:
  - evidence-2
  - what
- id: slot0
  storage: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000001b'
  says: the stored signature's v
  for:
  - evidence-2
  - what
- id: slot1
  storage: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  slot: '0x1'
  is: '0x4f1b0fc51d06a7e9465be1161365b91e54a63bdec344e00951b1bb4b775439b7'
  says: one word of the stored signature
  for:
  - evidence-2
  - what
- id: slot2
  storage: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  slot: '0x2'
  is: '0x39b6f361754d21125ba1e79b7208ba9f33caf42d6575262b324eaba21cf463f9'
  says: the other word of the stored signature
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: empty
  says: the owner account has no code at the block
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  min: 3700
  says: the owner account has sent at least 3,700 transactions, so its key is live
  for:
  - what
- id: reject-today
  call: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x5cd5d233'
  says: today the withdrawal reverts when the signature does not recover to the owner
  for:
  - evidence-1
  - what
- id: pass-stub
  call: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  override:
    '0xc94f136ea308af6248110276f38bd08b255ac7f9':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: with the stored v zeroed (owner reads zero), a withdrawal with a signature that recovers nothing succeeds
  for:
  - action
  - evidence-1
  - what
- id: caller
  call: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000001111111111111111111111111111111111111111'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: '0x3cb9597b'
  says: the withdrawal reverts when the sender is not the caller named in the call
  for:
  - what
- id: withdraw-bytes
  bytecode: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  has: 5b90505f816001600160a01b0316476040515f6040518083038185875af1
  says: after the signature check the contract sends its whole ETH balance to owner()
  for:
  - what
  - whose
- id: exec-check
  bytecode: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  has: 5b5f823560208401356040850135831a6041860135606187013560601c338114610352575f955050505050506104c756
  says: the fallback reads a signature and a caller from the call data and goes on only when that caller is the
    sender
  for:
  - what
- id: exec-call
  bytecode: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  has: 5b5f604051808303815f865af1
  says: the fallback then makes each call of the signed batch from the contract, with no ETH attached
  for:
  - what
- id: used1
  bytecode: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  has: 5b5050505f908152600360205260409020805460ff19166001908117909155
  says: the fallback marks the signed message used
  for:
  - action
  - justification
- id: used2
  bytecode: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  has: 5b5f818152600360209081526040808320805460ff19166001179055
  says: the withdrawal marks the signed message used
  for:
  - action
  - justification
- id: prefix
  bytecode: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: both signed paths hash the message with the Ethereum signed message prefix
  for:
  - notes
- id: allgas
  bytecode: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  has: 039080840390855afa158015610852
  says: the recovery call forwards all remaining gas
  for:
  - notes
- id: no1271
  selector: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - notes
- id: no-transfer-owner
  selector: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  fn: transferOwnership(address)
  absent: true
  says: no transferOwnership function
  for:
  - action
  - justification
  - what
- id: no-renounce
  selector: '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  fn: renounceOwnership()
  absent: true
  says: no renounceOwnership function
  for:
  - action
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc94f136ea308af6248110276f38bd08b255ac7f9'
  is: 150000000
  says: the contract holds 150,000,000 wei
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c94f136e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer, PQ-17 INFORMATIONAL: the owner key is fixed in storage and no direct path
    skips its signature; refuter agrees. EIP-8151 checks now zero the stored v rather than override the precompile.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner-stub and pass-stub pass; zeroing slot 0 (v, read only by owner() at 0x6ab) makes ecrecover return empty, the same output EIP-8151 gives for an owner with code"
  claims: "0cbab2eaf442cbfb1d5e5013a12ca5f428c30822e14155502c0c42d595f62444"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: owner() recovers a fixed digest from a stored signature with all remaining gas, the recovery output is zeroed so an empty answer reads as the zero address, no function rewrites the stored signature, and the override checks show a junk signature passing once owner() reads zero. Under the amended text this is the third-party case AGENTS.md names (a contract that reads an empty answer as its unset owner): the stranger who sends gains, and the owner's code cannot run first in that transaction to vouch."
  claims: "b7ee393c915a9af8ed420b3990019fbf308658b3ee5791d887ea68aa236a4b5f"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner recovered from slots 0-2, no transfer/renounce/ERC-1271; reject-today and pass-stub show a junk signature passes only once owner reads zero; owner key live, no code; every claim backed"
  claims: "d6a53f6d9853b7f3186a4710a6e2c4946cfca560856d512c15818cf973855fbb"
related: []
---

## What happens

The owner's signature lets a named caller make calls from this contract or send its ETH to the owner. If the owner takes code, the stored signature recovers nothing and cannot vouch in a stranger's transaction, so a junk signature would pass.

## Evidence

- [The withdrawal](https://etherscan.io/address/0xc94f136ea308af6248110276f38bd08b255ac7f9#code) rejects an invalid signature today and accepts it from any caller once recovery returns nothing.
- [owner()](https://etherscan.io/address/0xc94f136ea308af6248110276f38bd08b255ac7f9#code) recovers the owner from a signature stored in the contract, and reads zero once that recovery returns nothing.

## Reviewer notes

### Mechanism

owner() recovers an address from a constant hash and the signature in slots 0, 2 and 1; at the block it is an account with no code that has sent transactions. Selector 0x56c91c6f takes a signature, a salt and a caller, requires the sender to be that caller, hashes chain id, this address, the caller and the salt with the signed message prefix, marks the hash used, requires the recovered address to equal owner(), and sends the whole ETH balance to owner(). The fallback, for call data of 117 bytes or more, reads a signature, a salt and a caller, requires the sender to be that caller, recovers the signer of the hashed batch and, when it equals owner(), marks the message used and makes each call of the batch from the contract with no ETH; otherwise it only logs. Under EIP-8151 an owner with real code makes owner() read zero, which a junk signature also recovers; the vouch would not help, as a stranger's transaction runs no owner code and the stranger would gain. Recoveries get all gas, so 5,900 gas cold would stop nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path or a code-size branch: the contract has no isValidSignature and both paths compare a recovered address with owner().
- Ruled out: A function that replaces the owner key: transferOwnership and renounceOwnership are absent, and the two storage writes only mark a message used.
- Ruled out: A break with nobody migrating: the recovery forwards all remaining gas, and the owner account has no code at the block.

### Questions

- Does any account rely on this contract, through token allowances to it or tokens meant to pass through it? Only logs show it.
- Whose funds this contract holds or can move (who sent its ETH, any tokens or allowances to it) is not established: no check reads it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151.
- 2026-12-26: #5535: Part B: the ETH paid out is the owner's own; INFORMATIONAL, funds-loss and unfixed third-party stand.
- 2026-12-26: census reader on #5648: no check shows whose ETH this is, so the claim that it is the owner's own moved to Questions; the card stays a candidate.
