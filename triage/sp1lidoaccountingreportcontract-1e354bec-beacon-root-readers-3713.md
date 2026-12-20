---
id: sp1lidoaccountingreportcontract-1e354bec-beacon-root-readers-3713
format: 2
title: Lido's zk accounting report accepts only proofs of today's validator format
status: candidate
severity: MEDIUM
justification: Reports stop at the fork; the pinned zk program merkleises the eight-field record and the vkey is immutable.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x1e354bec9e718a440d1cae75c47a58ac56c71430"
  name: "Sp1LidoAccountingReportContract"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1e354bec9e718a440d1cae75c47a58ac56c71430#code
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
action: Deploy a report contract pinned to a program for the nine-field record and repoint its consumers.
evidence_level: source
checks:
- id: beacon-roots
  source: '0x1e354bec9e718a440d1cae75c47a58ac56c71430'
  file: Sp1LidoAccountingReportContract.sol
  line: 10
  has: address public constant BEACON_ROOTS = 0x000F3df6D732807Ef1319fB7B8bB8522d0Beac02;
  says: the report is anchored to an EIP-4788 beacon block root
  for:
  - what
  - evidence-1
- id: vkey-immutable
  source: '0x1e354bec9e718a440d1cae75c47a58ac56c71430'
  file: Sp1LidoAccountingReportContract.sol
  line: 20
  has: bytes32 public immutable VKEY;
  says: the zk program the contract trusts is pinned at deployment and no function can change it
  for:
  - what
  - justification
- id: verify-proof
  source: '0x1e354bec9e718a440d1cae75c47a58ac56c71430'
  file: Sp1LidoAccountingReportContract.sol
  line: 165
  has: ISP1Verifier(VERIFIER).verifyProof(VKEY, publicValues, proof);
  says: a report is accepted only when the pinned program's proof verifies
  for:
  - what
  - evidence-2
- id: program-validator-record
  ref: https://github.com/lidofinance/sp1-lido-accounting-zk/blob/aeb0ad2d8094551ca163aa2cb6df130c8aa982bc/crates/shared/src/lib/eth_consensus_layer.rs
  says: the pinned program's Validator struct holds a 48-byte BLS key first and the withdrawal credentials second, hashed as today's record
  for:
  - what
  - evidence-3
- id: eip8530
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md
  says: the pq branch's beacon-chain spec at a pinned commit, where the Validator record has a 32-byte XMSS key, vrf_root and nine fields
  for:
  - evidence-3
- id: locator-checker
  call: '0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb'
  fn: oracleReportSanityChecker()(address)
  is: '0x147f8d3cf3004faf9bf94e88b54b6c06de507be9'
  says: Lido's locator names this oracle report sanity checker
  for:
  - notes
- id: second-opinion
  call: '0x147f8d3cf3004faf9bf94e88b54b6c06de507be9'
  fn: secondOpinionOracle()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the sanity checker reads no second-opinion oracle at the block
  for:
  - notes
sources:
- who: "skylenet:T-01a28edd-f170-7180-8b55-0f44ae7c15c9"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This contract stores Lido accounting reports only when an SP1 zk proof verifies against it. The pinned program proves the report from validator records in today's eight-field BLS format. Under EIP-8530 a record has nine fields with a 32-byte key, and the contract's verification key is immutable.

## Evidence

- The [contract](https://etherscan.io/address/0x1e354bec9e718a440d1cae75c47a58ac56c71430#code) anchors the report's slot to an EIP-4788 beacon block hash and accepts a report only after the pinned program's proof verifies.
- The [contract](https://etherscan.io/address/0x1e354bec9e718a440d1cae75c47a58ac56c71430#code) pins the program's verification key as immutable.
- The [program](https://github.com/lidofinance/sp1-lido-accounting-zk/blob/aeb0ad2d8094551ca163aa2cb6df130c8aa982bc/crates/shared/src/lib/eth_consensus_layer.rs) witnesses the beacon state's validators and re-merkleises the record, whose struct holds a 48-byte BLS key; under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#validator) the record has nine fields with a 32-byte XMSS key.

## Reviewer notes

### Mechanism

submitReportData (line 146) decodes the public values, checks the report's beacon_block_hash against the root EIP-4788 returns for the slot (_findBeaconBlockHash, line 10), and accepts the report only when ISP1Verifier(VERIFIER).verifyProof(VKEY, publicValues, proof) passes (line 165). VKEY is immutable (line 20): a new program means a new contract. The pinned program (lidofinance/sp1-lido-accounting-zk at aeb0ad2d, the repo head as of 2026-12-18) witnesses all validators of the beacon state, re-computes the validators root, and reads validator.pubkey, exit and activation epochs from a Validator struct whose pubkey is BlsPublicKey = FixedVector<u8, U48> (eth_consensus_layer.rs 67-82) — the eight-field BLS-era container, tree-hashed. Under the pq feature the container has nine fields with a 32-byte XMSS pubkey and vrf_root second, so the program's merkleisation stops matching the chain and no report can be proven; reports through this contract stop until a new contract with a new program is deployed and its consumers repoint. The contract holds no funds. What consumes its reports (the LIP-23 second-opinion flow) is named by the audit of the same codebase, not by on-chain evidence — an open question below. The same code is deployed at two other addresses with different code (13,961 and 3,773 bytes at block 26,660,000), so this address stands alone.

### Checks

- eth_getCode at block 26,660,000: 4,211 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,660,000: no answer
- Sourcify/Blockscout/Routescan for 0x1e354bec9e718a440d1cae75c47a58ac56c71430: verified, name Sp1LidoAccountingReportContract
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified source on Sourcify (exact match, verified 2025-12-14). eth_getCode at the block for 0x135d38482397c2e1050213f7f9290cdd9ad956bd (13,961 bytes) and 0xb8eec01dd985f64adffb1a12b970cfcfbab04bf1 (3,773 bytes): different code, not copies.
- Found from the beacon-roots code scan: the address was created at block 21,378,793. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### Questions

- Which contracts or processes consume this contract's reports today (the LIP-23 second-opinion oracle flow is documented in the repo and its audit, but no on-chain caller is established by a check)?
- In use? Lido's sanity checker reads no second-opinion oracle at the block. Settling it needs its replacement (address, setter or deployment) and no call since.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judgment written for issue #3713; the program's record format read at the repo's pinned commit.
- 2026-12-19: #3771: kept a candidate.
