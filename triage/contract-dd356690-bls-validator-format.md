---
id: contract-dd356690-bls-validator-format
format: 2
title: "Unverified verifier rejects validator container proofs after the fork"
status: candidate
severity: MEDIUM
justification: "No update path: it checks an eight-field record with a 48-byte key; the fork makes it nine fields with an XMSS key."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-24
block: 26703000
contract:
  address: "0xdd356690270534b0dce6755d77bca554c9c54603"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xdd356690270534b0dce6755d77bca554c9c54603#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a verifier for the nine-field validator record and the 32-byte XMSS key before the fork."
evidence_level: bytecode
checks:
- id: "beacon-root"
  bytecode: "0xdd356690270534b0dce6755d77bca554c9c54603"
  has: "0f3df6d732807ef1319fb7b8bb8522d0beac02"
  says: "the runtime code embeds the EIP-4788 beacon roots address"
  for:
  - what
  - evidence-2
- id: "verify-eight"
  bytecode: "0xdd356690270534b0dce6755d77bca554c9c54603"
  has: "63042ed7e9"
  says: "the dispatcher exposes a verifier function taking eight static arguments and a proof array"
  for:
  - what
- id: "verify-arrays"
  bytecode: "0xdd356690270534b0dce6755d77bca554c9c54603"
  has: "6312486b8d"
  says: "the dispatcher exposes a second verifier function with proof arrays"
  for:
  - what
  - evidence-1
- id: "len-48"
  bytecode: "0xdd356690270534b0dce6755d77bca554c9c54603"
  has: "603014"
  says: "the verifier requires a 48-byte public key"
  for:
  - what
  - evidence-1
- id: "sha256"
  bytecode: "0xdd356690270534b0dce6755d77bca554c9c54603"
  has: "5a816040816002602094fa"
  says: "the verifier hashes validator fields with the SHA-256 precompile"
  for:
  - what
  - evidence-1
- id: "single-call"
  tx: "0x7f949f53417c31737c5cf0ba524153f8ead9e6a608dbf1d7c6dec9e9faa38316"
  to: "0xdd356690270534b0dce6755d77bca554c9c54603"
  ok: true
  says: "the deployer called the contract once successfully"
  for:
  - notes
- id: "eip8530"
  ref: "https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator"
  says: "the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields"
  for:
  - evidence-3

sources:
- who: "skylenet:T-01a2aa51-4d14-77f4-b96d-ad6528d6bec9, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This unverified verifier rebuilds a validator record from eight fields and checks its Merkle proof against an EIP-4788 beacon block root. The public key is checked as a 48-byte BLS key. EIP-8530 makes the record nine fields with a 32-byte XMSS key, so no proof verifies.

## Evidence

- The [verifier](https://etherscan.io/address/0xdd356690270534b0dce6755d77bca554c9c54603#code) checks a 48-byte public key and hashes validator fields with SHA-256.
- The [verifier](https://etherscan.io/address/0xdd356690270534b0dce6755d77bca554c9c54603#code) embeds the EIP-4788 beacon roots address and reads the beacon block root.
- Under [EIP-8530](https://github.com/ethereum/EIPs/blob/94433ac718cc93de3a0cc1ce674c019ccd4d1d5f/EIPS/eip-8530.md) a validator holds a 32-byte XMSS key and a new second field, and every key changes.

## Reviewer notes

### Mechanism

The source is unverified. The runtime code embeds the EIP-4788 beacon roots address in its data section (offset 0x3a60) and staticcalls it. Its dispatcher exposes 0x042ed7e9 (eight static arguments and one proof array) and 0x12486b8d (eight static arguments, an address, and two proof arrays); both reach code that checks a 48-byte public key (offset 0x221: PUSH1 0x30, EQ), hashes it padded to 64 bytes with the SHA-256 precompile (offsets 0x229-0x254), and walks a Merkle proof. The deployer called it once at block 26,465,012 with selector 0x12486b8d and a large proof payload; it returned a 20-byte address and an index (0xfcb19e6a..., 0xefa309). A sibling at 0xcb5cac58 shares selectors and was created and first called before block 26,439,000. The contract is not a proxy, has no admin and holds 0. With no update path and nothing locked, the rating is MEDIUM.

### Checks

- eth_getCode at block 26,703,000: 15,005 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgrade selector
- owner() and admin() at block 26,703,000: no answer
- Sourcify, Blockscout and Routescan for 0xdd356690270534b0dce6755d77bca554c9c54603: not verified
- value at block 26,703,000: 0.00 ETH + 0 priced tokens = $0
- Bytecode read with cast disassemble; created at block 26,465,005 by 0x1575d2cbbbdfb77687ecb7227015e3cb7e82334b. XATU traces show one call, from its deployer at block 26,465,012.
- Found from the scan of creations in blocks 26,439,000 to 26,703,337 for code that pushes the beacon-roots address and checks a 48-byte key. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360.

### Questions

- The source is unverified; what do the two verifier functions return, and who calls them besides the deployer's test?

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26703000.
- 2026-12-25: judgment written for issue #5215.
