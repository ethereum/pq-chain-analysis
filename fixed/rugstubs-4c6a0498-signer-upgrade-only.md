---
id: rugstubs-4c6a0498-signer-upgrade-only
format: 2
title: Rug Stubs mint refuses buyers if Fair.xyz's signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; an upgrade replaces the key, and buyers cannot
  vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4c6a04989eece4f0082f202d12749d06899a224d'
  name: RugStubs
  project: fair-xyz
  code: verified
  code_url: https://etherscan.io/address/0xbcf7c21f35d2dc68271b9e61ce59f7b6fd17c57b#code
  proxy_of: '0xbcf7c21f35d2dc68271b9e61ce59f7b6fd17c57b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1075266c86cd9b1b021af63e09102af3d2dcbdb7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: "Keep the signer's account free of real code; else first upgrade to a new key, or call releaseSignature, which opens the mint to anyone."
evidence_level: source
checks:
- id: signer
  source: '0xbcf7c21f35d2dc68271b9e61ce59f7b6fd17c57b'
  file: RugStubs.sol
  lines:
  - 84
  - 85
  has: '0x7A6F5866f97034Bb7153829bdAaC1FFCb8Facb71'
  says: the signer address is a constant in the implementation code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-comment
  source: '0xbcf7c21f35d2dc68271b9e61ce59f7b6fd17c57b'
  file: RugStubs.sol
  line: 83
  has: Fair.xyz address required for verifying signatures
  says: the source names the signer as Fair.xyz's address
  for:
  - action
- id: mint-check
  source: '0xbcf7c21f35d2dc68271b9e61ce59f7b6fd17c57b'
  file: RugStubs.sol
  lines:
  - 604
  - 615
  has: if (messageHash.recover(signature) != FairxyzSignerAddress)
  says: mint recovers the signature and reverts unless it is the constant signer, while the signature is not released
  for:
  - evidence-1
  - justification
  - what
