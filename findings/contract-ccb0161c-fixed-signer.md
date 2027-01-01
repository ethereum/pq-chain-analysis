---
id: contract-ccb0161c-fixed-signer
format: 2
title: Digital-will contract stops if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: A signed message must recover to the constant signer; if that account takes real code, the signed
  path reverts.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccb0161cbe20f6f35c8f86be58c07e3af464be4e'
  code: bytecode
  code_url: https://etherscan.io/address/0xccb0161cbe20f6f35c8f86be58c07e3af464be4e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x550773f298fded56a51814871b7c142a17769166'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer account free of real code, or deploy a new contract with a new signer, before the signer
  migrates.
evidence_level: bytecode
checks:
- id: code
  code: '0xccb0161cbe20f6f35c8f86be58c07e3af464be4e'
  is: contract
  bytes: 9842
  says: the contract code is present
  for:
  - notes
- id: constant
  bytecode: '0xccb0161cbe20f6f35c8f86be58c07e3af464be4e'
  has: 55c8972df5453bf474a09bba0e6f5789c8ed61a7
  says: the runtime code embeds signer 0x55c8972d
  for:
  - evidence-1
  - justification
  - what
- id: dispatcher
  bytecode: '0xccb0161cbe20f6f35c8f86be58c07e3af464be4e'
  has: 63e86bb14d14
  says: the dispatcher accepts selector 0xe86bb14d
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xccb0161cbe20f6f35c8f86be58c07e3af464be4e'
  has: 60015afa15
  says: the code calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: getter
  call: '0xccb0161cbe20f6f35c8f86be58c07e3af464be4e'
  data: '0x907b30bf'
  is: '0x00000000000000000000000055c8972df5453bf474a09bba0e6f5789c8ed61a7'
  says: the raw getter 0x907b30bf returns 0x55c8972d
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x55c8972df5453bf474a09bba0e6f5789c8ed61a7'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
- id: paused
  call: '0xccb0161cbe20f6f35c8f86be58c07e3af464be4e'
  fn: contractPaused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: no-setter
  selector: '0xccb0161cbe20f6f35c8f86be58c07e3af464be4e'
  fn: setSigner(address)
  absent: true
  says: the contract has no setSigner function
  for:
  - action
  - evidence-2
- id: no-upgrade
  selector: '0xccb0161cbe20f6f35c8f86be58c07e3af464be4e'
  fn: upgradeTo(address)
  absent: true
  says: the contract has no upgradeTo function
  for:
  - evidence-2
  - upgradeable
- id: no-1271
  selector: '0xccb0161cbe20f6f35c8f86be58c07e3af464be4e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xccb0161cbe20f6f35c8f86be58c07e3af464be4e'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ccb0161c, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-175, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified digital-will contract 0xccb0161cbe20f6f35c8f86be58c07e3af464be4e, 9842 bytes, not a proxy
    and not upgradeable. Its runtime code embeds signer 0x55c8972d as a PUSH20 constant; selector 0xe86bb14d is
    in the dispatcher and its handler calls ecrecover and compares the recovered address with that constant. The
    raw getter 0x907b30bf returns 0x55c8972d; contractPaused() is false at the block; no setSigner, upgradeTo or
    ERC-1271 selector exists. The signer is an EOA with nonce 0 and no code; the contract holds 0 ETH. PQ-17 INFORMATIONAL
    migration notice, unfixed: third-party: users submit the operator signature, the signer is fixed in code, and
    users cannot make it vouch. Impact liveness: the signed path reverts. Refuter r-ccb0161c agreed with no objection;
    no correction. Draft written by the reader session (subagent quota unavailable).'
- who: "reader-175"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks confirm constant signer 0x55c8972d, selector 0xe86bb14d with ecrecover, getter return, no setter/upgrade/ERC-1271; PQ-17 unfixed third-party fits."
  claims: "5ecd7e51569d5203f7d0ee3078b8897efdec12ee7412c47d67c1873e78ad48aa"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer is a constant in the code next to the ecrecover call and the getter returns it; no setter, proxy or ERC-1271 path; the contract isn't paused."
  claims: "0ddcad8fdb647e7cc17f553c24e5e81b7ec6ab5b1d0def05f4d8e3d67a190951"
related: []
---

## What happens

This contract checks a signed message with selector 0xe86bb14d and requires ecrecover to return the fixed address 0x55c8972d, embedded in its code. If that signer takes real code, recovery returns nothing and the signed path reverts; users submit the signature and cannot make the signer vouch.

## Evidence

- [The contract](https://etherscan.io/address/0xccb0161cbe20f6f35c8f86be58c07e3af464be4e#code) embeds signer 0x55c8972d and recovers the signed message with ecrecover in selector 0xe86bb14d.
- [The contract](https://etherscan.io/address/0xccb0161cbe20f6f35c8f86be58c07e3af464be4e#code) returns 0x55c8972d from 0x907b30bf and has no signer setter, upgrade or ERC-1271 path.

## Reviewer notes

### Mechanism

The runtime code at 0xccb0161cbe20f6f35c8f86be58c07e3af464be4e is 9842 bytes. It embeds 0x55c8972d as a PUSH20 constant and its dispatcher accepts selector 0xe86bb14d (PUSH4/EQ); the signed handler calls the ecrecover precompile and compares the recovered address with that constant. The raw getter 0x907b30bf returns 0x55c8972d. No signer setter, upgradeTo or ERC-1271 selector exists, and contractPaused() is false at the block. The signer is an EOA with nonce 0 and no code; the contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the code has no isValidSignature selector and calls ecrecover directly.
- Ruled out: A signer setter: the signer is embedded in the runtime code as a PUSH20 constant; setSigner and upgradeTo are absent.
- Ruled out: A closed path: contractPaused() is false and the signed selector is in the dispatcher.
- Ruled out: Locked funds: the contract holds no ETH or priced tokens.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
