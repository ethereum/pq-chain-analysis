---
id: pixelpacks-ca6e5959-rotate-signer-before-migrating
format: 2
title: Pixel Packs mint signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer's account takes real code; the admin can then give the signer role to another
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  name: PixelPacks
  code: verified
  code_url: https://etherscan.io/address/0xca6e5959159d643546f2e7d554fba3254c8c9cce#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9540868d4a9068fc3636d450b7a4e8a01c69ee81'
value:
  usd: 11
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the signer role to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: source
checks:
- id: signerrole
  call: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  fn: SIGNER_ROLE()(bytes32)
  is: '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  says: SIGNER_ROLE reads as this hash at the block
  for:
  - notes
- id: erc1271
  bytecode: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: slot15
  storage: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  slot: 15
  is: '0x0000000000000000000000000000000000000000000000000000000000010000'
  says: 'the phase flags: GTD (byte 0) and FCFS (byte 1) off, public (byte 2) on'
  for:
  - what
- id: ph0
  call: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  fn: phaseEnabled(uint8)(bool)
  args:
  - 0
  is: false
  says: the GTD phase is off
  for:
  - what
- id: ph1
  call: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  fn: phaseEnabled(uint8)(bool)
  args:
  - 1
  is: false
  says: the FCFS phase is off
  for:
  - what
- id: ph2
  call: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  fn: phaseEnabled(uint8)(bool)
  args:
  - 2
  is: true
  says: the public phase is on
  for:
  - what
- id: grantowner
  call: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x9540868d4a9068fc3636d450b7a4e8a01c69ee81'
  is: 0x
  says: the owner can grant SIGNER_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
- id: grantother
  call: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  data: '0x2f2ff15de2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: granting SIGNER_ROLE needs the admin role
  for:
  - action
  - evidence-2
- id: adminrole
  call: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9540868d4a9068fc3636d450b7a4e8a01c69ee81'
  is: true
  says: the owner holds the admin role
  for:
  - action
  - evidence-2
  - justification
- id: roleadmin
  call: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin role administers SIGNER_ROLE
  for:
  - action
  - evidence-2
- id: phaseowner
  call: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  data: '0x94712a7100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9540868d4a9068fc3636d450b7a4e8a01c69ee81'
  is: 0x
  says: the owner can switch the GTD phase back on at the block
  for:
  - evidence-2
- id: phaseother
  call: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  data: '0x94712a7100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: is missing role 0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929
  says: switching a phase needs OPERATOR_ROLE
  for:
  - evidence-2
- id: owner
  call: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  fn: owner()(address)
  is: '0x9540868d4a9068fc3636d450b7a4e8a01c69ee81'
  says: the owner at the block
  for:
  - evidence-2
- id: ocode
  code: '0x9540868d4a9068fc3636d450b7a4e8a01c69ee81'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
- id: withdrawother
  call: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  data: '0x51cff8d9000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can withdraw what the contract holds
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  is: 5831460674157304
  says: the contract holds about 0.0058 ETH
  for:
  - whose
- id: decl
  source: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  file: contracts/PixelPacks.sol
  line: 44
  has: contract PixelPacks is
  says: the verified contract is named PixelPacks
  for:
  - name
- id: signerdef
  source: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  file: contracts/PixelPacks.sol
  line: 78
  has: bytes32 public constant SIGNER_ROLE   = keccak256("SIGNER_ROLE");
  says: SIGNER_ROLE is a role constant of the access-control registry
  for:
  - what
- id: gtdsrc
  source: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  file: contracts/PixelPacks.sol
  lines:
  - 174
  - 179
  has: _validateSignature(PHASE_GTD, signature);
  says: mintGTD checks a signature before minting
  for:
  - evidence-1
  - what
- id: fcfssrc
  source: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  file: contracts/PixelPacks.sol
  lines:
  - 181
  - 186
  has: _validateSignature(PHASE_FCFS, signature);
  says: mintFCFS checks a signature before minting
  for:
  - evidence-1
  - what
- id: pubsrc
  source: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  file: contracts/PixelPacks.sol
  lines:
  - 188
  - 190
  has: function mintPublic(uint8 mintType, uint256 quantity) external payable whenNotPaused nonReentrant { _mintCommon(PHASE_PUBLIC,
    mintType, quantity);
  says: mintPublic mints with no signature
  for:
  - what
- id: phasegate
  source: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  file: contracts/PixelPacks.sol
  line: 230
  has: if (!_phaseEnabled[phase]) revert PP__PhaseNotActive();
  says: each mint requires its phase to be switched on
  for:
  - what
- id: sigmsg
  source: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  file: contracts/PixelPacks.sol
  lines:
  - 305
  - 307
  has: abi.encodePacked(phase, msg.sender, address(this), block.chainid) ).toEthSignedMessageHash();
  says: the signed message is the phase, the caller, this contract and the chain id
  for:
  - what
