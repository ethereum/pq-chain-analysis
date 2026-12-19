---
id: contract-dd356690-beacon-root-readers-3713
format: 2
title: Beacon verifier keys proofs by 48-byte BLS keys; proofs stop at the fork
status: candidate
severity: MEDIUM
justification: Proofs over a 48-byte-keyed record against the beacon root stop at the fork; the verifier is immutable.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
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
action: Redeploy the verifier for the nine-field record and its new keys, and repoint its callers.
evidence_level: bytecode
checks:
- id: sha256-sites
  bytecode: '0xdd356690270534b0dce6755d77bca554c9c54603'
  has: '6002602094fa'
  says: the runtime code holds two push-0x02-push-0x20-swap5-staticcall sites, sha256 over 64 bytes
  for:
  - what
  - evidence-1
- id: pubkey-leaf
  bytecode: '0xdd356690270534b0dce6755d77bca554c9c54603'
  has: '603014'
  says: a proof value is required to be 48 bytes, the BLS key length, before it is hashed
  for:
  - what
  - evidence-1
- id: beacon-roots-constant
  bytecode: '0xdd356690270534b0dce6755d77bca554c9c54603'
  has: '000f3df6d732807ef1319fb7b8bb8522d0beac02'
  says: the EIP-4788 beacon-roots address sits in the constant pool the code reads for its root call
  for:
  - what
  - evidence-2
- id: sha256-sites-2
  bytecode: '0xdd356690270534b0dce6755d77bca554c9c54603'
  has: '602094fa'
  says: the sha256 call shape recurs at a second site (the proof walk's pair hash)
  for:
  - notes
- id: eip8530
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields
  for:
  - evidence-3
sources:
- who: "skylenet:T-01a28edd-f170-7180-8b55-0f44ae7c15c9"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-cb5cac58-beacon-root-readers-3713
---

## What happens

A Vyper verifier that checks merkle proofs against the beacon block root it reads from EIP-4788, reverting with RootUnavailable when the root is missing. Its key leaf is sha256 over the 48-byte BLS key padded to 64 bytes. After EIP-8530 records have nine fields and a 32-byte key, so no proof passes.

## Evidence

- The [code](https://etherscan.io/address/0xdd356690270534b0dce6755d77bca554c9c54603#code) calls the sha256 precompile over 64-byte arguments, twice, and requires a proof value to be exactly 48 bytes first.
- The [code](https://etherscan.io/address/0xdd356690270534b0dce6755d77bca554c9c54603#code) holds the EIP-4788 beacon-roots address in its constant pool and reads the root for a timestamp.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) a validator holds a 32-byte XMSS key and a new second field, and every validator takes a new key at the fork.

## Reviewer notes

### Mechanism

The runtime code (Vyper 0.8-style, unverified) reads the beacon-roots address out of its own constant pool and staticcalls it with a timestamp, reverting with the RootUnavailable(uint64) error the decompiler resolves (heimdall's CustomError_b4fa963c) when no root is there. Two sha256 precompile call sites, the sequence 6002602094fa at bytes 591 and 5779 (both backed by checks below): one inside the proof walk that hashes sibling pairs, one that takes a value required to be exactly 48 bytes (PUSH1 0x30, EQ), loads it as two words and hashes the 64 padded bytes — sha256(key ++ bytes16(0)), the SSZ pubkey leaf. So the tree it verifies is keyed by a 48-byte BLS key under the EIP-4788 root: a validator proof. Seven public functions take merkle proofs as 32-byte-word arrays; the contract stores nothing (no SSTORE). Under the pq feature the record has nine fields and the key is a 32-byte XMSS key, so the 48-byte leaf and the tree it belongs to stop matching the chain. What its callers gate on it is not known from this scan — an open question below.

### Checks

- eth_getCode at block 26,660,000: 15,005 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0xdd356690270534b0dce6755d77bca554c9c54603: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Read the unverified code as bytecode with a disassembler and heimdall: the two sha256 sites, the 48-byte length check feeding the 64-byte hash, the constant-pool beacon-roots address, the RootUnavailable(uint64) revert, and no SSTORE.
- Found from the beacon-roots code scan: the address was created at block 26,465,005 by 0x1575d2cbbbdfb77687ecb7227015e3cb7e82334b. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### Questions

- Who calls this verifier, and what do they gate on it? The scan sees deployed code, not traces.
- Which record the proved tree is: the 48-byte key leaf and the beacon-root anchor are established; whether the tree also carries the withdrawal credentials (the pattern's eight-field shape) is not.
- Is this verifier in use? The evidence that would settle it: no contract references this address, and no call reaches it in the window to the block. Neither is read here.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judgment written for issue #3713.
- 2026-12-19: #3771: kept a candidate.
