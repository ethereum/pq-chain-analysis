---
id: contract-52c56469-rotate-signer-before-migrating
format: 2
title: Token distributor needs a new signer before its key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the operator can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  name: "TokenDistributor"
  code: verified
  code_url: https://etherscan.io/address/0x52c564692a95c25f4edd6d0d909eaa59b555bf4d#code
  copies: 16
  family: f016bbbd99cf7a4a258c14f55b8b441b
  upgradeable: 'no'
  admin: '0xa200ecb64a0c105a1d4d2c0c3f47473e71d49f8b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner from the operator before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: token
  call: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  fn: token()(address)
  is: '0xabd4c63d2616a5201454168269031355f4764337'
  says: the distributor pays the token at 0xabd4c63d
  for:
  - what
- id: token-symbol
  call: '0xabd4c63d2616a5201454168269031355f4764337'
  fn: symbol()(string)
  is: ORDER
  says: that token is ORDER
  for:
  - notes
- id: balance
  call: '0xabd4c63d2616a5201454168269031355f4764337'
  fn: balanceOf(address)(uint256)
  args:
  - '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  is: '0'
  says: the distributor holds no ORDER at the block
  for:
  - what
- id: total-claimed
  call: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  fn: totalClaimed()(uint256)
  is: '0'
  says: nothing has been claimed
  for:
  - what
- id: ecdsa-lib
  bytecode: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  has: 45434453413a20696e76616c6964207369676e6174757265206c656e677468
  says: 'the code carries OpenZeppelin 4.x ECDSA''s error ''ECDSA: invalid signature length'''
  for:
  - evidence-1
  - justification
  - what
- id: recover-call
  bytecode: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - notes
- id: invalid-sig
  bytecode: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  has: 7f8baa579f
  says: the code reverts with InvalidSignature() when the recovered address is not the signer
  for:
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  has: d05e8db8ee80646803b140f4d7fbeb8deb14b0308402c96bb63132e8a4b922aa
  says: the claim is an EIP-712 message with its own typehash
  for:
  - notes
- id: no-1271
  bytecode: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - notes
- id: signer-slot
  storage: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  slot: '0x3'
  is: '0x000000000000000000000000a6f30d69a1de79de755824ff9649243ac5767bd4'
  says: the stored signer the recovered address is compared with
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  fn: signer()(address)
  is: '0xa6f30d69a1de79de755824ff9649243ac5767bd4'
  says: signer() returns the same key
  for:
  - notes
- id: signer-code
  code: '0xa6f30d69a1de79de755824ff9649243ac5767bd4'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: signer-nonce
  nonce: '0xa6f30d69a1de79de755824ff9649243ac5767bd4'
  is: 0
  says: the signer key has never sent a transaction
  for:
  - notes
- id: operator
  call: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  fn: operator()(address)
  is: '0x7a39c61adbd6d4767d858da6ce2ae3253780ea2e'
  says: the operator that sets the signer and the window
  for:
  - action
  - evidence-2
- id: operator-code
  code: '0x7a39c61adbd6d4767d858da6ce2ae3253780ea2e'
  is: empty
  says: the operator is an account with no code
  for:
  - notes
- id: operator-nonce
  nonce: '0x7a39c61adbd6d4767d858da6ce2ae3253780ea2e'
  is: 110
  says: the operator key has sent 110 transactions
  for:
  - notes
- id: setsigner-op
  call: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x7a39c61adbd6d4767d858da6ce2ae3253780ea2e'
  is: 0x
  says: the operator can call setSigner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsigner-owner
  call: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0xa200ecb64a0c105a1d4d2c0c3f47473e71d49f8b'
  reverts_with: '0x27e1f1e5'
  says: another address, the owner included, is refused with OnlyOperator()
  for:
  - action
  - evidence-2
- id: settime-op
  call: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  data: '0xa0355eca000000000000000000000000000000000000000000000000000000006afe61070000000000000000000000000000000000000000000000000000000000015180'
  from: '0x7a39c61adbd6d4767d858da6ce2ae3253780ea2e'
  is: 0x
  says: the operator can set a new one-day claim window starting a day after the block
  for:
  - evidence-2
  - what
