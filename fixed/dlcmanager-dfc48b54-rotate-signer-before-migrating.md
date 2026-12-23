---
id: dlcmanager-dfc48b54-rotate-signer-before-migrating
format: 2
title: DLC.Link attestors must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until an attestor moves to real code; the default admin Safe can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  name: DLCManager
  project: dlc-link
  code: verified
  code_url: https://etherscan.io/address/0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76#code
  proxy_of: '0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76'
  copies: 1
  upgradeable: 'yes'
  admin: '0xeb762ed11a09e4a394c9c8101f8aeeaf5382ed74'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace an attestor's key with grantRole and revokeRole before that attestor moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76'
  file: contracts/DLCManager.sol
  line: 260
  has: address attestorPubKey = ECDSAUpgradeable.recover(
  says: each attestor signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76'
  file: contracts/DLCManager.sol
  line: 264
  has: if (!hasRole(APPROVED_SIGNER, attestorPubKey)) {
  says: the recovered address must hold the approved-signer role, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76'
  file: contracts/DLCManager.sol
  line: 253
  has: if (signatures.length < _threshold) revert NotEnoughSignatures();
  says: at least threshold signatures are required
  for:
  - what
- id: unique
  source: '0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76'
  file: contracts/DLCManager.sol
  line: 267
  has: _checkSignerUnique(attestorPubKey, prefixedMessageHash);
  says: each signer counts once per message
  for:
  - notes
- id: funded
  source: '0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76'
  file: contracts/DLCManager.sol
  lines:
  - 387
  - 396
  has: abi.encode(uuid, btcTxId, "set-status-funded", newValueLocked),
  says: setStatusFunded checks the attestors' signatures over the vault, the Bitcoin transaction and the new value
    locked
  for:
  - what
- id: caller
  source: '0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76'
  file: contracts/DLCManager.sol
  line: 392
  has: ) external whenNotPaused onlyApprovedSigners {
  says: the submitter must itself be an approved signer and the contract unpaused
  for:
  - notes
- id: mint
  source: '0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76'
  file: contracts/DLCManager.sol
  line: 430
  has: _mintTokens(dlc.creator, amountToMint);
  says: a funded vault mints iBTC to the vault's creator
  for:
  - what
- id: notfound
  source: '0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76'
  file: contracts/DLCManager.sol
  line: 399
  has: if (dlc.uuid == bytes32(0)) revert DLCNotFound();
  says: the signed functions revert when the vault does not exist
  for:
  - what
- id: setup
  source: '0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76'
  file: contracts/DLCManager.sol
  lines:
  - 345
  - 349
  has: onlyWhitelisted
  says: a vault is opened by setupVault, gated by the whitelist
  for:
  - notes
- id: threshold
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: getThreshold()(uint16)
  is: 5
  says: 5 signatures are required
  for:
  - what
- id: count
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: getSignerCount()(uint16)
  is: 10
  says: 10 addresses hold the approved-signer role
  for:
  - what
- id: paused
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: paused()(bool)
  is: false
  says: the manager is not paused
  for:
  - notes
- id: novault
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  data: '0x9df6f02a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000186a0'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 'getAllDLCs(0, 100000) returns an empty list: no vault has ever been opened here'
  for:
  - what
- id: minted
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: totalValueMinted()(uint256)
  is: 0
  says: nothing has been minted through this manager
  for:
  - what
- id: whitelist
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: whitelistingEnabled()(bool)
  is: true
  says: only whitelisted addresses can open a vault
  for:
  - notes
- id: tokenowner
  call: '0x20157dbabb84e3bbfe68c349d0d44e48ae7b5ad2'
  fn: owner()(address)
  is: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  says: this manager owns the iBTC token, so it can mint it
  for:
  - what
- id: supply
  call: '0x20157dbabb84e3bbfe68c349d0d44e48ae7b5ad2'
  fn: totalSupply()(uint256)
  is: 125828031
  says: iBTC on Ethereum has a supply of 1.25828031 (8 decimals)
  for:
  - notes
- id: no1271
  selector: '0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: grant
  source: '0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: granting a role needs that role's admin role
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: revoking a role needs that role's admin role
  for:
  - action
  - evidence-2
  - justification
- id: minrevoke
  source: '0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76'
  file: contracts/DLCManager.sol
  lines:
  - 619
  - 622
  has: if (_signerCount == _minimumThreshold)
  says: a revoke is refused only when the signer count is at the minimum of 2
  for:
  - action
- id: roleadmin
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xc726b34d4e524d7255dc7e36b5dfca6bd2dcd2891ae8c75d511a7e82da8696e5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the approved-signer role is administered by the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: defadmin
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: defaultAdmin()(address)
  is: '0x207d1bb4e1162fa97e8117552fefb250653aaee7'
  says: the default admin is a Safe
  for:
  - action
  - evidence-2
  - justification
- id: safethr
  call: '0x207d1bb4e1162fa97e8117552fefb250653aaee7'
  fn: getThreshold()(uint256)
  is: 5
  says: the Safe needs 5 owner signatures
  for:
  - evidence-2
- id: safeowners
  call: '0x207d1bb4e1162fa97e8117552fefb250653aaee7'
  fn: getOwners()(address[])
  is:
  - '0xa731f57c0726cac4e1f7ae94dc743a2ba2e68441'
  - '0xf9dbb8c0f358f3c5b3316e867ef7cbd68eb491b1'
  - '0x9506ea24038609679732855f757041a3c1c06623'
  - '0xf17f84a89a5b962bdcacd8a2011dd983fb0a9b59'
  - '0xfd65cb1ac8a6c1e42d8ed57e5ed34ec45f5a2a81'
  - '0x5b837fea0b0730c36f0a08de5ee74f189f818ac7'
  - '0x4eece37db4b09596dc42a1ac7879010d3ccddcc9'
  says: the Safe has 7 owners
  for:
  - evidence-2
- id: safenonce
  call: '0x207d1bb4e1162fa97e8117552fefb250653aaee7'
  fn: nonce()(uint256)
  is: 18
  says: the Safe has executed 18 transactions, so it is in use
  for:
  - evidence-2
  - justification
- id: team
  source: '0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76'
  file: contracts/DLCManager.sol
  line: 21
  has: '@author  DLC.Link 2024'
  says: the verified source names DLC.Link as its author
  for:
  - project
- id: s1
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc726b34d4e524d7255dc7e36b5dfca6bd2dcd2891ae8c75d511a7e82da8696e5'
  - '0x989e9c4005abc2a8e4b85544b44d2d95cfde08de'
  is: true
  says: 0x989e9c4005abc2a8e4b85544b44d2d95cfde08de holds the approved-signer role
  for:
  - notes
- id: c1
  code: '0x989e9c4005abc2a8e4b85544b44d2d95cfde08de'
  is: empty
  says: 0x989e9c4005abc2a8e4b85544b44d2d95cfde08de has no code
  for:
  - notes
- id: s2
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc726b34d4e524d7255dc7e36b5dfca6bd2dcd2891ae8c75d511a7e82da8696e5'
  - '0xbe4aae47a62f67bdf93ea9f5f189ae51b1b54492'
  is: true
  says: 0xbe4aae47a62f67bdf93ea9f5f189ae51b1b54492 holds the approved-signer role
  for:
  - notes
- id: c2
  code: '0xbe4aae47a62f67bdf93ea9f5f189ae51b1b54492'
  is: empty
  says: 0xbe4aae47a62f67bdf93ea9f5f189ae51b1b54492 has no code
  for:
  - notes
- id: s3
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc726b34d4e524d7255dc7e36b5dfca6bd2dcd2891ae8c75d511a7e82da8696e5'
  - '0x7b254d8c6ebd9662a52180b06920aea4f23a8940'
  is: true
  says: 0x7b254d8c6ebd9662a52180b06920aea4f23a8940 holds the approved-signer role
  for:
  - notes
- id: c3
  code: '0x7b254d8c6ebd9662a52180b06920aea4f23a8940'
  is: empty
  says: 0x7b254d8c6ebd9662a52180b06920aea4f23a8940 has no code
  for:
  - notes
- id: s4
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc726b34d4e524d7255dc7e36b5dfca6bd2dcd2891ae8c75d511a7e82da8696e5'
  - '0x2b16469227cd34f591d455ac81ca8a1a4ba69f02'
  is: true
  says: 0x2b16469227cd34f591d455ac81ca8a1a4ba69f02 holds the approved-signer role
  for:
  - notes
- id: c4
  code: '0x2b16469227cd34f591d455ac81ca8a1a4ba69f02'
  is: empty
  says: 0x2b16469227cd34f591d455ac81ca8a1a4ba69f02 has no code
  for:
  - notes
- id: s5
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc726b34d4e524d7255dc7e36b5dfca6bd2dcd2891ae8c75d511a7e82da8696e5'
  - '0x5db792d5facb35e9adce8a151e8a3d0d36c9cb77'
  is: true
  says: 0x5db792d5facb35e9adce8a151e8a3d0d36c9cb77 holds the approved-signer role
  for:
  - notes
- id: c5
  code: '0x5db792d5facb35e9adce8a151e8a3d0d36c9cb77'
  is: empty
  says: 0x5db792d5facb35e9adce8a151e8a3d0d36c9cb77 has no code
  for:
  - notes
- id: s6
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc726b34d4e524d7255dc7e36b5dfca6bd2dcd2891ae8c75d511a7e82da8696e5'
  - '0xdf4d8b54de476b674f1832b95984ffa7e223d47b'
  is: true
  says: 0xdf4d8b54de476b674f1832b95984ffa7e223d47b holds the approved-signer role
  for:
  - notes
- id: c6
  code: '0xdf4d8b54de476b674f1832b95984ffa7e223d47b'
  is: empty
  says: 0xdf4d8b54de476b674f1832b95984ffa7e223d47b has no code
  for:
  - notes
- id: s7
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc726b34d4e524d7255dc7e36b5dfca6bd2dcd2891ae8c75d511a7e82da8696e5'
  - '0xafbc5dde8a3fec5234600ed7fca541609f3ed23c'
  is: true
  says: 0xafbc5dde8a3fec5234600ed7fca541609f3ed23c holds the approved-signer role
  for:
  - notes
- id: c7
  code: '0xafbc5dde8a3fec5234600ed7fca541609f3ed23c'
  is: empty
  says: 0xafbc5dde8a3fec5234600ed7fca541609f3ed23c has no code
  for:
  - notes
- id: s8
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc726b34d4e524d7255dc7e36b5dfca6bd2dcd2891ae8c75d511a7e82da8696e5'
  - '0x087632014330977a9b85972a6e92c4e1893e75c5'
  is: true
  says: 0x087632014330977a9b85972a6e92c4e1893e75c5 holds the approved-signer role
  for:
  - notes
- id: c8
  code: '0x087632014330977a9b85972a6e92c4e1893e75c5'
  is: empty
  says: 0x087632014330977a9b85972a6e92c4e1893e75c5 has no code
  for:
  - notes
- id: s9
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc726b34d4e524d7255dc7e36b5dfca6bd2dcd2891ae8c75d511a7e82da8696e5'
  - '0x48a493c9a755e4c80dfccf9f40624259af8fe1c3'
  is: true
  says: 0x48a493c9a755e4c80dfccf9f40624259af8fe1c3 holds the approved-signer role
  for:
  - notes
- id: c9
  code: '0x48a493c9a755e4c80dfccf9f40624259af8fe1c3'
  is: empty
  says: 0x48a493c9a755e4c80dfccf9f40624259af8fe1c3 has no code
  for:
  - notes
- id: s10
  call: '0xdfc48b54baf7068ea1e024626e5c9d09841da841'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xc726b34d4e524d7255dc7e36b5dfca6bd2dcd2891ae8c75d511a7e82da8696e5'
  - '0xd889b7f827dc65877452cc82ce3bd01870392b4a'
  is: true
  says: 0xd889b7f827dc65877452cc82ce3bd01870392b4a holds the approved-signer role
  for:
  - notes
- id: c10
  code: '0xd889b7f827dc65877452cc82ce3bd01870392b4a'
  is: empty
  says: 0xd889b7f827dc65877452cc82ce3bd01870392b4a has no code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-dfc48b54, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DLCManager EIP-1967 proxy (added for implementation 0x24b0420c): mints iBTC once 5 of its 10
    attestors sign with ECDSA (no ERC-1271 path), signatures used in the same call; the default admin, a live 5-of-7
    Safe, replaces attestors with grantRole/revokeRole. Dormant: no vault opened, unpaused, whitelisted setupVault
    reopens it. Re-rated LOW to INFORMATIONAL (migration notice). The refuter agreed with no objections (role grants
    checked to about block 21.4M; an extra holder would change no sentence).'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: 5-of-10 ECDSA attestors, no 1271, Safe admin replaces attestors, no vault yet; project from verified @author. PQ-17 INFORMATIONAL fits."
  claims: "9ac5e5f7ede9cb8178366f7fd69fdaf158afe6dd3ce17bfe949db4bd83c8eaae"
related: []
---

## What happens

This manager mints iBTC for a Bitcoin vault once 5 of its 10 attestors sign with ECDSA that it is funded. An attestor whose account takes real code stops counting; an EIP-7702 delegation keeps working. No vault has been opened here yet.

## Evidence

- [_attestorMultisigIsValid](https://etherscan.io/address/0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76#code) recovers each signature with ECDSA and requires the approved-signer role; there is no ERC-1271 path.
- [grantRole and revokeRole](https://etherscan.io/address/0x24b0420c82f1333596ad7bf9d892f2ff70ca4a76#code) replace attestors; the default admin holding that power is a 5-of-7 Safe that has executed 18 transactions.

## Reviewer notes

### Mechanism

setStatusFunded and setStatusPending (DLCManager.sol 387-481) require the caller to hold APPROVED_SIGNER and the contract to be unpaused, then _attestorMultisigIsValid (249-269) requires at least _threshold (5) signatures, recovers each with ECDSAUpgradeable.recover over the eth-signed hash of the message, reverts unless the recovered address holds APPROVED_SIGNER, and rejects repeats. setStatusFunded then mints iBTC (this manager owns the token) to the vault creator. Under EIP-8151 an attestor with real code recovers nothing and the call reverts with InvalidSigner if its signature is included; the others can still reach 5 of 10. APPROVED_SIGNER is administered by DEFAULT_ADMIN_ROLE (getRoleAdmin is 0x00), held by the Safe 0x207d1bb4 (5 of 7, nonce 18); grantRole and revokeRole replace a signer, a revoke refused only at the minimum of 2. At the block no vault exists (getAllDLCs returns empty, totalValueMinted 0), so the signed path is dormant: it opens again when a whitelisted address calls setupVault, and the DLC admin can whitelist. The 10 holders of APPROVED_SIGNER (from RoleGranted and RoleRevoked logs read at each block where getSignerCount changed, confirmed by hasRole at the block, which totals the count of 10) all have no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for attestors with code: the implementation has no isValidSignature selector and _attestorMultisigIsValid only recovers.
- Ruled out: a signature another party already holds and acted on: attestors sign a vault's funding or pending state and the coordinator, itself an approved signer, submits the signatures in the call that uses them; nobody holds them earlier, so this is not a rechecked signature.
- Ruled out: a closed path: no vault exists, but the manager is unpaused, whitelisting can be set by the admin, and setupVault reopens it, so the path is dormant, not closed.
- Ruled out: a signer already with real code: all 10 role holders have no code at the block (they have never sent a transaction, nonce 0, which is presumed live).
- Ruled out: a quantum-exposure reading of the committee (forging 5 ECDSA attestor keys could mint iBTC through this manager, which owns the token) belongs to the quantum study, not this row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
