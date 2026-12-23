---
id: fairxyzpolygonzkevm-2bd938cf-signer-upgrade-only
format: 2
title: Fair.xyz signed mints stop if the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the key is fixed in the code, so only an upgrade
  can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2bd938cf96430b7b0879f76b010b589aeec2127c'
  name: FairxyzPolygonzkEVM
  project: fair-xyz
  code: verified
  code_url: https://etherscan.io/address/0xf01b7acce442950909d31328c6919e6be084ed35#code
  proxy_of: '0xf01b7acce442950909d31328c6919e6be084ed35'
  copies: 3
  family: 056a2edff3dc2b006d9d8c5364cff387
  upgradeable: 'yes'
  admin: '0x1075266c86cd9b1b021af63e09102af3d2dcbdb7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 100
impact: liveness
action: Upgrade the implementation to a new signer key before the Fair.xyz signer's account takes real code.
evidence_level: source
checks:
- id: mintsel
  selector: '0xf01b7acce442950909d31328c6919e6be084ed35'
  fn: mint(bytes,uint256,uint256,uint256,address)
  says: the implementation behind the proxy has mint
  for:
  - what
- id: sigconst
  source: '0xf01b7acce442950909d31328c6919e6be084ed35'
  file: FairxyzPolygonzkEVM.sol
  lines:
  - 84
  - 85
  has: address internal constant FairxyzSignerAddress = 0x7A6F5866f97034Bb7153829bdAaC1FFCb8Facb71;
  says: 'the trusted signer is a constant of the code: 0x7A6F5866f97034Bb7153829bdAaC1FFCb8Facb71'
  for:
  - evidence-1
  - evidence-2
  - evidence-3
  - justification
  - what
- id: recover
  source: '0xf01b7acce442950909d31328c6919e6be084ed35'
  file: FairxyzPolygonzkEVM.sol
  lines:
  - 588
  - 599
  has: if (messageHash.recover(signature) != FairxyzSignerAddress) revert UnrecognizableHash();
  says: mint recovers the signature with ECDSA and requires the constant signer
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0xf01b7acce442950909d31328c6919e6be084ed35'
  file: ECDSAUpgradeable.sol
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: 'the recovery is ecrecover: ECDSA only'
  for:
  - what
- id: throw
  source: '0xf01b7acce442950909d31328c6919e6be084ed35'
  file: ECDSAUpgradeable.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: a recovery that returns nothing reverts the mint
  for:
  - what
- id: upgrade
  source: '0xf01b7acce442950909d31328c6919e6be084ed35'
  file: FairxyzPolygonzkEVM.sol
  line: 818
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner can replace the implementation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x2bd938cf96430b7b0879f76b010b589aeec2127c'
  fn: owner()(address)
  is: '0x1075266c86cd9b1b021af63e09102af3d2dcbdb7'
  says: the owner is 0x1075266c86cd9b1b021af63e09102af3d2dcbdb7
  for:
  - action
  - evidence-3
  - what
- id: ownercode
  code: '0x1075266c86cd9b1b021af63e09102af3d2dcbdb7'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-3
  - what
- id: ownernonce
  nonce: '0x1075266c86cd9b1b021af63e09102af3d2dcbdb7'
  is: 422
  says: 'the owner has sent 422 transactions: a live key'
  for:
  - action
  - evidence-3
  - what
- id: stageadmin
  call: '0x2bd938cf96430b7b0879f76b010b589aeec2127c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xfd63b67fde00b77f1f54f050135a475665b815acd10a8e7fd785ba074846734a'
  - '0x1075266c86cd9b1b021af63e09102af3d2dcbdb7'
  is: true
  says: the owner holds the stage-admin role
  for:
  - action
  - what
- id: setstages
  source: '0xf01b7acce442950909d31328c6919e6be084ed35'
  file: FairxyzPolygonzkEVM.sol
  lines:
  - 218
  - 219
  has: if (!hasRole(SECOND_ADMIN_ROLE, msg.sender)) revert UnauthorisedUser();
  says: setStages opens sale stages for the stage-admin role
  for:
  - action
  - what
- id: nostage
  call: '0x2bd938cf96430b7b0879f76b010b589aeec2127c'
  fn: viewCurrentStage()(uint256)
  reverts_with: '0xb7b24097'
  says: no sale stage is open at the block
  for:
  - what
- id: latest
  call: '0x2bd938cf96430b7b0879f76b010b589aeec2127c'
  fn: viewLatestStage()(uint256)
  is: 3
  says: 'the next free stage index is past all stages: every stage ended'
  for:
  - what
- id: stages
  call: '0x2bd938cf96430b7b0879f76b010b589aeec2127c'
  fn: totalStages()(uint256)
  is: 3
  says: the contract has three sale stages
  for:
  - what
- id: notreleased
  call: '0x2bd938cf96430b7b0879f76b010b589aeec2127c'
  fn: signatureReleased()(bool)
  is: false
  says: the signature check is not switched off
  for:
  - justification
- id: signercode
  code: '0x7a6f5866f97034bb7153829bdaac1ffcb8facb71'
  is: empty
  says: the signer has no code at the block
  for:
  - evidence-2
  - what
- id: signernonce
  nonce: '0x7a6f5866f97034bb7153829bdaac1ffcb8facb71'
  is: 0
  says: the signer has never sent a transaction; it signs off chain
  for:
  - evidence-2
- id: implcode
  bytecode: '0xf01b7acce442950909d31328c6919e6be084ed35'
  has: 7a6f5866f97034bb7153829bdaac1ffcb8facb71
  says: the signer constant is in the runtime code the proxy runs
  for:
  - evidence-1
  - what