- id: recover
  source: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  file: contracts/PixelPacks.sol
  line: 308
  has: if (!hasRole(SIGNER_ROLE, msgHash.recover(sig))) revert PP__InvalidSignature();
  says: the recovered address must hold SIGNER_ROLE, or the mint reverts
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: recover uses the ecrecover precompile
  for:
  - evidence-1
  - what
- id: setphase
  source: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  file: contracts/PixelPacks.sol
  lines:
  - 148
  - 152
  has: function setPhaseEnabled(uint8 phase, bool enabled) external onlyRole(OPERATOR_ROLE) {
  says: an OPERATOR_ROLE holder switches phases on and off
  for:
  - evidence-2
- id: grantsrc
  source: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 144
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin grants a role
  for:
  - action
  - evidence-2
  - justification
- id: revokesrc
  source: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  line: 159
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin revokes a role
  for:
  - action
  - evidence-2
- id: withdrawsrc
  source: '0xca6e5959159d643546f2e7d554fba3254c8c9cce'
  file: contracts/PixelPacks.sol
  line: 334
  has: function withdraw(address payable to) external onlyOwner nonReentrant {
  says: only the owner withdraws the ETH the mints collect
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ca6e5959, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: facts: the card shows the code as verified, but the tool read says it is not verified (no source,
    evidence is bytecode); contract.code should be ''bytecode'' (the card was edited after this answer)'
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PixelPacks: the GTD and FCFS allowlist mints accept only ECDSA signatures from SIGNER_ROLE holders,
    with no ERC-1271 path; the admin can grant and revoke the role and the mints can be switched back on. INFORMATIONAL
    PQ-17 notice, not LOW. The card check found verified source: reader had the author state the name and cite the
    source lines. Who holds SIGNER_ROLE stays an open question.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature (PixelPacks.sol:308) requires ECDSA.recover to hold SIGNER_ROLE; the code-less owner holds DEFAULT_ADMIN and OPERATOR (calls succeed); GTD/FCFS off and public on (slot 15)"
  claims: "27c0a3084233f4349f0a72e3c086a7b2452ce8147eed5de4b0adb218aff25317"
related: []
---

## What happens

Pixel Packs sells NFT packs; its two allowlist mints need a signature, recovered with ECDSA, from a holder of its signer role. If the signer's account takes real code, those mints fail; an EIP-7702 delegation keeps working. Both are switched off at this block; the open public mint needs none.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xca6e5959159d643546f2e7d554fba3254c8c9cce#code) recovers the signer with ECDSA and requires SIGNER_ROLE, with no ERC-1271 path; mintGTD and mintFCFS call it.
- The [admin](https://etherscan.io/address/0x9540868d4a9068fc3636d450b7a4e8a01c69ee81), an account without code, can grant and revoke the signer role and switch the mints back on.

## Reviewer notes

### Mechanism

mintGTD and mintFCFS (PixelPacks.sol lines 174-186) call _validateSignature (lines 304-309): it hashes abi.encodePacked(phase, msg.sender, address(this), block.chainid), wraps it in the Ethereum Signed Message prefix, recovers with OpenZeppelin ECDSA.recover (ecrecover, forwarding all gas) and reverts with PP__InvalidSignature unless the recovered address holds SIGNER_ROLE (line 78). _mintCommon then requires the phase switch (line 230). At the block slot 15 (_phaseEnabled) is 0x010000: GTD and FCFS off, public on. setPhaseEnabled (line 148) needs OPERATOR_ROLE; grantRole and revokeRole (AccessControl lines 144, 159) need the role's admin, which for SIGNER_ROLE is DEFAULT_ADMIN_ROLE. The constructor grants DEFAULT_ADMIN_ROLE and OPERATOR_ROLE to the owner; the owner EOA 0x9540868d holds both at the block, and calls from it succeed. mintPublic (lines 188-190) takes no signature. withdraw (line 334) is onlyOwner, so the 0.0058 ETH held is the operator's sale proceeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _validateSignature has none (line 308), and neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a closed path: the GTD and FCFS phases are off, but the owner, a live EOA with OPERATOR_ROLE, can switch them back on with setPhaseEnabled.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover as a Solidity builtin, which forwards all gas, so nothing breaks under EIP-8151 with nobody migrating.

### Questions

- Which addresses hold SIGNER_ROLE (0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70) at block 26,438,999? Only RoleGranted/RoleRevoked logs of this contract show it; the owner does not hold it, and if nobody does, the allowlist mints are closed until the admin grants it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
