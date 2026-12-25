---
id: contract-1f553519-7702-own-key-only
format: 2
title: Installing this delegate as real code stops signed calls
status: confirmed
severity: INFORMATIONAL
justification: The account can keep its delegation. Installing this logic as real code breaks its own signature
  check.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e'
  code: bytecode
  code_url: https://etherscan.io/address/0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation or choose logic that accepts a separate signing key before moving to real code.
evidence_level: bytecode
checks:
- id: delegate
  code: '0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e'
  target: '0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6'
  says: The account delegates to this runtime.
  is: delegation
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: guard
  storage: '0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e'
  slot: 2
  says: The reentrancy guard is clear.
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  for:
  - what
- id: nonce
  storage: '0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e'
  slot: 3
  says: The signed call nonce is zero.
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  for:
  - what
- id: entry
  bytecode: '0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6'
  has: '0x608060405260043610610054575f3560e01c80632df486cc14610058578063317b45f81461007457806384b0196e1461009e578063affed0e0146100ce578063d087d288146100f8578063f698da2514610122575b5f5ffd5b610072600480360381019061006d9190610d35565b61014c565b00'
  says: The first selector enters the signed call routine.
  for:
  - what
- id: context
  bytecode: '0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6'
  has: '0x5b610154610534565b8273ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff16146101c2576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004016101b990611060565b60405180910390fd5b833414610204576040517f08c379a00000000000000000000000000000000000000000000000000000000081526004016101fb906110c8565b60405180910390fd5b5f3090505f60035490505f'
  says: Caller and value checks precede ADDRESS and the nonce load.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: lock
  bytecode: '0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6'
  has: '0x5b600280540361056f576040517f3ee5aeb500000000000000000000000000000000000000000000000000000000815260040160405180910390fd5b6002808190555056'
  says: Slot two must differ from two.
  for:
  - what
- id: signature
  bytecode: '0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6'
  has: '0x5b5f5f5f5f61059f868661074a565b9250925092506105af828261079f565b8293505050509291505056'
  says: Recovery errors are checked before returning the signer.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: parse
  bytecode: '0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6'
  has: '0x5b5f5f5f604184510361078a575f5f5f602087015192506040870151915060608701515f1a905061077c88828585610a43565b955095509550505050610798565b5f600285515f1b9250925092505b925092509256'
  says: A 65-byte signature leads to the recovery helper.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  bytecode: '0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6'
  has: '0x5b5f6001888888886040515f8152602001604052604051610aa29493929190611476565b6020604051602081039080840390855afa158015610ac2573d5f5f3e3d5ffd5b5050506020604051035190505f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1603610b13575f60015f5f1b93509350935050610b20565b805f5f5f1b93509350935050'
  says: The helper forwards gas to precompile one and flags a zero result.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: self
  bytecode: '0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6'
  has: '0x610591565b90508473ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461032e576040517f08c379a0000000000000000000000000000000000000000000000000000000008152600401610325906111ac565b60405180910390fd5b60018461033b91906111f7565b6003819055'
  says: The signer must equal the saved account address before the nonce advances.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execute
  bytecode: '0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6'
  has: '0x505f5f8c73ffffffffffffffffffffffffffffffffffffffff168b8d60405160200161036c919061124a565b60405160208183030381529060405260405161038891906112a8565b5f6040518083038185875af192505050'
  says: The account calls the requested target after the check.
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-1f553519, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-157, the reader who settled the row (also its author)
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The account delegates to logic requiring its own signature before a call. Its guard is open.
    Delegation still works, but the same logic installed as real code cannot vouch for its own key. Keep delegation
    or choose a separate signing key. LOW to INFORMATIONAL under PQ-20. The refuter agreed. Corrected DUP5 and CALL
    offsets to 0x2c1 and 0x394 and verified the corrected candidate.'
- who: "reader-157"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The delegation and unlocked guard at the pinned block, plus the recovery comparison to ADDRESS before CALL, support the account-specific migration notice."
  claims: "9a0be58367b24e5f596810e5a663c9f0dd33b42274e55517c8ceeb6bd5841966"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The account points to the delegate through EIP-7702. All 11 checks re-ran ok on the node at block 26,438,999."
  claims: "2ed11363d29d0376c8f1cf969efa1234a2cf4caf8e619aa0370f91ac7e3123c7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "0af081e38f29a0a4224e9ce795f756a44bd914304fc2496e2cecb875114235ee"
related: []
---

## What happens

This account delegates to logic that checks its own signature before making a call. Under EIP-8151 the delegation still works, but if the account installs this logic as real code, it cannot recover its own address and the call fails.

## Evidence

- [The account](https://etherscan.io/address/0x1f553519d4f86b007c430dbe2d88aa7a2e7bc75e#code) points to the delegate through EIP-7702.
- [The delegate](https://etherscan.io/address/0x47fd8d28e1fc17dcdd19d3a715d9b2792e0a80e6#code) compares the recovered signer with the account address before calling the target.

## Reviewer notes

### Mechanism

Selector 0x2df486cc enters at 0x14c. Slot 2 is zero, so the guard at 0x534 permits entry. Caller and value must match the supplied arguments. ADDRESS at 0x206 remains on the stack while the typed digest includes the slot 3 nonce (zero). The helper at 0x591 parses a 65-byte signature via 0x74a and calls precompile 1 at 0xab3. A zero result signals an error. At 0x2c1 DUP5 selects the saved account for equality with the signer. Success advances the nonce and reaches CALL at 0x394. Target failure reverts, success clears the guard.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: The other five selectors return data. No alternate signer branch, direct execution bypass or transient storage write appears in the runtime. GAS feeds the recovery call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
