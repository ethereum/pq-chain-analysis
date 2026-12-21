---
id: contract-0118a5e7-fault-proof-precompile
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
  address: "0x0118a5e71767ee054304465ef251271930f979dc"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0118a5e71767ee054304465ef251271930f979dc#code
  proxy_of:
  copies: 6
  family: "0x110a8dc52005fb9a99a2d0dc01418f45e231753b416894e9058ee288df0f3f7b"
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
evidence_level: bytecode
checks:
- id: code
  code: "0x0118a5e71767ee054304465ef251271930f979dc"
  is: contract
  bytes: 14651
  says: "the address holds this much runtime code: a deployed contract, not an empty account"
  for: [what, evidence-1]
- id: loader
  selector: "0x0118a5e71767ee054304465ef251271930f979dc"
  fn: loadPrecompilePreimagePart(uint256,address,uint64,bytes)
  says: "the code has the function that loads a precompile's answer for a caller-chosen precompile"
  for: [what]
- id: site
  bytecode: "0x0118a5e71767ee054304465ef251271930f979dc"
  has: "63dd629f866000526004601cfd5b6000808783601c018c5afa"
  says: "the code holds the compiled loader call-site: the static call and its stored answer"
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

- The [bytecode on Etherscan](https://etherscan.io/address/0x0118a5e71767ee054304465ef251271930f979dc#code) holds the `loadPrecompilePreimagePart(uint256,address,uint64,bytes)` selector.

## Reviewer notes

### Mechanism

`loadPrecompilePreimagePart` hashes the precompile address, the required gas and the input into a type-6 key, static-calls the precompile named in the call with the gas the caller names, and stores the status byte and the output as the preimage. A fault-proof program running on a chain that has migrated its accounts would ask for `ecrecover` this way; the on-chain step then reads the stored answer. The key holds no L1 account state, so after EIP-8151 the stored answer for a recovery of an address with real code on L1 is empty, while the L2 execution, which never saw that code, got the address. No dispute game reads from this copy at the block: the trace index holds no call to it in the 90 days to the block. Rated LOW because no dispute game reads this copy at the block; the carded findings rate the systems that do.

### Checks
- eth_getCode at block 26,650,000: 14,651 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan for 0x0118a5e71767ee054304465ef251271930f979dc: not verified
- value at block 26,650,000: 0.00 ETH + 0 priced tokens = $0
- activity (txs_90d=0, last=None) given by the caller
- Found by the task #3541 scan: loader-signature scan (4-arg loader); the trace index (XATU, mainnet, to the scan block) holds no call to this address in the 90 days to block 26,650,000.
- `tools/find.py` had no card for this address under any pattern when filed.
- eth_getCode at block 26,650,000 returned the same runtime code for all 6 addresses this card covers: 0x0118a5e71767ee054304465ef251271930f979dc and 0x16303ce35705045bbaca9ff58e13a7e1e872ed8e 0x181360339b871115e798d861812134d562401830 0x1f586cefac3c7e7d5db6b084c058d8b0d348d15a 0x902f24983d9c8423e753a9491d93d4f61ae477ff 0xe936ef37b891a0b06e5f7e6a1ba0d36f1a535ac4.

### History
- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: judged from the task #3541 scan (bytecode, selector and trace reads above).
- 2026-12-18: grouped the 6 same-code copies into this card; the parent is the latest-deployed copy (every copy holds nothing and no dispute game calls any), per task #3541. The copies list is in the Checks section.

### Questions
- No dispute game reads this oracle at the block; if one is deployed against it, the impact becomes what the live PreimageOracle findings describe.
- Which team owns this copy is not established (no owner() or admin() answer, no project named in its verified source).