- id: mint-open
  source: '0xbcf7c21f35d2dc68271b9e61ce59f7b6fd17c57b'
  file: RugStubs.sol
  lines:
  - 577
  - 583
  has: ) external payable {
  says: 'mint is external payable with no caller check in its signature: the buyer sends it'
  for:
  - justification
  - what
- id: released
  call: '0x4c6a04989eece4f0082f202d12749d06899a224d'
  fn: signatureReleased()(bool)
  is: false
  says: the signature check is in force at the block
  for:
  - what
- id: ecdsa-zero
  source: '0xbcf7c21f35d2dc68271b9e61ce59f7b6fd17c57b'
  file: ECDSAUpgradeable.sol
  lines:
  - 152
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0xbcf7c21f35d2dc68271b9e61ce59f7b6fd17c57b'
  file: ECDSAUpgradeable.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on an invalid signature
  for:
  - what
- id: signer-code
  code: '0x7a6f5866f97034bb7153829bdaac1ffcb8facb71'
  is: empty
  says: the signer account has no code at the block
  for:
  - justification
- id: upgrade
  source: '0xbcf7c21f35d2dc68271b9e61ce59f7b6fd17c57b'
  file: RugStubs.sol
  line: 722
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the proxy to new code
  for:
  - action
  - evidence-2
  - justification
- id: impl
  storage: '0x4c6a04989eece4f0082f202d12749d06899a224d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000bcf7c21f35d2dc68271b9e61ce59f7b6fd17c57b'
  says: the proxy runs implementation 0xbcf7...7b
  for:
  - evidence-2
- id: owner
  call: '0x4c6a04989eece4f0082f202d12749d06899a224d'
  fn: owner()(address)
  is: '0x1075266c86cd9b1b021af63e09102af3d2dcbdb7'
  says: the owner is 0x1075...DBb7
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0x1075266c86cd9b1b021af63e09102af3d2dcbdb7'
  min: 422
  says: the owner account has sent at least 422 transactions
  for:
  - evidence-2
- id: owner-t2a
  call: '0x4c6a04989eece4f0082f202d12749d06899a224d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xfd63b67fde00b77f1f54f050135a475665b815acd10a8e7fd785ba074846734a'
  - '0x1075266c86cd9b1b021af63e09102af3d2dcbdb7'
  is: true
  says: the owner holds the second-admin role that sets stages
  for:
  - what
- id: owner-admin
  call: '0x4c6a04989eece4f0082f202d12749d06899a224d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x1075266c86cd9b1b021af63e09102af3d2dcbdb7'
  is: true
  says: the owner holds the default admin role
  for:
  - action
  - evidence-2
- id: release
  source: '0xbcf7c21f35d2dc68271b9e61ce59f7b6fd17c57b'
  file: RugStubs.sol
  lines:
  - 446
  - 451
  has: signatureReleased = true;
  says: a default admin can switch off the mint signature check
  for:
  - action
  - notes
- id: set-stages
  source: '0xbcf7c21f35d2dc68271b9e61ce59f7b6fd17c57b'
  file: RugStubs.sol
  lines:
  - 275
  - 278
  has: if (!hasRole(SECOND_ADMIN_ROLE, msg.sender)) revert UnauthorisedUser();
  says: a second admin can set new sale stages
  for:
  - what
- id: stages
  call: '0x4c6a04989eece4f0082f202d12749d06899a224d'
  fn: totalStages()(uint256)
  is: 142
  says: the drop has 142 stages
  for:
  - what
- id: last-stage
  call: '0x4c6a04989eece4f0082f202d12749d06899a224d'
  fn: viewLatestStage()(uint256)
  is: 142
  says: every one of the 142 stages has closed
  for:
  - what
- id: no-stage
  call: '0x4c6a04989eece4f0082f202d12749d06899a224d'
  fn: viewCurrentStage()(uint256)
  reverts_with: '0xb7b24097'
  says: 'the call reverts with SaleNotActive(): no stage is active at the block'
  for:
  - what
- id: team
  source: '0xbcf7c21f35d2dc68271b9e61ce59f7b6fd17c57b'
  file: RugStubs.sol
  line: 3
  has: '@author: Fair.xyz dev'
  says: the source names Fair.xyz as its author
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4c6a0498, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-206, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RugStubs proxy on Fair.xyz code; PQ-17, INFORMATIONAL, unfixed: third-party. Buyers submit signatures
    of one key that is a constant in the code, and only an upgrade replaces it. The owner can also drop the check
    with releaseSignature, which opens the mint to anyone and replaces no key, so I kept third-party and ask the
    lead. The sale is dormant and can be reopened. The refuter agreed; no correction.'
- who: "reader-206"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint compares ECDSA with a signer constant and names no caller; the owner's UUPS upgrade replaces it; all 142 stages have ended and setStages opens new ones."
  claims: "956202683dc424f0345b843e24d7dee9fec8db4d6b45c05b1f7cfa52ed00b93b"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: releaseSignature (RugStubs.sol:446-451): only a default admin (the owner is one) sets signatureReleased, never unset; mint then skips the key check (604-615); no key is replaced"
  claims: "023ac0e7c5baf43fbd93b76d791c592e5393fcf046a72ff92190b3085be8d039"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the mint (RugStubs.sol 604-615) is the only call that checks the signer: setStubsURI (167) and setTokenURI (186) take no signature. The owner holds the default-admin role and can call releaseSignature (446-451) at any time; the buyer's same mint then passes without the signature. Same test as fairxyzpolygonzkevm-2bd938cf (#4979, #5111)."
related: []
---

## What happens

Rug Stubs mints its stub tokens to any buyer who sends a signature from a Fair.xyz key written into the code. If that key's account takes real code, the signature check fails and buyers cannot mint; an EIP-7702 delegation keeps working. All 142 sale stages have ended; the owner can open new ones.

## Evidence

- [mint](https://etherscan.io/address/0xbcf7c21f35d2dc68271b9e61ce59f7b6fd17c57b#code) recovers the buyer's signature and requires the constant Fair.xyz signer address.
- [The proxy](https://etherscan.io/address/0x4c6a04989eece4f0082f202d12749d06899a224d#code) can be upgraded by its owner, the only way to change that key.

## Reviewer notes

### Mechanism

mint (RugStubs.sol 577-656) has no caller check: the buyer sends it. While signatureReleased is false (it is at the block), it hashes recipient, quantity, nonce and maxMintsPerWallet under the Fair.xyz EIP-712 domain and requires ECDSA recover to return the constant FairxyzSignerAddress 0x7A6F...cb71 (lines 84-85, 614). OpenZeppelin's recover reverts when ecrecover returns nothing, so under EIP-8151 a signer account with real code makes every signed mint revert. The key is a constant; the UUPS upgrade (_authorizeUpgrade onlyOwner, line 722) is the only way to replace it. The owner 0x1075...DBb7 is an EOA with 422 transactions and holds both admin roles. The default admin can also call releaseSignature (lines 446-451), which drops the signature check and its allowlist limits for good; that does not replace the key, it removes the backend's control. Buyers send the transaction and cannot make Fair.xyz's account vouch, so the amended text does not cover them (third-party). State: 142 stages, the last ended at 1698706800 (2023-10-30); viewCurrentStage reverts SaleNotActive; setStages (second admin) can add a new stage at index 142. The proxy holds 0 ETH; mint prices in stages 0 and 141 are 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mint compares the recovered address only (line 614), and the signer account has no code at the block.
- Ruled out: a closed path: the sale has ended, but the owner, a live EOA holding the second-admin role, can add stages with setStages.
- Ruled out: a direct path for buyers: without the signature, buyers mint only after the default admin calls releaseSignature; the admin's airdrop mints by direct call but is not open to buyers.
- Ruled out: an unused implementation: this is the proxy, initialized with owner 0x1075...DBb7, running implementation 0xbcf7...7b.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: the action names releaseSignature, an owner setting: it switches the signature check off and does not replace the key, so the card stays unfixed: third-party (lead, #4641).
- 2026-12-24: to fixed/ (#5111): the mint is the only signed path, and the owner can switch its check off by a direct call; the lead's test of that day.
