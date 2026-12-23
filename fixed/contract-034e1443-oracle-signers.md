---
id: contract-034e1443-oracle-signers
format: 2
title: Oracle's certified calls refuse signers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a committee member's signing account takes real code; the committee can replace that member first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x034e144322baace2d4461f420e88d07e4d03c6ff"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x034e144322baace2d4461f420e88d07e4d03c6ff#code
  proxy_of:
  copies: 2
  family: "0xe05a03ac9ac0cef15272e3dd89bb1c6cb50319edcbf1e4d3a74490c779a6271f"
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
action: Replace a committee member, by an epoch change that updates the committee, before that member's signing account takes real code.
evidence_level: bytecode
checks:
- id: lib-slot
  storage: '0x034e144322baace2d4461f420e88d07e4d03c6ff'
  slot: '0x2'
  is: '0x00000000000000000000000049238826361cc369e23619c513cfc240a5d8cbd2'
  says: the oracle's storage slot 2 names the shared library 0x49238826
  for:
  - what
  - evidence-2
- id: dcall-sel
  bytecode: '0x034e144322baace2d4461f420e88d07e4d03c6ff'
  has: 63216f28a560e11b
  says: the oracle builds the library selector 0x42de514a for its delegatecall
  for:
  - what
  - evidence-2
- id: dcall-err
  bytecode: '0x034e144322baace2d4461f420e88d07e4d03c6ff'
  has: '536861726564206c6962726172792063616c6c206661696c65642e'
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
  has: '5369676e65722061646472657373206d69736d617463682e'
  says: the library rejects a recovered address that is not the bound one
  for:
  - what
  - evidence-1
  - justification
- id: lib-binding
  bytecode: '0x49238826361cc369e23619c513cfc240a5d8cbd2'
  has: '4d697373696e67207369676e65722062696e64696e672e'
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
  bytecode: '0x034e144322baace2d4461f420e88d07e4d03c6ff'
  has: 1626ba7e
  absent: true
  says: the oracle's own code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: cert-entry
  selector: '0x034e144322baace2d4461f420e88d07e4d03c6ff'
  fn: ethCertifiedCall(((bytes32,bytes32,bytes32,address,bytes32,address,bytes32,uint32,bytes32),bool,uint32[],bytes[]),(address,address,string,string,bytes,uint8))
  says: the oracle has the certified-call entry 0xbe713fd2, which takes a certificate of signer ids and signatures
  for:
  - what
  - notes
- id: lyquor-tag
  bytecode: '0x034e144322baace2d4461f420e88d07e4d03c6ff'
  has: 6c7971756f725f73657175656e63655f6261636b656e64
  says: the oracle's code holds the string 'lyquor_sequence_backend', Lyquor's sequencer contract
  for:
  - what
- id: creator-slot
  storage: '0x034e144322baace2d4461f420e88d07e4d03c6ff'
  slot: '0x0'
  is: '0x00000000000000000000000082144e003d7c24e733f5ed77ed7dc6e1d38351e1'
  says: the oracle's slot 0 names its creator 0x82144e00
  for:
  - notes
- id: bartender-slot
  storage: '0x034e144322baace2d4461f420e88d07e4d03c6ff'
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
  says: the library knows committee updates that come with an epoch change ('Unexpected config update.' outside one)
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
  - evidence-3
- id: created
  code: '0x034e144322baace2d4461f420e88d07e4d03c6ff'
  at: 26469850
  is: empty
  says: the oracle had no code at block 26,469,850
  for:
  - evidence-3
- id: created-next
  code: '0x034e144322baace2d4461f420e88d07e4d03c6ff'
  at: 26469851
  is: contract
  says: the oracle has code from block 26,469,851, so the log range below covers its whole life
  for:
  - evidence-3
- id: no-committee
  logs: '0x034e144322baace2d4461f420e88d07e4d03c6ff'
  topic: '0xef8ecba6b51e81f3b598a6a008b6608165ff4b98ef81f56e287c2422f66196d1'
  from: 26469851
  count: 0
  says: the oracle emitted no ConfigUpdate from its creation to the block, so no committee has been set on it
  for:
  - evidence-3
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "parithosh:01a257b2-5531 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25ef2-d7c3-70ab-9192-3810248cccaa, Z.ai GLM"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: claims settled by node checks: library ecrecovers against the bound address with no 1626ba7e, committee replaceable by epoch ConfigUpdate, none emitted by block 26590000"
  claims: "382dfe8245e77e6658c7166ba7aa8f08a51841aaeda1e256f365d7f253af1293"
