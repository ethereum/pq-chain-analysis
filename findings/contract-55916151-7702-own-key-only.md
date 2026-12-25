---
id: contract-55916151-7702-own-key-only
format: 2
title: The account loses signature validation if it installs its delegate as real code
status: confirmed
severity: INFORMATIONAL
justification: Delegation still works. Installing this logic as real code prevents recovery of the account's own
  address.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55916151276081684fb899adb0e987b9c09fed53'
  code: bytecode
  code_url: https://etherscan.io/address/0x55916151276081684fb899adb0e987b9c09fed53#code
  copies: 2
  family: '0xa4932598be7b20ad745faf80c59067e36c252e4b86eac5eaad04503cd928ec54'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the delegation or switch to logic that accepts a separate signing key before moving to real code.
evidence_level: bytecode
checks:
- id: account
  code: '0x55916151276081684fb899adb0e987b9c09fed53'
  is: delegation
  target: '0x77f0daa0d6c527876b99b2f6a18484b563608ed3'
  says: The signing account delegates to the checked runtime.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x77f0daa0d6c527876b99b2f6a18484b563608ed3'
  has: '0x80631626ba7e146100575780636afdd85014610094578063ad5c4648146100ce575b5f80fd5b61005561005036600461073d565b6100f5565b005b348015610062575f80fd5b50610076610071366004610774565b61069656'
  says: The ERC-1271 selector leads to the routine at 0x696.
  for:
  - evidence-2
  - what
- id: verify
  bytecode: '0x77f0daa0d6c527876b99b2f6a18484b563608ed3'
  has: '0x5b604080515f808252602080830180855287905285840135821a938301849052853560608401819052908601356080840181905291939092849060019060a0016020604051602081039080840390855afa1580156106f5573d5f803e3d5ffd5b5050604051601f190151915050306001600160a01b038216036107265750630b135d3f60e11b935061073692505050565b506001600160e01b031993505050505b939250505056'
  says: The routine forwards gas to recovery, compares the result with ADDRESS and returns ERC-1271 success only
    on equality.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: invalid
  call: '0x55916151276081684fb899adb0e987b9c09fed53'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  is: '0xffffffff'
  says: The account returns the failure value for an empty signature.
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-55916151, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-157, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC-1271 validation checks the account itself and this runtime cannot vouch. Delegation keeps
    working, but installing the same logic as real code stops validation. Keep delegation or choose separate signing
    logic. LOW to INFORMATIONAL under PQ-20. Refuter agreed. No correction.'
- who: "reader-157"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The pinned delegation, ERC-1271 dispatch and address comparison, and rejection of an empty signature support the own-key notice."
  claims: "8eb1e82ec3a4e4810e946af535a62096db153270441d8fb43aba77252787aca2"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: the delegate's ERC-1271 routine returns success only when recovery equals address(this); empty signature returned 0xffffffff as claimed; no other finding filed."
  claims: "542f628f730a5b03bfbd254c3b8ab99b46103eb187867916ec1b2b0e560a0473"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 2, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "433ce2e779dfa29699e640d3ac9a4a777fe4d19b882b7211646298e084eb5831"
related: []
---

## What happens

This account delegates its signature checks to logic that accepts only signatures from the account itself. EIP-8151 still allows that recovery under delegation. If the holder installs this logic as real code, the check rejects the holder's signatures.

## Evidence

- The [account](https://etherscan.io/address/0x55916151276081684fb899adb0e987b9c09fed53#code) has an EIP-7702 delegation.
- The [delegate](https://etherscan.io/address/0x77f0daa0d6c527876b99b2f6a18484b563608ed3#code) returns the ERC-1271 success value only when recovery gives the account address.

## Reviewer notes

### Mechanism

Selector 0x1626ba7e enters at 0x57 and jumps to 0x696 after decoding. The routine calls precompile 1 with GAS, then compares the masked recovery result with ADDRESS. Under delegation this is the signing account. Equality returns 0x1626ba7e, mismatch returns 0xffffffff. The same runtime installed as real code cannot vouch for that recovery and an empty result leaves the zeroed output unequal to this account.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 accounts delegate to this code.
- Ruled out: The delegation indicator identifies the account separately from the implementation.
- Ruled out: The validation routine neither reads a second key nor asks another validator. The runtime contains no TSTORE instruction to vouch.
- Ruled out: The recovery forwards gas without a fixed stipend. No claim about other asset exits.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 3 -> 2, every account on the delegate at block 26,438,999 (#3670).
