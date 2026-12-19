---
id: signedzone-000056f7-rotate-signer-before-migrating
format: 2
title: OpenSea SignedZone refuses a co-signer whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its own account to real code; the controller can add another signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000056f7000000ece9003ca63978907a00ffd100'
  name: SignedZone
  code: verified
  code_url: https://etherscan.io/address/0x000056f7000000ece9003ca63978907a00ffd100#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new signer through the zone's controller before moving any signer's account to real code.
evidence_level: source
checks:
- id: s-signers
  source: '0x000056f7000000ece9003ca63978907a00ffd100'
  file: src/main/zones/signed-zone/signed-zone-sub-1/SignedZone.sol
  has: mapping(address => bool) private _signers;
  line: 39
  says: Signers are stored as plain addresses (ECDSA keys).
  for:
  - what
- id: s-controller
  source: '0x000056f7000000ece9003ca63978907a00ffd100'
  file: src/main/zones/signed-zone/signed-zone-sub-1/SignedZone.sol
  has: address private immutable _controller;
  line: 36
  says: The controller is immutable and set at deployment.
  for:
  - what
- id: rec
  source: '0x000056f7000000ece9003ca63978907a00ffd100'
  file: src/main/zones/signed-zone/signed-zone-sub-1/SignedZone.sol
  line: 347
  has: address recoveredSigner = _recoverSigner(digest, signature);
  says: the zone recovers the order's co-signer
  for:
  - evidence-1
  - justification
  - what
- id: active
  source: '0x000056f7000000ece9003ca63978907a00ffd100'
  file: src/main/zones/signed-zone/signed-zone-sub-1/SignedZone.sol
  lines:
  - 350
  - 352
  has: revert SignerNotActive(recoveredSigner, orderHash);
  says: a recovered address that is not an active signer is refused
  for:
  - evidence-1
  - justification
  - what
- id: upd
  source: '0x000056f7000000ece9003ca63978907a00ffd100'
  file: src/main/zones/signed-zone/signed-zone-sub-1/SignedZone.sol
  lines:
  - 516
  - 521
  has: 'active ? _addSigner(signer) : _removeSigner(signer);'
  says: _updateSigner adds or removes a signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: assert
  source: '0x000056f7000000ece9003ca63978907a00ffd100'
  file: src/main/zones/signed-zone/signed-zone-sub-1/SignedZone.sol
  lines:
  - 884
  - 890
  has: if iszero(eq(caller(), controller)) {
  says: only the controller may update signers
  for:
  - action
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-000056f7, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OpenSea SignedZone refuses a co-signer whose account takes real code. SignedZone lets Seaport
    fill a restricted order only when ECDSA recovers an active signer from the order''s co-signature. If that signer''s
    account takes real code, the orders it signs are refused; an EIP-7702 delegation keeps working. The zone''s
    controller adds and removes signers. Add a new signer through the zone''s controller before moving any signer''s
    account to real code. INFORMATIONAL PQ-17 (candidate), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

SignedZone lets Seaport fill a restricted order only when ECDSA recovers an active signer from the order's co-signature. If that signer's account takes real code, the orders it signs are refused; an EIP-7702 delegation keeps working. The zone's controller adds and removes signers.

## Evidence

- [SignedZone](https://etherscan.io/address/0x000056f7000000ece9003ca63978907a00ffd100#code) reverts SignerNotActive unless the recovered address is an active signer; only its controller changes signers.

## Reviewer notes

### Mechanism

validateOrder derives the EIP-712 digest of the signed order, recovers the co-signer (_recoverSigner, line 347) and reverts SignerNotActive unless _signers[recovered] is true (lines 350-352). _updateSigner (lines 516-521) adds or removes a signer and asserts the caller is the immutable controller set at deployment (line 79, 884-890). Under EIP-8151 a signer with real code no longer recovers, so its co-signatures fail; the controller can activate another signer first.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the zone compares the ECDSA recovery with its signer map only (lines 347-352).
- Ruled out: a gas row on this address: no replay of a transaction to it fails under EIP-8151 (separate row).
- Ruled out: quantum forgery of the signer key: the first-study card on this address.

### Questions

- Which address is the zone's controller (an immutable set to the deployer) and who controls it at the block: it needs the deployment transaction.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
