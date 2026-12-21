---
id: preimageoracle-313554e2-fault-proof-precompile
format: 2
title: "PreimageOracle copy would feed a fault-proof game L1's empty recovery answers"
status: candidate
severity: LOW
justification: "No dispute game reads it today, so nothing can be taken; the loader would store a wrong answer once one does."
category: voided-by-migration
pattern: PQ-22
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x313554e2fddadea888e3073b1e5a95a7d1dfc80b"
  name: "PreimageOracle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x313554e2fddadea888e3073b1e5a95a7d1dfc80b#code
  proxy_of:
  copies: 7
  family: "0xdc6f12424230a1cdb98dcb6f105fc272ddabd33c633b2ae65cf20fe88e6b37c9"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 0
  last:
impact:
action: "Apply the same pre-8151 fix the live oracles need before any dispute game uses this copy."
evidence_level: source
checks:
- id: code
  code: "0x313554e2fddadea888e3073b1e5a95a7d1dfc80b"
  is: contract
  bytes: 14384
  says: "the address holds this much runtime code: a deployed contract, not an empty account"
  for: [what, evidence-1]
- id: loader
  selector: "0x313554e2fddadea888e3073b1e5a95a7d1dfc80b"
  fn: loadPrecompilePreimagePart(uint256,address,bytes)
  says: "the code has the function that loads a precompile's answer for a caller-chosen precompile"
  for: [what]
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This copy of OP's PreimageOracle stores a precompile's answer for a caller-chosen key, the answer a fault-proof game later reads. No dispute game reads from it at the block. After EIP-8151 a recovery of an account with real code on L1 stores an empty answer while the migrated chain got the address.

## Evidence

- The [verified source](https://etherscan.io/address/0x313554e2fddadea888e3073b1e5a95a7d1dfc80b#code) holds the loader that stores a precompile's answer.

## Reviewer notes

### Mechanism

`loadPrecompilePreimagePart` hashes the precompile address and the input into a type-6 key, static-calls the precompile named in the call with all remaining gas, and stores the status byte and the output as the preimage. A fault-proof program running on a chain that has migrated its accounts would ask for `ecrecover` this way; the on-chain step then reads the stored answer through `readPreimage`. The key holds no L1 account state, so after EIP-8151 the stored answer for a recovery of an address with real code on L1 is empty, while the L2 execution, which never saw that code, got the address. No dispute game reads from this copy at the block: the trace index holds no call to it at any block. Rated LOW because no dispute game reads this copy at the block; the carded findings rate the systems that do.

### Checks
- eth_getCode at block 26,650,000: 14,384 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x313554e2fddadea888e3073b1e5a95a7d1dfc80b: verified, name PreimageOracle
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- activity (txs_90d=0, last=None) given by the caller
- Found by the task #3541 scan: selector sweep (LPP-era 3-arg loader); the trace index (XATU, mainnet, to the scan block) holds no call to this address in the 90 days to block 26,650,000 and no call at any block.
- `tools/find.py` had no card for this address under any pattern when filed.
- eth_getCode at block 26,650,000 returned the same runtime code for all 7 addresses this card covers: 0x313554e2fddadea888e3073b1e5a95a7d1dfc80b and 0x044bc8386ab71e20407920bb46de95e9610443e2 0x2534d53ed795a100858253d729f853a8fe4d1aad 0x4a7bd533be022e7a2911c3c61e7e11e7a32ee77d 0x87fb95bf867864ebed609f6ad414b027bc112af4 0xb34663e50fbc2da07b9c5c2dbd0e19cecbd5851d 0xd8f66efec53cea76c597827ba5bf3f68d29f2fa8.

### History
- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: judged from the task #3541 scan (bytecode, selector and trace reads above).
- 2026-12-18: grouped the 7 same-code copies into this card; the parent is the latest-deployed copy (every copy holds nothing and no dispute game calls any), per task #3541. The copies list is in the Checks section.

### Questions
- No dispute game reads this oracle at the block; if one is deployed against it, the impact becomes what the live PreimageOracle findings describe.
- Which team owns this copy is not established (no owner() or admin() answer, no project named in its verified source).
