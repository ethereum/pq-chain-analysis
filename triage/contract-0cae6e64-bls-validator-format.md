---
id: contract-0cae6e64-bls-validator-format
format: 2
title: "Unverified helper rejects validator public-key proofs after the fork"
status: candidate
severity: MEDIUM
justification: "No update path: it hashes a 48-byte BLS public-key leaf; after the fork the leaf is a 32-byte XMSS key."
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-24
block: 26703000
contract:
  address: "0x0cae6e6401fc490437899f67918d569c139f6787"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0cae6e6401fc490437899f67918d569c139f6787#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a helper that hashes the 32-byte XMSS public key leaf for proofs against post-fork beacon block roots."
evidence_level: bytecode
checks:
- id: "beacon-root"
  bytecode: "0x0cae6e6401fc490437899f67918d569c139f6787"
  has: "0f3df6d732807ef1319fb7b8bb8522d0beac02"
  says: "the runtime code embeds the EIP-4788 beacon roots address"
  for:
  - what
  - evidence-2
- id: "get-root"
  selector: "0x0cae6e6401fc490437899f67918d569c139f6787"
  fn: "getBeaconRoot(uint256)"
  says: "the contract has a function that reads a beacon block root"
  for:
  - what
  - evidence-2
- id: "pubkey-proof"
  bytecode: "0x0cae6e6401fc490437899f67918d569c139f6787"
  has: "63708eb5c9"
  says: "the dispatcher exposes a second function that takes a public key and a Merkle proof"
  for:
  - what
  - evidence-1
- id: "len-48"
  bytecode: "0x0cae6e6401fc490437899f67918d569c139f6787"
  has: "6030855114"
  says: "the function requires a 48-byte public key"
  for:
  - what
  - evidence-1
- id: "sha256"
  bytecode: "0x0cae6e6401fc490437899f67918d569c139f6787"
  has: "602060405180830381855afa"
  says: "it hashes the padded key with the SHA-256 precompile"
  for:
  - what
  - evidence-1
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

This unverified helper reads EIP-4788 beacon block roots and checks a Merkle proof for a 48-byte validator public key: it pads the key to 64 bytes, hashes it with SHA-256 and walks the proof to the root. EIP-8530 makes the public key a 32-byte XMSS value, so leaf and length check fail.

## Evidence

- The [helper](https://etherscan.io/address/0x0cae6e6401fc490437899f67918d569c139f6787#code) hashes a 48-byte public key with SHA-256 and checks its Merkle proof against a supplied root.
- The [helper](https://etherscan.io/address/0x0cae6e6401fc490437899f67918d569c139f6787#code) reads the beacon block root from the EIP-4788 contract.
- Under [EIP-8530](https://github.com/ethereum/EIPs/blob/94433ac718cc93de3a0cc1ce674c019ccd4d1d5f/EIPS/eip-8530.md) a validator's public key is a 32-byte XMSS key, not a 48-byte BLS key.

## Reviewer notes

### Mechanism

The source is unverified; the runtime code has two functions. getBeaconRoot(uint256) (selector 0x661a052f) staticcalls the EIP-4788 beacon roots address at offset 0xbf and returns its root. The second function (selector 0x708eb5c9) checks that the supplied public key is 48 bytes (offset 0x196: PUSH1 0x30, DUP6, MLOAD, EQ), hashes the key padded to 64 bytes with the SHA-256 precompile (offsets 0x1db-0x22a), then walks the supplied proof with the bits of a gindex and compares the result with a supplied root (offsets 0x235-0x367). This is the sha256(pubkey ++ bytes16(0)) validator-key leaf in today's 48-byte BLS format. Under EIP-8530 a validator's public key is a 32-byte XMSS key and its leaf is the key itself, so a 48-byte key proof no longer matches. The contract is not a proxy, has no storage writes or admin, and holds 0. XATU traces show no call to it or to its companion 0x0e2ef586, a generic Merkle-proof helper the same deployer created four minutes earlier. Because the code cannot be updated and the helper holds nothing, the rating is MEDIUM.

### Checks

- eth_getCode at block 26,703,000: 2,427 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgrade selector
- owner() and admin() at block 26,703,000: no answer
- Sourcify, Blockscout and Routescan for 0x0cae6e6401fc490437899f67918d569c139f6787: not verified
- value at block 26,703,000: 0.00 ETH + 0 priced tokens = $0
- Bytecode read with cast disassemble; created at block 26,443,140 by 0x728a5a91c80eb85c25bd337207d0ce86c6ec7d5b. XATU traces show no call to it.
- Found from the scan of creations in blocks 26,439,000 to 26,703,337 for code that pushes the beacon-roots address and checks a 48-byte key. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360.

### Questions

- The source is unverified; which contract, if any, calls this helper, and what does it use the verified public key for?

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26703000.
- 2026-12-25: judgment written for issue #5215.