- who: "CPerezz:01a257fe, Claude (reviewer agent), family and copies stated"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the library recovers committee signers by ecrecover against bound addresses with no isValidSignature, and ConfigUpdate gives a rotation path; PQ-17 notice fits."
  claims: "d5df183d52979a340926842fd0e2a427e86a04f0cec6f8976de7ad13ef24f2fc"
related: []
---

## What happens

This unverified Lyquor oracle checks each certified call through a shared library that recovers every committee signature with ECDSA and compares it with the member's bound address, with no ERC-1271 path. A member whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- The [shared library](https://etherscan.io/address/0x49238826361cc369e23619c513cfc240a5d8cbd2#code) calls ecrecover and reverts with "Signer address mismatch."; it has no isValidSignature call.
- The [oracle](https://etherscan.io/address/0x034e144322baace2d4461f420e88d07e4d03c6ff#code) keeps that library in storage slot 2 and delegatecalls its function 0x42de514a.
- No committee has been set on the [oracle](https://etherscan.io/address/0x034e144322baace2d4461f420e88d07e4d03c6ff#events) yet: it has emitted no committee update since it was created.

## Reviewer notes

### Mechanism

The oracle (15,486 bytes, unverified) is a Lyquor sequencer contract. Its storage matches the public template in lyquor-labs/toolchain (eth/src/template.sol at b9ca56f2c539127bbc684ec2f7b4f4a43bccee19, a different version from the deployed one: its library entry has another selector): creator 0x82144e00 in slot 0, the node registry 0x06555306 in slot 1, the library in slot 2. The certified-call entry 0xbe713fd2, ethCertifiedCall(OracleCert, CallParams), delegatecalls the library's 0x42de514a. The library (9,913 bytes, unverified; Oracle in eth/src/lib/oracle.sol) checks that at least the threshold of committee members signed, each by ecrecover against the member's address; that address comes from the registry's getEd25519Address(nodeID) ("Missing signer binding.") when a committee is set. Neither contract calls isValidSignature, so under EIP-8151 a member whose account has real code is not recovered; once fewer than the threshold can sign, certified calls revert. The committee changes only through an epoch-advance certified call signed by the current committee, which writes the new committee and emits ConfigUpdate; that is the member's way out before migrating. No ConfigUpdate has been emitted, so no committee is set at the block and no member is bound yet. The oracle holds nothing; a certified call forwards an approved call to the target its certificate names. 0x45cc82ca1d2fae6021b29bba4046586cb3983df2 (row 158 of #1042) runs the same runtime code and names the same library in slot 2.

### Checks

- eth_getCode at block 26,590,000: 15,486 bytes; created in block 26,469,851
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone; owner() and admin(): no answer
- Sourcify/Blockscout: neither address verified
- value at block 26,590,000: $0
- Selectors in the oracle match the template: 0xbe713fd2 ethCertifiedCall, 0xeddfc069 __lyquor_submit_certified_calls, 0x28d7d027 __lyquor_switch_contract; the Slot event topic is in its code. The library holds the ConfigUpdate topic and getEd25519Address (0xf37dfab5).
- The oracle has no ecrecover call of its own.
- ConfigUpdate logs from the oracle, blocks 26,469,851 to 26,590,000: none.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #1042, rows 157 and 158).
- 2026-12-10: committee and rotation read from bytecode, storage and logs against the public template; confirmed INFORMATIONAL by skylenet:T-01a25ef2-d7c3-70ab-9192-3810248cccaa (task #1088).
- 2026-12-10: states its family (the oracle's code hash) and two copies: 0x45cc82ca1d2fae6021b29bba4046586cb3983df2 runs the same code with the same library, creator and registry in slots 0 to 2 at block 26,590,000; its copy card is written by tools/copies.py.
