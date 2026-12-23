---
id: grailsotcsignedzone-036b00de-rotate-signer-before-migrating
format: 2
title: Grails OTC zone stops authorizing trades if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the zone's signer key moves to real code; the owner can add a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x036b00de5a611700acc12f00f1f40000001f0000'
  name: GrailsOtcSignedZone
  code: verified
  code_url: https://etherscan.io/address/0x036b00de5a611700acc12f00f1f40000001f0000#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8635f269506685fdade85b3d6b975ac4a76e2c2d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 49
impact: liveness
action: Add a new signer and remove the old one with updateSigner before the signer key's account moves to real
  code.
evidence_level: source
checks:
- id: name
  source: '0x036b00de5a611700acc12f00f1f40000001f0000'
  file: src/GrailsOtcSignedZone.sol
  line: 87
  has: contract GrailsOtcSignedZone is ZoneInterface, SIP5Interface {
  says: the verified contract name
  for:
  - name
- id: seaport
  source: '0x036b00de5a611700acc12f00f1f40000001f0000'
  file: src/GrailsOtcSignedZone.sol
  line: 204
  has: if (msg.sender != SEAPORT) revert CallerNotSeaport();
  says: only Seaport calls authorizeOrder, for the orders that name this zone
  for:
  - what
  - whose
- id: recover
  source: '0x036b00de5a611700acc12f00f1f40000001f0000'
  file: src/GrailsOtcSignedZone.sol
  line: 244
  has: address recoveredSigner = ECDSA.recoverCalldata(digest, extraData[29:93]);
  says: the zone recovers the order's signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: active
  source: '0x036b00de5a611700acc12f00f1f40000001f0000'
  file: src/GrailsOtcSignedZone.sol
  line: 245
  has: if (!isActiveSigner[recoveredSigner]) revert SignerNotActive(recoveredSigner, orderHash);
  says: the recovered address must be an active signer
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  source: '0x036b00de5a611700acc12f00f1f40000001f0000'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 104
  - 108
  has: if returndatasize() { break }
  says: recoverCalldata reverts when the precompile returns nothing
  for:
  - what
- id: update
  source: '0x036b00de5a611700acc12f00f1f40000001f0000'
  file: src/GrailsOtcSignedZone.sol
  lines:
  - 182
  - 184
  has: function updateSigner(address signer, bool active) external onlyOwner {
  says: the owner adds or removes signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x036b00de5a611700acc12f00f1f40000001f0000'
  fn: owner()(address)
  is: '0x8635f269506685fdade85b3d6b975ac4a76e2c2d'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  nonce: '0x8635f269506685fdade85b3d6b975ac4a76e2c2d'
  is: 8
  says: the owner is an account that has sent transactions
  for:
  - action
- id: signers
  call: '0x036b00de5a611700acc12f00f1f40000001f0000'
  fn: getActiveSigners()(address[])
  is:
  - '0x607073e72740f4c41032e1fb0001874c653f2a4d'
  says: one active signer at the block
  for:
  - what
- id: isactive
  call: '0x036b00de5a611700acc12f00f1f40000001f0000'
  fn: isActiveSigner(address)(bool)
  args:
  - '0x607073e72740f4c41032e1fb0001874c653f2a4d'
  is: true
  says: the signer is active
  for:
  - what
- id: signercode
  code: '0x607073e72740f4c41032e1fb0001874c653f2a4d'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: trade
  tx: '0x66b6ca81e65237b942f28a2ba5ff0d7281f99e51d159c2e914469fe00a3ec885'
  to: '0x0000000000000068f116a894984e2db1123eb395'
  ok: true
  says: a user's Seaport trade, in November 2026, that names this zone
  for:
  - evidence-3
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-036b00de, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Grails OTC SignedZone: Seaport orders need the one active ECDSA signer; the live owner can updateSigner.
    In use. PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified SignedZone: one active ECDSA signer (no code), no 1271; the live owner can updateSigner; in use. PQ-17 INFORMATIONAL."
  claims: "59c2fe8fdea266444c65a6adfcca4ef9d179f56a08598385f316f546ed679529"
related: []
---

## What happens

Seaport asks this zone to authorize each order that names it; the zone accepts only an ECDSA signature from an active signer. It is in use, with one active signer. If that signer's account takes real code, every order fails until the owner adds a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [authorizeOrder](https://etherscan.io/address/0x036b00de5a611700acc12f00f1f40000001f0000#code) recovers the signature with ECDSA and reverts unless the signer is active.
- The [owner](https://etherscan.io/address/0x8635f269506685fdade85b3d6b975ac4a76e2c2d) can add or remove signers with updateSigner.
- A [trade](https://etherscan.io/tx/0x66b6ca81e65237b942f28a2ba5ff0d7281f99e51d159c2e914469fe00a3ec885) through Seaport that this zone authorized.

## Reviewer notes

### Mechanism

authorizeOrder (lines 199-249) is callable only by Seaport 1.6 (line 204). It parses the SIP-7 extraData, checks expiration, fulfiller and the received identifier, builds the EIP-712 digest and recovers the compact signature with solady ECDSA.recoverCalldata (line 244), which forwards all gas and reverts with InvalidSignature when the precompile returns nothing. The recovered address must be in isActiveSigner (line 245). updateSigner (lines 182-184, onlyOwner) adds or removes signers; transferOwnership moves the owner. At the block the owner is an EOA with nonce 8 and the only active signer, 0x6070...2a4d, is an EOA with no code (nonce 0, it signs off chain). The path is live: the signer is active and the zone authorized trades in November 2026.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: authorizeOrder has none (line 244-245).
- Ruled out: a fixed gas amount: recoverCalldata calls the precompile with gas() (solady ECDSA line 104).
- Ruled out: funds at stake in the zone: it holds nothing; traders' assets stay in their wallets, and offerers can still cancel their orders on Seaport.
- Ruled out: a route around the signature: no function of this zone calls Seaport, and validateOrder only clears transfer status.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