- id: proxyslot
  storage: '0x2bd938cf96430b7b0879f76b010b589aeec2127c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f01b7acce442950909d31328c6919e6be084ed35'
  says: the proxy runs the implementation 0xf01b7acce442950909d31328c6919e6be084ed35
  for:
  - notes
- id: merkle
  source: '0xf01b7acce442950909d31328c6919e6be084ed35'
  file: FairxyzPolygonzkEVM.sol
  lines:
  - 681
  - 699
  has: revert MerkleProofFail();
  says: the allowlist mint is gated by a merkle proof
  for:
  - notes
- id: team
  source: '0xf01b7acce442950909d31328c6919e6be084ed35'
  file: FairxyzPolygonzkEVM.sol
  line: 3
  has: '@author: Fair.xyz dev'
  says: 'the verified source names the team: Fair.xyz'
  for:
  - project
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2bd938cf, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-67, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Fair.xyz''s signed mint checks a signature against an internal constant signer (lines 84-85) that
    no setter replaces: only _authorizeUpgrade (onlyOwner, owner a live EOA with nonce 422) can, so the old root
    issue is wrong: signer-upgrade-only, PQ-17, INFORMATIONAL (was LOW). Dormant, not closed: all three stages ended
    (viewCurrentStage reverts SaleNotActive) but setStages from the owner accepts a new stage; merkleMint still
    mints on an allowlist stage without a signature. Refuter agreed; no corrections. Checked with verify_card.py
    (accept).'
- who: "reader-67"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signer is an internal constant used only in mint, no setter; _authorizeUpgrade onlyOwner (owner live, nonce 422); ecrecover only, no 1271; dormant: all 3 stages ended but setStages by the owner succeeds"
  claims: "ace4ce6994d9e97669010b1aeb9cd44bce72c5f486784a6e20ddeae2612948e0"
related: []
---

## What happens

The mint needs an ECDSA signature that recovers to a signer fixed in the code. If that account takes real code, signatures stop recovering to it and signed mints revert; a delegation works. The signed path is dormant: no stage is open, the owner can open one, and only an upgrade changes the signer.

## Evidence

- [mint](https://etherscan.io/address/0xf01b7acce442950909d31328c6919e6be084ed35#code) recovers the signature with ECDSA and requires the recovered address to equal the signer constant 0x7A6F...cb71.
- The signer [0x7A6F...cb71](https://etherscan.io/address/0x7A6F5866f97034Bb7153829bdAaC1FFCb8Facb71) has no code at the block and has never sent a transaction: it can still sign.
- The owner, [0x1075...bdb7](https://etherscan.io/address/0x1075266C86Cd9b1B021Af63e09102AF3D2DCBDb7), has no code, has sent 422 transactions and can upgrade the implementation, the only way to change the signer.

## Reviewer notes

### Mechanism

The proxy 0x2bd938cf96430b7b0879f76b010b589aeec2127c runs implementation 0xf01b7acce442950909d31328c6919e6be084ed35 (ERC-1967 slot). mint(bytes,uint256,uint256,uint256,address) (FairxyzPolygonzkEVM.sol 553-637) requires 1 to 20 tokens, an active stage (viewCurrentStage, line 565), exact payment, a non-zero nonce, room under the stage limit and no merkle root (line 585); then, while signatureReleased is false (line 588), it hashes the EIP-712 mint parameters and requires ECDSA recover to equal FairxyzSignerAddress (lines 590-599), plus a fresh nonce at most 40 blocks old. FairxyzSignerAddress is an internal constant (lines 84-85) and no function writes it. Only _authorizeUpgrade (line 818, onlyOwner) can replace the code, and owner() is 0x1075266c86cd9b1b021af63e09102af3d2dcbdb7, an account with no code and nonce 422 that also holds SECOND_ADMIN_ROLE and can open a stage (setStages, lines 218-221). At the block no stage is open (viewCurrentStage reverts SaleNotActive; viewLatestStage is 3 with totalStages 3), so the signed path is dormant, not closed. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA recover reverts (ECDSA: invalid signature) and the mint fails; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: A setter for the signer: FairxyzSignerAddress is an internal constant (lines 84-85), so no function can assign it; the verified sources name it only at its declaration and in the mint check.
- Ruled out: An ERC-1271 or SignatureChecker path: mint calls ECDSAUpgradeable.recover (line 598), which is ecrecover (ECDSAUpgradeable.sol line 152); the implementation's sources hold no other recovery.
- Ruled out: The signature check switched off: signatureReleased() is false at the block, and releaseSignature only turns it on (lines 439-444).
- Ruled out: The path closed for good: the owner holds SECOND_ADMIN_ROLE and setStages accepts a new stage with a future start (lines 218-221, 226-331); viewCurrentStage reverts and viewLatestStage is 3 of 3 stages, so the path is dormant, not closed.
- Ruled out: A mint that keeps the signed path alive: merkleMint (lines 659-727) needs an allowlist stage root and a merkle proof, so it does not carry the signed public path.
- Ruled out: A fixed gas amount to ecrecover: the code gives it none and forwards all gas, so nothing breaks at activation by itself; the dossier lists no replay for this code.
- Ruled out: The signer already unable to sign: 0x7A6F5866f97034Bb7153829bdAaC1FFCb8Facb71 has no code at the block and nonce 0, so it signs off chain.
- Ruled out: Another address in use: this card is this proxy's own; holders still call it (100 calls in 90 days, the last at block 26,410,672) even though no stage is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
