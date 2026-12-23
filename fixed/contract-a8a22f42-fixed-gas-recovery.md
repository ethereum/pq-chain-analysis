---
id: contract-a8a22f42-fixed-gas-recovery
format: 2
title: Permission registry stops recognising signed authorisations
status: candidate
severity: LOW
justification: Its signature check gets a fixed 3,000 gas, so signatures fail; admins can still approve each hash
  directly.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa8a22f42274bdd66b65abc8510fd808176f80cca'
  code: bytecode
  code_url: https://etherscan.io/address/0xa8a22f42274bdd66b65abc8510fd808176f80cca#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have an admin approve the needed hashes directly, or redeploy the registry with the recovery given all gas.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0xa8a22f42274bdd66b65abc8510fd808176f80cca'
  has: 6020816080836001610bb8fa
  says: a STATICCALL to precompile 0x01 with the literal gas 0x0bb8 (3,000)
  for:
  - evidence-1
  - justification
  - what
- id: onecall
  code: '0xa8a22f42274bdd66b65abc8510fd808176f80cca'
  is: contract
  bytes: 2135
  says: 2,135 bytes of code whose only call opcode is that STATICCALL
  for:
  - evidence-1
  - justification
- id: noupgrade
  selector: '0xa8a22f42274bdd66b65abc8510fd808176f80cca'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo function
  for:
  - evidence-1
- id: checksig
  bytecode: '0xa8a22f42274bdd66b65abc8510fd808176f80cca'
  has: 63c3662528
  says: the dispatcher has selector 0xc3662528, the function that recovers the signer and returns its permission
  for:
  - what
- id: window
  storage: '0xa8a22f42274bdd66b65abc8510fd808176f80cca'
  slot: 0
  is: '0x0000000000000000000000000000000000000000000000000000000000015180'
  says: the validity window is 86,400 seconds
  for:
  - what
- id: approve
  bytecode: '0xa8a22f42274bdd66b65abc8510fd808176f80cca'
  has: 6342053ac5
  says: the dispatcher has selector 0x42053ac5, an admin-only function that sets a hash's flag directly
  for:
  - action
  - justification
  - what
- id: approve-fn
  bytecode: '0xa8a22f42274bdd66b65abc8510fd808176f80cca'
  has: 6342053ac5
  says: admin-only function that sets a hash's approval flag is in the dispatcher
  for:
  - action
  - justification
- id: grant-fn
  bytecode: '0xa8a22f42274bdd66b65abc8510fd808176f80cca'
  has: 63e3b252d8
  says: admin-only function that sets an address's permission flags is in the dispatcher
  for:
  - action
- id: window-setter
  bytecode: '0xa8a22f42274bdd66b65abc8510fd808176f80cca'
  has: 638b8ff718
  says: admin-only setter of the slot-0 window is in the dispatcher
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-a8a22f42, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: severity: LOW, not CRITICAL; admins can approve hashes directly (0x42053ac5) and set permissions
    (0xe3b252d8), an update path; justification/title: ''nothing can change it'' and ''every authorisation'' are
    false; directly approved hashes still pass; action: should say an admin approves the needed hashes directly,
    or redeploy with gas forwarded (the card was edited after this answer)'
- who: reader-24, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified permission registry: its signature check gives ecrecover a constant 3,000 gas, so
    signatures fail under EIP-8151, but the hash approval set by admins (0x42053ac5) is answered before any recovery,
    and admins (presumed live) can also grant permissions (0xe3b252d8): the same act stays open, re-rated from MEDIUM
    to LOW PQ-14. The refuter''s objection (the author had CRITICAL, no action) is corrected; holds $0. Stays a
    candidate (bytecode only, admins unknown).'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Disassembly at the block: the code's only call is a STATICCALL to 0x01 with literal gas 0x0bb8 at 0x543, with no DELEGATECALL or upgrade path; node checks for selectors and window pass"
  claims: "a35fa4d0ecb9ad2b8a2b518537f009fb97a4c7d65cbf9c590246a19ef847d334"
related: []
---

## What happens

This unverified registry answers whether a signed message comes from an address it grants a permission to, within a 24-hour window. It gives the signature check a fixed 3,000 gas, so under the change every signature fails and the answer is no; only hashes an admin approved directly still pass.

## Evidence

- The [contract's code](https://etherscan.io/address/0xa8a22f42274bdd66b65abc8510fd808176f80cca#code) calls the signature precompile with a constant 3,000 gas and has no upgrade path.

## Reviewer notes

### Mechanism

Selector 0xc3662528 (hash, timestamp, signature) first returns the flag stored for the hash in mapping slot 2 (set by admin function 0x42053ac5). Otherwise it splits the 65-byte signature, normalises v, and STATICCALLs address 0x01 with literal gas 0x0bb8 (offset 0x540). If the call fails it returns false; else it returns byte 2 of the recovered address's entry in mapping slot 1, and requires block.timestamp minus the given timestamp to be within slot 0 (86,400 at the block). Admins (byte 0 of slot-1 entry) can set entries (0xe3b252d8), approve hashes (0x42053ac5) and set the window (0x8b8ff718). The code has no DELEGATECALL, no proxy slots and no setter for the gas. Second reading (refuter): the hash approval (0x42053ac5) is answered before any recovery, so admins, presumed live, keep the same act open: an update path, LOW.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: gas: the only call in the code is the STATICCALL to 0x01 with literal 3,000 gas; a failed call makes the check return false, not revert, so callers read every signature as unauthorised.
- Ruled out: upgrade: no DELEGATECALL, proxy slot or upgrade selector; the SELFDESTRUCT byte sits in the metadata, not in code.
- Ruled out: admin approval of single hashes (0x42053ac5) keeps answers possible for hashes an admin approves one by one, but no signature is recognised again; it is not a fix of the gas.

### Questions

- Who holds admin rights (byte 0 of a mapping slot-1 entry) and which contracts call 0xc3662528? The code emits no events, so only transaction history shows them; no call reached it in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
