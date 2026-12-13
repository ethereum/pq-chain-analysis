---
id: flockerzpollv4-fce386ff-rotate-signer-before-migrating
format: 2
title: Flockerz poll signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0xfce386ff7552f5aa1752a49449ad4532f2c39fcf"
  name: "FlockerzPollV4"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8c1384ee2dbfb000a736ac1b225609e9c428887c#code
  proxy_of: "0x8c1384ee2dbfb000a736ac1b225609e9c428887c"
  copies: 2
  family: caa66f09ce07af8b805984050de98d4d
  upgradeable: "yes"
  admin: "0x7e2cbcf654276493eb4dcf183ca039585a9e4226"
value:
  usd: 0
  whose:
  basis: held
activity: {}
impact: liveness
action: Grant SIGNER_ROLE to a new key and revoke the old one before the signer's account moves to real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0xfce386ff7552f5aa1752a49449ad4532f2c39fcf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008c1384ee2dbfb000a736ac1b225609e9c428887c'
  says: the proxy's EIP-1967 slot names its implementation 0x8c1384ee
  for:
  - what
- id: verify
  source: '0x8c1384ee2dbfb000a736ac1b225609e9c428887c'
  file: contracts/FlockerzPollV4.sol
  lines:
  - 384
  - 388
  has: SIGNER_ROLE,
  says: _verifySignature requires the recovered address to hold SIGNER_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x8c1384ee2dbfb000a736ac1b225609e9c428887c'
  file: contracts/ECDSALib.sol
  line: 33
  has: return ecrecover(hash, v, r, s);
  says: the signature is recovered with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: f-init
  source: '0x8c1384ee2dbfb000a736ac1b225609e9c428887c'
  file: contracts/FlockerzPollV4.sol
  line: 157
  has: if (!_verifySignature(encodedData, signature))
  says: initiatePoll checks the signature
  for:
  - what
- id: f-pub
  source: '0x8c1384ee2dbfb000a736ac1b225609e9c428887c'
  file: contracts/FlockerzPollV4.sol
  line: 227
  has: if (!_verifySignature(encodedData, signature))
  says: publishPolls checks the signature
  for:
  - what
- id: f-end
  source: '0x8c1384ee2dbfb000a736ac1b225609e9c428887c'
  file: contracts/FlockerzPollV4.sol
  line: 258
  has: if (!_verifySignature(encodedData, signature))
  says: endPoll checks the signature
  for:
  - what
- id: f-ref
  source: '0x8c1384ee2dbfb000a736ac1b225609e9c428887c'
  file: contracts/FlockerzPollV4.sol
  line: 446
  has: if (!_verifySignature(encodedData, signature))
  says: refundPoll checks the signature
  for:
  - what
