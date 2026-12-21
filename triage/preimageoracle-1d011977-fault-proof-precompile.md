---
id: preimageoracle-1d011977-fault-proof-precompile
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
  address: "0x1d01197713a1f398a6b7f6f834a33d288c9353da"
  name: "PreimageOracle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1d01197713a1f398a6b7f6f834a33d288c9353da#code
  proxy_of:
  copies: 4
  family: "0x4d91b8c43f7aa2b4d3ebb55c21958f78cc426a0167b6ae6d03daad55a41ec07d"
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
  code: "0x1d01197713a1f398a6b7f6f834a33d288c9353da"
  is: contract
  bytes: 14365
  says: "the address holds this much runtime code: a deployed contract, not an empty account"
  for: [what, evidence-1]
- id: loader
  selector: "0x1d01197713a1f398a6b7f6f834a33d288c9353da"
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

- The [verified source](https://etherscan.io/address/0x1d01197713a1f398a6b7f6f834a33d288c9353da#code) holds the loader that stores a precompile's answer.

## Reviewer notes

### Mechanism

`loadPrecompilePreimagePart` hashes the precompile address and the input into a type-6 key, static-calls the precompile named in the call with all remaining gas, and stores the status byte and the output as the preimage. A fault-proof program running on a chain that has migrated its accounts would ask for `ecrecover` this way; the on-chain step then reads the stored answer through `readPreimage`. The key holds no L1 account state, so after EIP-8151 the stored answer for a recovery of an address with real code on L1 is empty, while the L2 execution, which never saw that code, got the address. No dispute game reads from this copy at the block: the trace index holds no call to it at any block. Rated LOW because no dispute game reads this copy at the block; the carded findings rate the systems that do.

### Checks
- eth_getCode at block 26,650,000: 14,365 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x1d01197713a1f398a6b7f6f834a33d288c9353da: verified, name PreimageOracle
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- activity (txs_90d=0, last=None) given by the caller
- Found by the task #3541 scan: selector sweep (LPP-era 3-arg loader); the trace index (XATU, mainnet, to the scan block) holds no call to this address in the 90 days to block 26,650,000 and no call at any block.
- `tools/find.py` had no card for this address under any pattern when filed.
- eth_getCode at block 26,650,000 returned the same runtime code for all 4 addresses this card covers: 0x1d01197713a1f398a6b7f6f834a33d288c9353da and 0x613f36be58ba712b37474f4b82484d680d24ed20 0x86fea974f22bb28f8ab2c4ceb6a28cff8c0ba640 0x8c9adfb9a83e5b943007ea2fdee262aa40ffa73e.

### History
- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: judged from the task #3541 scan (bytecode, selector and trace reads above).
- 2026-12-18: grouped the 4 same-code copies into this card; the parent is the latest-deployed copy (every copy holds nothing and no dispute game calls any), per task #3541. The copies list is in the Checks section.

### Questions
- No dispute game reads this oracle at the block; if one is deployed against it, the impact becomes what the live PreimageOracle findings describe.
- Which team owns this copy is not established (no owner() or admin() answer, no project named in its verified source).
