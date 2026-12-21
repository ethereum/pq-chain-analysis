---
id: contract-45cc82ca-oracle-signers
format: 2
title: Oracle's certified calls refuse signers whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a committee member's signing account takes real code; the committee can replace that
  member first.
category: migration-notice
pattern: PQ-17
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x45cc82ca1d2fae6021b29bba4046586cb3983df2'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0x45cc82ca1d2fae6021b29bba4046586cb3983df2#code
  proxy_of: null
  copies: 2
  family: '0xe05a03ac9ac0cef15272e3dd89bb1c6cb50319edcbf1e4d3a74490c779a6271f'
  upgradeable: null
  admin: null
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Replace a committee member, by an epoch change that updates the committee, before that member's signing
  account takes real code.
evidence_level: bytecode
checks:
- id: lib-slot
  storage: '0x45cc82ca1d2fae6021b29bba4046586cb3983df2'
  slot: '0x2'
  is: '0x00000000000000000000000049238826361cc369e23619c513cfc240a5d8cbd2'
  says: the oracle's storage slot 2 names the shared library 0x49238826
  for:
  - what
  - evidence-2
- id: dcall-sel
  bytecode: '0x45cc82ca1d2fae6021b29bba4046586cb3983df2'
  has: 63216f28a560e11b
  says: the oracle builds the library selector 0x42de514a for its delegatecall
  for:
  - what
  - evidence-2
- id: dcall-err
  bytecode: '0x45cc82ca1d2fae6021b29bba4046586cb3983df2'
  has: 536861726564206c6962726172792063616c6c206661696c65642e
  says: the oracle's code reverts with 'Shared library call failed.' when the library call fails
  for:
  - evidence-2
  - notes
- id: lib-sel
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: 6342de514a
  says: the library has the function 0x42de514a the oracle calls
  for:
  - what
  - evidence-1
- id: lib-ecrecover
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: 60019060a0016020604051602081039080840390855afa
  says: the library calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
  - evidence-1
  - justification
- id: lib-mismatch
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: 5369676e65722061646472657373206d69736d617463682e
  says: the library rejects a recovered address that is not the bound one
  for:
  - what
  - evidence-1
  - justification
- id: lib-binding
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: 4d697373696e67207369676e65722062696e64696e672e
  says: the library looks the signer up in a binding and rejects a signer with none
  for:
  - what
  - notes
- id: lib-no1271
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: 1626ba7e
  absent: true
  says: the library holds no ERC-1271 isValidSignature selector
  for:
  - what
  - evidence-1
- id: lib-no1271-shift
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: 0b135d3f
  absent: true
  says: the library does not build the isValidSignature selector by shifting either
  for:
  - what
  - evidence-1
- id: oracle-no1271
  bytecode: '0x45cc82ca1d2fae6021b29bba4046586cb3983df2'
  has: 1626ba7e
  absent: true
  says: the oracle's own code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: cert-entry
  selector: '0x45cc82ca1d2fae6021b29bba4046586cb3983df2'
  fn: ethCertifiedCall(((bytes32,bytes32,bytes32,address,bytes32,address,bytes32,uint32,bytes32),bool,uint32[],bytes[]),(address,address,string,string,bytes,uint8))
  says: the oracle has the certified-call entry 0xbe713fd2, which takes a certificate of signer ids and signatures
  for:
  - what
  - notes
- id: lyquor-tag
  bytecode: '0x45cc82ca1d2fae6021b29bba4046586cb3983df2'
  has: 6c7971756f725f73657175656e63655f6261636b656e64
  says: the oracle's code holds the string 'lyquor_sequence_backend', Lyquor's sequencer contract
  for:
  - what
- id: creator-slot
  storage: '0x45cc82ca1d2fae6021b29bba4046586cb3983df2'
  slot: '0x0'
  is: '0x00000000000000000000000082144e003d7c24e733f5ed77ed7dc6e1d38351e1'
  says: the oracle's slot 0 names its creator 0x82144e00
  for:
  - notes
- id: bartender-slot
  storage: '0x45cc82ca1d2fae6021b29bba4046586cb3983df2'
  slot: '0x1'
  is: '0x0000000000000000000000000655530698a27de0a7f7e1b1d3d84a30380a980e'
  says: the oracle's slot 1 names the node registry 0x06555306 that binds each node to its signing address
  for:
  - notes
- id: lib-registry
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: 63f37dfab5
  says: the library calls getEd25519Address(bytes32), the registry's lookup of a node's signing address
  for:
  - notes
- id: lib-config-update
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: 556e657870656374656420636f6e666967207570646174652e
  says: the library knows committee updates that come with an epoch change ('Unexpected config update.' outside
    one)
  for:
  - justification
  - action
- id: lib-config-event
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: ef8ecba6b51e81f3b598a6a008b6608165ff4b98ef81f56e287c2422f66196d1
  says: the library emits ConfigUpdate(bytes32,bytes32,((uint32,bytes32)[],uint16)) when it sets a new committee
  for:
  - justification
  - action
- id: no-committee
  logs: '0x45cc82ca1d2fae6021b29bba4046586cb3983df2'
  topic: '0xef8ecba6b51e81f3b598a6a008b6608165ff4b98ef81f56e287c2422f66196d1'
  from: 26469851
  count: 0
  says: the oracle emitted no ConfigUpdate from its creation to the block, so no committee has been set on it
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: parithosh:01a257b2-5531 (Claude)
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-034e1443-oracle-signers
---

## What happens

This unverified Lyquor oracle checks each certified call through a shared library that recovers every committee signature with ECDSA and compares it with the member's bound address, with no ERC-1271 path. A member whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [shared library](https://etherscan.io/address/0x49238826361cc369e23619c513cfc240a5d8cbd2#code) calls ecrecover and reverts with "Signer address mismatch."; it has no isValidSignature call.
- The [oracle](https://etherscan.io/address/0x45cc82ca1d2fae6021b29bba4046586cb3983df2#code) keeps that library in storage slot 2 and delegatecalls its function 0x42de514a.

## Reviewer notes

### Mechanism

The same code family as 0x034e144322baace2d4461f420e88d07e4d03c6ff (the same code), whose reviewed card (contract-034e1443-oracle-signers) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,590,000 and gave the card's result: those on the card's address of this address, the values it read from its contract (lib-slot, creator-slot, bartender-slot) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check created and what rests on it (evidence-3), because it gives FAIL: contract, 15,486 bytes.
- Left out with those parts: check created-next.

### History

- 2026-12-10: Written by script from the reviewed card of the same code (contract-034e1443-oracle-signers), by tools/copies.py; no reader has read this address.