- id: claim
  source: '0x8c1384ee2dbfb000a736ac1b225609e9c428887c'
  file: contracts/FlockerzPollV4.sol
  lines:
  - 308
  - 314
  has: MerkleProof.verify(
  says: claimReward checks a merkle proof, not a signature
  for:
  - what
- id: roleadmin
  call: '0xfce386ff7552f5aa1752a49449ad4532f2c39fcf'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
  - justification
- id: grant
  source: '0x8c1384ee2dbfb000a736ac1b225609e9c428887c'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 143
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin can grant it
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0x8c1384ee2dbfb000a736ac1b225609e9c428887c'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 158
  has: function revokeRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke it
  for:
  - action
  - evidence-2
- id: admin-default
  call: '0xfce386ff7552f5aa1752a49449ad4532f2c39fcf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x6ef26485e94fa31b821d7bff97a767d1481ad332'
  is: true
  says: 0x6ef2…d332 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: admin-adminrole
  call: '0xfce386ff7552f5aa1752a49449ad4532f2c39fcf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x6ef26485e94fa31b821d7bff97a767d1481ad332'
  is: true
  says: 0x6ef2…d332 also holds ADMIN_ROLE
  for:
  - what
- id: signer
  call: '0xfce386ff7552f5aa1752a49449ad4532f2c39fcf'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0xdc4606ad6095b39f422d6c614e2f21a5d3f78a50'
  is: true
  says: 0xdc46…8a50 holds SIGNER_ROLE
  for:
  - action
  - what
- id: signer-code
  code: '0xdc4606ad6095b39f422d6c614e2f21a5d3f78a50'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: paused
  call: '0xfce386ff7552f5aa1752a49449ad4532f2c39fcf'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: granted-at-deploy
  logs: '0xfce386ff7552f5aa1752a49449ad4532f2c39fcf'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0x000000000000000000000000dc4606ad6095b39f422d6c614e2f21a5d3f78a50'
  from: 22315937
  to: 22315937
  count: 1
  says: the signer role was granted to 0xdc4606ad at deployment
  for:
  - what
- id: flock-held
  call: '0xb33d999469a7e6b9ebc25a3a05248287b855ed46'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfce386ff7552f5aa1752a49449ad4532f2c39fcf'
  is: '510880000000000000000'
  says: the poll holds 510.88 FLOCK at the block
  for:
  - what
- id: flock-decimals
  call: '0xb33d999469a7e6b9ebc25a3a05248287b855ed46'
  fn: decimals()(uint8)
  is: 18
  says: FLOCK has 18 decimals
  for:
  - what
- id: flock-symbol
  call: '0xb33d999469a7e6b9ebc25a3a05248287b855ed46'
  fn: symbol()(string)
  is: FLOCK
  says: the token 0xb33d…eD46 names itself FLOCK
  for:
  - what
- id: withdraw
  source: '0x8c1384ee2dbfb000a736ac1b225609e9c428887c'
  file: contracts/FlockerzPollV4.sol
  lines:
  - 359
  - 368
  has: onlyRole(ADMIN_ROLE)
  says: withdraw lets an ADMIN_ROLE holder send the contract's FLOCK to the beneficiary
  for:
  - what
sources:
- study: eip-8151-impact
  who: "skylenet:T-01a265ec-def8-7538-8429-73d9581909d5"
  date: 2026-12-11
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a265ec-def8-7538-8429-73d9581909d5, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checks at the block: all four poll calls recover by plain ecrecover against SIGNER_ROLE; not paused; the deploy-time signer still holds it; the admin can rotate; 510.88 FLOCK read"
  claims: "7ed596022f7cf8534a52a752913727c893bc480409517cbbfaf9cd724816925e"
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature (FlockerzPollV4.sol:384-388) needs hasRole(SIGNER_ROLE) on a plain ecrecover (ECDSALib:33); signer held, not paused, admin can grantRole/revokeRole."
  claims: "4038ed1a4c24368ebc9769427ff1fd7c8fe1b40dcbbb7e93ac48b412febb6484"
related:
- flockerzpollv4-6cdd0204-rotate-signer-before-migrating
---

## What happens

Creating, publishing, ending and refunding a poll need an ECDSA signature from a signer-role holder, granted at deployment and still held. It is not paused. If that account takes real code, these calls fail; an EIP-7702 delegation keeps working. Claims need no signature. It holds 510.88 FLOCK.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x8c1384ee2dbfb000a736ac1b225609e9c428887c#code) accepts a signature only if the ECDSA-recovered address holds the signer role.
- The [admin](https://etherscan.io/address/0x6ef26485e94fa31b821d7bff97a767d1481ad332) holds the role that grants and revokes the signer role.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 implementation slot names 0x8c1384ee (impl-slot), whose verified source holds the signed path: initiatePoll, publishPolls, endPoll and refundPoll call _verifySignature (lines 380-389, check verify), which recovers the hash with plain ecrecover (ECDSALib line 33, check recover) and requires hasRole(SIGNER_ROLE, recovered); there is no ERC-1271 path. SIGNER_ROLE's admin is DEFAULT_ADMIN_ROLE (roleadmin), whose holder 0x6ef26485e94fa31b821d7bff97a767d1481ad332 (admin-default, admin-adminrole) can grantRole/revokeRole (AccessControlUpgradeable lines 143, 158, checks grant/revoke). At the block SIGNER_ROLE is held by 0xdc4606ad6095b39f422d6c614e2f21a5d3f78a50 (signer), which has no code (signer-code) and was granted the role in the deployment block (granted-at-deploy). The contract is not paused (paused) and holds 510.88 FLOCK (flock-held, flock-decimals, flock-symbol); claimReward needs a merkle proof, not a signature (claim), and ADMIN_ROLE can withdraw that FLOCK to the beneficiary (withdraw).

### Checks

- Header facts: this address alone, at block 26,438,999 (tools/new_finding.py read the EIP-1967 implementation and admin slots, both source pages verified, 0.00 ETH and no priced token).
- The signed path and its ECDSA recovery are read from this implementation's own verified source, at the lines the checks cite.
- Roles: the RoleGranted log of the deployment block names the signer; hasRole re-read the signer and both admin roles at the block.
- Holdings: the explorer lists one token for this address, FLOCK; its balance, decimals and symbol are read at the block. It holds no ETH.
- Ruled out: a paused path: paused() is false at the block.
- Ruled out: funds locked by a dead signed path: claimReward needs no signature and ADMIN_ROLE can withdraw the FLOCK.

### History

- 2026-12-11: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-11: judged from the reviewed card of the same code, task #1894; the parent card states the family and the two copies.
- 2026-12-12: #1971: re-read at the block through the gateway; dropped the code-hash and family/runner-table claims from the notes (no check kind backs a hash), rewrote the Mechanism and Checks to this address's own checks only.
- 2026-12-12: #1971: second reader confirmed after an independent reviewer pass.
