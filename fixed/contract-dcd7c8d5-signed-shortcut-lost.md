---
id: contract-dcd7c8d5-signed-shortcut-lost
format: 2
title: SNACK holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdcd7c8d5511280f0b4919df227a9b3363f5bc420'
  code: bytecode
  code_url: https://etherscan.io/address/0xdcd7c8d5511280f0b4919df227a9b3363f5bc420#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 77
impact: liveness
action: 'Holders: call approve from your own account instead of signing permits once it runs real code.'
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0xdcd7c8d5511280f0b4919df227a9b3363f5bc420'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c4a380cb6d319d2b42e19b0b45a662d26b16242880ac9f1bed05388af319fef143224d58d4ad18fa788b76257d95879ef8a82f22a0957ffe6ed1786831b2394e2'
  is: 0x
  says: a permit signed with ECDSA by the owner's key, with nonce 0 and a future deadline, succeeds at the block
  for:
  - justification
  - what
  - whose
- id: bad-signer
  call: '0xdcd7c8d5511280f0b4919df227a9b3363f5bc420'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c4a380cb6d319d2b42e19b0b45a662d26b16242880ac9f1bed05388af319fef143224d58d4ad18fa788b76257d95879ef8a82f22a0957ffe6ed1786831b2394e2'
  reverts_with: '0x4b800e46'
  says: a permit whose recovered address differs from the owner reverts with ERC2612InvalidSigner
  for:
  - evidence-1
  - what
- id: permit-1271
  call: '0xdcd7c8d5511280f0b4919df227a9b3363f5bc420'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001c4a380cb6d319d2b42e19b0b45a662d26b16242880ac9f1bed05388af319fef143224d58d4ad18fa788b76257d95879ef8a82f22a0957ffe6ed1786831b2394e2'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x631626ba7e60e01b5f5260205ff3'
  reverts_with: '0x4b800e46'
  says: 'an owner whose code answers the ERC-1271 magic value is still refused: the contract does not ask the account'
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0xdcd7c8d5511280f0b4919df227a9b3363f5bc420'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xdcd7c8d5511280f0b4919df227a9b3363f5bc420'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - what
- id: deadline
  bytecode: '0xdcd7c8d5511280f0b4919df227a9b3363f5bc420'
  has: 8442116102d557
  says: permit reverts when block.timestamp is past the deadline
  for:
  - what
- id: approve-sel
  selector: '0xdcd7c8d5511280f0b4919df227a9b3363f5bc420'
  fn: approve(address,uint256)
  says: the code has approve, which a holder calls directly
  for:
  - action
  - what
- id: approve-tx
  tx: '0x2216f07cb8769010720bcdb92a32021e1d0e4ea951019cbc9c280676b5036a79'
  to: '0xdcd7c8d5511280f0b4919df227a9b3363f5bc420'
  ok: true
  says: a holder called approve directly and it succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-owner
  selector: '0xdcd7c8d5511280f0b4919df227a9b3363f5bc420'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dcd7c8d5, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SNACK token, unverified: permit compares only the ECDSA-recovered address with the holder, with no
    ERC-1271 path; approve still works directly. Candidate INFORMATIONAL PQ-19 from bytecode, live: only deadline
    and nonce guard it; no owner, pause, mint or upgrade. whose users. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok shows the ECDSA-only permit live at the block, bad-signer/permit-1271 show no account check, and the approve tx (0x095ea7b3 from a holder) keeps the direct path"
  claims: "e80a90708a4be3c25967e24892cbf128ec574189ef1bd6f0f6e86d9ea8f54daf"
related: []
---

## What happens

SNACK's permit approves a spender on the holder's ECDSA signature, a deadline and a nonce; it works at the block. It never asks the holder's account, so a holder whose account takes real code loses permit; an EIP-7702 delegation still works. Calling approve directly still works.

## Evidence

- The [code](https://etherscan.io/address/0xdcd7c8d5511280f0b4919df227a9b3363f5bc420#code) recovers the signer with ECDSA and reverts unless it equals the owner; it has no ERC-1271 call.
- Holders approve directly, as in [this transaction](https://etherscan.io/tx/0x2216f07cb8769010720bcdb92a32021e1d0e4ea951019cbc9c280676b5036a79).

## Reviewer notes

### Mechanism

Unverified bytecode of an ERC-20 with EIP-2612 permit (selectors name, symbol, approve, transferFrom, permit, nonces, burn, burnFrom, eip712Domain, contractURI). permit (0xd505accf) reverts when block.timestamp is past the deadline, increments the owner's nonce, hashes the Permit struct with the domain separator, recovers with the precompile forwarding all gas, and reverts with ERC2612InvalidSigner(recovered, owner) unless the recovered address equals owner; then it sets the allowance. A fresh signature from an unused key passes in a call at the block, so the path is live. The code has no owner, pause or upgrade selectors.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: isValidSignature is absent from the code, and a call with an owner overridden to code that returns the ERC-1271 magic value still reverts with ERC2612InvalidSigner.
- Ruled out: a fixed gas amount: the recovery passes all remaining gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: an owner or upgrade path: owner(), paused() and upgradeTo(address) are absent from the code; the tool reads it as not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
