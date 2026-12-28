---
id: contract-a35b2aa0-wallets-fixed-signers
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
  address: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  code: bytecode
  code_url: https://etherscan.io/address/0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87#code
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
action: Move what the wallet holds out with the owner's signature before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: disp
  bytecode: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  has: 60003560e01c806356c91c6f1161004e57806356c91c6f146102925780638da5cb5b146102b257806395d89b41146102df578063b07c411f146102f4576100be565b806306fdde031461020857806318160ddd14610233578063313ce5671461025657806354fd4d501461027d576100be56
  says: the dispatcher lists eight selectors and sends any other call to the fallback
  for:
  - justification
  - what
- id: short
  bytecode: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  has: 60753610806100d557
  says: the fallback compares the calldata size with 117 bytes before checking a signature
  for:
  - what
- id: hdr
  bytecode: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  has: 606187013560601c33811461036657
  says: the fallback requires the caller named in its header to be msg.sender
  for:
  - what
- id: callerchk
  bytecode: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  has: 5b336001600160a01b038216146105ba57
  says: the payout requires the caller argument to be msg.sender
  for:
  - what
- id: exec
  bytecode: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  has: 6000604051808303816000865af1
  says: the fallback makes each listed call with no ETH
  for:
  - what
- id: pay
  bytecode: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  has: 6000816001600160a01b03164760405160006040518083038185875af1
  says: the payout sends the whole balance to owner()
  for:
  - action
  - what
  - whose
- id: cmp1
  bytecode: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  has: 5b505050602060405103516001600160a01b0316146104bf57
  says: the fallback compares the recovered address with owner()
  for:
  - evidence-1
  - what
- id: cmp2
  bytecode: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  has: 5b505050602060405103516001600160a01b0316146108ca576040517f5cd5d233
  says: the payout compares the recovered address with owner() and else reverts with 0x5cd5d233
  for:
  - action
  - evidence-1
  - what
- id: ownerfn
  bytecode: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  has: 5b600080546002546001805460408051868152602081018083527fa2538e6a0dc944c66603cabd3f5cd3d42a9170bb528ae299f9460e8b43fb7f14
  says: owner() recovers a constant hash with v, r, s read from slots 0, 1 and 2
  for:
  - evidence-1
  - justification
  - what
- id: sstore
  bytecode: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  has: 6000908152600360205260409020805460ff19166001908117909155
  says: a signed call marks its nonce used in the mapping at slot 3
  for:
  - justification
  - what
- id: zero1
  bytecode: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  has: '6040805186815260208101808352'
  says: owner() zeroes the recovery's output word before the call
  for:
  - what
- id: zero2
  bytecode: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  has: '60405160008152602001604052'
  says: the signature checks zero the recovery's output word before the call
  for:
  - what
- id: slot0
  storage: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  slot: '0x0'
  is: '0x000000000000000000000000000000000000000000000000000000000000001b'
  says: the stored v of the owner's signature
  for:
  - evidence-1
  - justification
  - what
- id: slot1
  storage: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  slot: '0x1'
  is: '0x4f1b0fc51d06a7e9465be1161365b91e54a63bdec344e00951b1bb4b775439b7'
  says: the stored s of the owner's signature
  for:
  - evidence-1
  - justification
  - what
- id: slot2
  storage: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  slot: '0x2'
  is: '0x39b6f361754d21125ba1e79b7208ba9f33caf42d6575262b324eaba21cf463f9'
  says: the stored r of the owner's signature
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  fn: owner()(address)
  is: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: the owner recovered at the block
  for:
  - action
  - evidence-2
  - what
  - whose
- id: ownercode
  code: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: empty
  says: the owner's account has no code today
  for:
  - action
  - evidence-2
  - what
- id: ownernonce
  nonce: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  min: 3700
  says: the owner's account has sent at least 3,700 transactions
  for:
  - action
  - evidence-2
- id: bad
  call: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  data: '0x56c91c6f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000000000b1'
  from: '0x00000000000000000000000000000000000000b1'
  reverts_with: '0x5cd5d233'
  says: with the stored owner, a payout with an all-zero signature reverts
  for:
  - what
- id: ownerzero
  call: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  override:
    '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: when the owner's recovery returns empty output, owner() reads zero
  for:
  - what
- id: forged
  call: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  data: '0x56c91c6f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000000000b1'
  from: '0x00000000000000000000000000000000000000b1'
  is: 0x
  override:
    '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: when owner() reads zero, any caller's all-zero signature passes the payout
  for:
  - justification
  - what
- id: noxfer
  selector: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  fn: transferOwnership(address)
  absent: true
  says: no transferOwnership
  for:
  - notes
