---
id: contract-64f4fcfb-rotate-signer-before-migrating
format: 2
title: Approved signer keys must be replaced before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an approved signer moves to real code; a manager can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64f4fcfb8377deaabf334ed42ac113e6813a55d0'
  code: bytecode
  code_url: https://etherscan.io/address/0x64f4fcfb8377deaabf334ed42ac113e6813a55d0#code
  proxy_of: '0xdf39face16519376e47bba3b9be15e69d8a66f2c'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve a new signer key and remove the old one before moving the old key's account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xdf39face16519376e47bba3b9be15e69d8a66f2c'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - justification
  - what
- id: listed
  bytecode: '0xdf39face16519376e47bba3b9be15e69d8a66f2c'
  has: 6001600160a01b0316600090815260cc602052604090205460ff1692
  says: the recovered address is looked up in the approved-signer mapping at slot 0xcc
  for:
  - evidence-1
  - justification
  - what
- id: setter
  bytecode: '0xdf39face16519376e47bba3b9be15e69d8a66f2c'
  has: 6001600160a01b038216600081815260cc602090
  says: a function writes an address's entry in the approved-signer mapping at slot 0xcc
  for:
  - action
  - evidence-1
  - justification
- id: manager
  bytecode: '0xdf39face16519376e47bba3b9be15e69d8a66f2c'
  has: 4f6e6c79206d616e61676572
  says: that function reverts with 'Only manager' for other callers
  for:
  - evidence-1
  - justification
- id: sel-setter
  bytecode: '0xdf39face16519376e47bba3b9be15e69d8a66f2c'
  has: 637ec2e278
  says: the dispatcher routes selector 0x7ec2e278 (address,bool) to the setter
  for:
  - action
- id: init
  storage: '0x64f4fcfb8377deaabf334ed42ac113e6813a55d0'
  slot: '0x99'
  is: '0x000000000000000000000000c6306c52ea0405d3630249f202751ae3043056bd'
  says: the proxy is initialized with its universe contract
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-64f4fcfb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Proxy of the unverified implementation 0xdf39face: it checks the recovered signer against an approved
    list (slot 0xcc) that a manager-only function (0x7ec2e278) edits without an upgrade; no ERC-1271 path, recovery
    with all gas. Moved from signer-upgrade-only to rotate-signer-before-migrating, INFORMATIONAL PQ-17. Holds $0.
    Stays a candidate with its questions (managers, current signers); the refuter agreed and noted the card does
    not say what a valid signature allows, which no check could show.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover, a lookup of the signer in mapping 0xcc, and an 'Only manager' setter 0x7ec2e278 that can swap the key before migrating."
  claims: "4107169c775c739e72626f18ebc31a8075ede69352edbaeeb36c94cb0ba5ba9b"
related: []
---

## What happens

This contract recovers a signer from an ECDSA signature and accepts it only if that address is on its list of approved signers. An approved signer whose account moves to real code stops being accepted; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's code](https://etherscan.io/address/0xdf39face16519376e47bba3b9be15e69d8a66f2c#code) looks up the recovered address in its approved-signer list; a manager-only function edits that list.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified implementation. A helper hashes typed data (EIP-712), calls OpenZeppelin-style ECDSA recover (precompile 0x01 with all gas, offset 0x3d9c), then reads mapping slot 0xcc[recovered] and returns that flag (offsets 0x921-0x93d). Selector 0x7ec2e278 (address,bool) jumps to 0x269f, which asks a contract obtained from the universe (slot 0x99) whether the caller passes 0x956c1ca5(caller), reverts 'Only manager' otherwise, and writes mapping 0xcc[address] = bool (0x27e6). init also sets slot 0x99 and marks one address in 0xcc.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The row's claim that only an upgrade replaces the signer: a manager-gated function (selector 0x7ec2e278) writes the approved-signer mapping, so the root issue is a replaceable stored key.
- Ruled out: A fixed gas amount to the precompile: the recovery passes all remaining gas (GAS before STATICCALL).

### Questions

- Which accounts hold the manager role that the universe's access contract checks (0x956c1ca5)? Only logs or that contract's storage show it.
- Which addresses are approved signers today (mapping slot 0xcc), and which functions or other contracts rely on this signature check? Only logs show the approvals.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
