---
id: fightout-fighter-nft-7f472890-rotate-signer-before-migrating
format: 2
title: Fightout fighter NFT claims stop if the signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account moves to real code; the role admin can grant the role to
  a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f472890352700f3ae0cbc3b26b46fa0dc25568e'
  name: Fightout_Fighter_NFT
  code: verified
  code_url: https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code
  proxy_of: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  copies: 1
  upgradeable: 'yes'
  admin: '0x7ccf47509cdb15fa2290528ec71128b18b0e8792'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant SIGNER_ROLE to a new key and revoke the old one before the signer key's account moves to real code.
evidence_level: source
checks:
- id: gate
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 400
  has: if (!_verifySignature(_data, _signature)) revert InvalidSignature();
  says: a claim reverts unless its signature verifies
  for:
  - evidence-1
  - what
- id: role
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 616
  has: return hasRole(SIGNER_ROLE, signer);
  says: the recovered signer must hold SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  line: 651
  has: return ECDSAUpgradeable.recover(_digest, _signature);
  says: the signer is recovered with ECDSA only
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the admin of a role can grant it to a new key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revoke
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 166
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the admin of a role can revoke it from the old key
  for:
  - action
  - evidence-2
- id: batch
  source: '0x9e17cc7085ce189e305068650f01c3c0d3265c50'
  file: contracts/Fightout_Fighter_NFT.sol
  lines:
  - 564
  - 571
  has: _grantRole(_roles[i], _addresses[i]);
  says: the default admin can also grant roles in batch
  for:
  - evidence-2
- id: roleadmin
  call: '0x7f472890352700f3ae0cbc3b26b46fa0dc25568e'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
- id: paused
  call: '0x7f472890352700f3ae0cbc3b26b46fa0dc25568e'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: setup-signer
  logs: '0x7f472890352700f3ae0cbc3b26b46fa0dc25568e'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 19809198
  to: 19809198
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  count: 1
  says: the setup transaction granted SIGNER_ROLE once
  for:
  - notes
- id: signer-holds
  call: '0x7f472890352700f3ae0cbc3b26b46fa0dc25568e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: true
  says: 0x42a362ff holds SIGNER_ROLE at the block
  for:
  - what
- id: signer-eoa
  code: '0x42a362ff522225a173e2c9a82c390a76cb0d60dd'
  is: empty
  says: the signer key has no code today
  for:
  - what
- id: admin-holds
  call: '0x7f472890352700f3ae0cbc3b26b46fa0dc25568e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: true
  says: 0xe9fe8f50 holds DEFAULT_ADMIN_ROLE, the admin of SIGNER_ROLE
  for:
  - action
  - justification
- id: admin-eoa
  code: '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: empty
  says: the default admin is an account without code
  for:
  - justification
- id: admin-nonce
  nonce: '0xe9fe8f50b348a630fc4bfdcc72c8cec412635960'
  is: 2
  says: the default admin key has sent two transactions
  for:
  - notes
- id: deployer-not-admin
  call: '0x7f472890352700f3ae0cbc3b26b46fa0dc25568e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x7ccf47509cdb15fa2290528ec71128b18b0e8792'
  is: false
  says: the setup sender does not hold DEFAULT_ADMIN_ROLE here
  for:
  - notes
- id: beacon-owner
  call: '0xfc71ada98afda0f95682b8b328ec688c8fed90f5'
  fn: owner()(address)
  is: '0x7ccf47509cdb15fa2290528ec71128b18b0e8792'
  says: the beacon that sets this proxy's code is owned by 0x7ccf4750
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
- who: r-7f472890, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: SIGNER_ROLE holder signs claims with ECDSA; the default admin can rotate it
    first. Refuter agrees.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimAndTransfer (line 400) needs an ECDSA signer holding SIGNER_ROLE (616, 651), no ERC-1271; DEFAULT_ADMIN_ROLE, held by EOA 0xe9fe8f50, can rotate it; not paused"
  claims: "6e3160ca432dafee4d1f8fb076e4fb2823a572b810bf0612285c5ee9c4bd968b"
related: []
---

## What happens

This Fightout fighter NFT lets a user claim a new token only with a claim signed by a key holding the signer role, recovered with ECDSA. It is not paused. If that key's account takes real code, claims fail until a new key gets the role; an EIP-7702 delegation keeps working.

## Evidence

- [claimAndTransfer](https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code) reverts unless the ECDSA signer of the claim holds SIGNER_ROLE.
- The [verified source](https://etherscan.io/address/0x9e17cc7085ce189e305068650f01c3c0d3265c50#code) lets the role admin grant and revoke roles, so the signer key can be replaced.

## Reviewer notes

### Mechanism

The beacon proxy runs Fightout_Fighter_NFT through beacon 0xfc71ada9, whose owner 0x7ccf4750 can point it at new code. claimAndTransfer checks from == msg.sender and the per-user nonce, then _verifySignature: an EIP-712 digest of the claim, ECDSAUpgradeable.recover (no ERC-1271 branch) and hasRole(SIGNER_ROLE, signer). On success it creates the next token for the recipient and calls the purchase contract's fighterNFTClaim. Under EIP-8151 a SIGNER_ROLE holder whose account has real code recovers nothing, so claims revert with InvalidSignature. SIGNER_ROLE is administered by DEFAULT_ADMIN_ROLE (getRoleAdmin), which can grantRole/revokeRole or grantRolesInBatch/revokeRolesInBatch. The setup transaction's RoleGranted logs grant DEFAULT_ADMIN_ROLE to 0xe9fe8f50 and SIGNER_ROLE to 0x42a362ff; hasRole confirms both at the block, both have no code, and the setup sender 0x7ccf4750 holds no admin role here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _verifySignature (lines 610-617) and _getSigner (line 651) use ECDSA recovery only.
- Ruled out: a paused contract: paused() is false at the block.
- Ruled out: a claimer with real code: the claimer is checked as msg.sender, not by a signature.
- Ruled out: a signature checked again later: each signed claim is used at once with a per-user nonce.
- Ruled out: the same act without a signature: mint by MINTER_ROLE (the purchase contract) creates tokens another way, but a user's own claim needs the signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