- id: nosetowner
  selector: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  fn: setOwner(address)
  absent: true
  says: no setOwner
  for:
  - notes
- id: nowithdraw
  selector: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  fn: withdraw()
  absent: true
  says: no unsigned withdraw
  for:
  - notes
- id: gas
  bytecode: '0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87'
  has: 5b6020604051602081039080840390855afa
  says: the recoveries forward all remaining gas to the precompile
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a35b2aa0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''passes any signature'' is false; a valid signature by another key still reverts when
    owner() reads zero. Say instead: passes any signature that recovers nothing, such as an all-zero one (the card
    was edited after this answer)'
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to wallets-fixed-signers, PQ-17 INFORMATIONAL. Refuter''s objection applied: with the owner
    reading zero, only a signature that recovers nothing passes, not any signature; slot labels corrected.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner() recovers a stored fixed signature and both signed paths compare with it; owner is a codeless EOA, and the zero-owner override lets an all-zero signature pay out"
  claims: "ff1a5a66aadfdacb0caef841602b442389e9c00d5f7e644ac8e426c1980e9e63"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: owner() recovers a fixed digest from a stored signature with all remaining gas, the recovery output is zeroed so an empty answer reads as the zero address, no function rewrites the stored signature, and the override checks show a junk signature passing once owner() reads zero. Under the amended text this is the third-party case AGENTS.md names (a contract that reads an empty answer as its unset owner): the stranger who sends gains, and the owner's code cannot run first in that transaction to vouch."
  claims: "a2ec6f6da43b91e10c6eaeb995c8b85af6d891e85a29e6a365db9ee11191aa84"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: owner() from slots 0-2 compared by fallback and payout (cmp1, cmp2); no setter; bad reverts today, forged passes when owner reads zero; owner has no code; every claim backed"
  claims: "6f4a03af404a2c36c251ee206189ffdc85aad34bd91d708c04c6d11ee89ed6da"
related: []
---

## What happens

This wallet runs calls and pays out its ETH only on its owner's ECDSA signature, a key fixed at deployment; both paths are open. If the owner takes code, the stored signature recovers nothing and cannot vouch in a stranger's transaction, so a junk signature would pass.

## Evidence

- The [bytecode](https://etherscan.io/address/0xa35b2aa0be02d1d934aeb137b2bb9cf5cdd39c87#code) compares the recovered signer with owner(), itself recovered from a signature stored at deployment.
- The [owner](https://etherscan.io/address/0x3ef438c34ce51a697a24247fe033c4562c94f0fd) recovered at the block is a plain account with no code.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. The dispatcher lists eight selectors: name, symbol, decimals, totalSupply, version, owner, used(bytes32) and 0x56c91c6f; anything else reaches the fallback. owner() recovers the address that signed a constant hash with v in slot 0, s in slot 1 and r in slot 2; the only storage writes mark nonces used in the mapping at slot 3, so the owner never changes. The fallback with calldata of 117 bytes or more reads a signature, a nonce and a named caller that must be msg.sender, hashes chain id, this address, nonce, caller and the call list under the eth_sign prefix, requires the recovered address to equal owner(), marks the nonce and makes each call with no ETH. 0x56c91c6f(r,s,v,nonce,caller) checks the same way and sends the whole balance to owner(). Each recovery zeroes its output word first and forwards all gas. If owner() recovers empty output, it returns zero, and an invalid signature also leaves zero, so the comparison passes: with slot 0 set to zero, an all-zero signature pays out. Amended text: owner() returns the owner only where the owner's code ran first and vouched; a stranger's transaction runs none, and the stranger would gain. Recoveries get all gas, so 5,900 gas cold would stop nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path or a second key: both paths compare the recovered address with owner() alone.
- Ruled out: a direct path for the owner: the owner's own call still needs its signature; short calldata only logs.
- Ruled out: an owner setter or sweep: the dispatcher has no other function, and transferOwnership, setOwner and withdraw are absent.
- Ruled out: a fixed gas amount: both recoveries forward all gas.
- Ruled out: acceptance of a bad signature today: with the stored owner, an all-zero signature reverts.

### Questions

- Whose funds this contract holds or can move (who sent its ETH, any tokens or allowances to it) is not established: no check reads it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151.
- 2026-12-26: #5535: Part B: the ETH paid out is the owner's own; INFORMATIONAL, funds-loss and unfixed third-party stand.
- 2026-12-26: census reader on #5648: no check shows whose ETH this is, so the claim that it is the owner's own moved to Questions; the card stays a candidate.