- id: endtime
  call: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  fn: endTime()(uint256)
  is: '1773136800'
  says: the claim window ended on 2026-03-10
  for:
  - what
- id: claim-toolate
  call: '0x52c564692a95c25f4edd6d0d909eaa59b555bf4d'
  data: '0x5eddd1570000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006afd0feb00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0xecdd1c29'
  says: a claim at the block reverts with TooLate()
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-52c56469, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ORDER token distributor: claim recovers with OpenZeppelin 4.x ECDSA against the stored
    signer, no ERC-1271; the operator, a live plain account, can replace it with setSigner and reopen the window
    with setTime. LOW to INFORMATIONAL migration notice (PQ-17), candidate (bytecode); dormant (window ended 2026-03-10,
    holds nothing). Refuter agrees; verify_card accepted. The old row''s 16 copies were not read.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers with OZ ECDSA against the slot-3 signer, no ERC-1271 (ecdsa-lib, signer-slot, no-1271); the operator can call setSigner and setTime (setsigner-op, settime-op)"
  claims: "251b90b1818201efed77969d8eba4def9bf950a6899cca6d65f63912a5309dbd"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the stored signer's ECDSA-only claim path with its ended window (TooLate live), the operator-only setSigner exercised both ways and the reopenable window are all checked"
  claims: "4e79ec959f5591d78d26a52b428ceb34fb32b0e76dc719657b85f6f30d36b5a6"
related: []
---

## What happens

This distributor pays ORDER tokens on claims signed by one stored signer key, checked by ECDSA only. Its claim window ended in March 2026, it holds no tokens and nobody has claimed; the operator can reopen it. If the signer's account takes real code, claims fail until the operator sets a new signer.

## Evidence

- [The bytecode](https://etherscan.io/address/0x52c564692a95c25f4edd6d0d909eaa59b555bf4d#code) recovers the claim signature with OpenZeppelin ECDSA and reverts unless it is the stored signer.
- [setSigner and setTime](https://etherscan.io/address/0x52c564692a95c25f4edd6d0d909eaa59b555bf4d#code) let the operator replace the signer and open a new claim window.

## Reviewer notes

### Mechanism

The code was read from the bytecode with a decompiler. claim(amount, deadline, signature) checks in order: the deadline is not past, the signer (slot 3) is set, the window (slot 5: start and end as two uint64) is set and current (TooEarly, TooLate), and the amount exceeds what the caller already claimed. It then hashes an EIP-712 message over the caller, the token, the amount and the deadline (typehash 0xd05e8db8...), recovers it with OpenZeppelin ECDSA 4.9 (string errors such as 'ECDSA: invalid signature length', and eip712Domain, added in 4.9), which calls the precompile with all remaining gas, and reverts with InvalidSignature unless the result equals the stored signer. There is no ERC-1271 path. It then pays the difference in ORDER. setSigner(address) is callable only by the operator, an immutable EOA; setTime(start, duration) too, and it accepts a new future window at the block. The owner, another EOA, can withdraw what is left after the window.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the selectors 0x1626ba7e and 0x20c13b0b are absent from the code.
- Ruled out: a fixed gas amount for the recovery: the call to the precompile is PUSH1 1, GAS, STATICCALL, which forwards all gas.
- Ruled out: a closed path: the window ended on 2026-03-10 and claim reverts with TooLate, but an eth_call of setTime from the operator succeeds at the block, so the operator can reopen it; the path is dormant, not closed.
- Ruled out: a signed shortcut beside a direct call (patterns.md, Choosing between patterns, step 3): no function pays a claim without the signer's signature, and the key that migrates is the signer's, compared with a stored value, so it is the stored-key case.
- Ruled out: a signature another party already holds and relies on: every claim carries a deadline and the window is over, and the operator can replace the signer at any time, so migrating voids nothing a claimant could still use.
- Ruled out: the signer key being unset or a contract: slot 3 holds 0xa6f30d69..., an address with no code and nonce 0, which is presumed live.
- Ruled out: other copies of this code (the old row says 16 addresses) are not read here; this card is about this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
