---
id: bonorepresentaciondigital-cb2a349d-signed-shortcut-lost
format: 2
title: AL29 token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb2a349dd84c8fb6fd3614d33b78792e9090d8db'
  name: BonoRepresentacionDigital
  project: ripio
  code: verified
  code_url: https://etherscan.io/address/0xa97c5c106a96be7a4b38a64e59279a109ba1d817#code
  proxy_of: '0xa97c5c106a96be7a4b38a64e59279a109ba1d817'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell allowlisted holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xa97c5c106a96be7a4b38a64e59279a109ba1d817'
  file: BonoRepresentacionDigital.sol
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner named in the call
  lines:
  - 5546
  - 5548
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xa97c5c106a96be7a4b38a64e59279a109ba1d817'
  file: BonoRepresentacionDigital.sol
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  line: 5551
  for:
  - what
- id: zero-recovery
  source: '0xa97c5c106a96be7a4b38a64e59279a109ba1d817'
  file: BonoRepresentacionDigital.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: a zero recovery is mapped to InvalidSignature
  lines:
  - 5448
  - 5450
  for:
  - what
- id: zero-revert
  source: '0xa97c5c106a96be7a4b38a64e59279a109ba1d817'
  file: BonoRepresentacionDigital.sol
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() on InvalidSignature
  line: 5473
  for:
  - what
- id: approve
  source: '0xa97c5c106a96be7a4b38a64e59279a109ba1d817'
  file: BonoRepresentacionDigital.sol
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  lines:
  - 1841
  - 1843
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allow-gate
  source: '0xa97c5c106a96be7a4b38a64e59279a109ba1d817'
  file: BonoRepresentacionDigital.sol
  has: if (!allowed(owner)) revert ERC20Disallowed(owner);
  says: every approval, by permit or approve, needs the owner to be allowlisted
  line: 5628
  for:
  - what
- id: mint
  source: '0xa97c5c106a96be7a4b38a64e59279a109ba1d817'
  file: BonoRepresentacionDigital.sol
  has: function mint(address to, uint256 amount) public onlyRole(MINTER_ROLE) {
  says: holders of MINTER_ROLE mint new tokens
  lines:
  - 5713
  - 5714
  for:
  - what
- id: upgrade
  source: '0xa97c5c106a96be7a4b38a64e59279a109ba1d817'
  file: BonoRepresentacionDigital.sol
  has: onlyRole(UPGRADER_ROLE)
  says: upgrades are gated by UPGRADER_ROLE
  lines:
  - 5717
  - 5720
  for:
  - notes
- id: team
  source: '0xa97c5c106a96be7a4b38a64e59279a109ba1d817'
  file: BonoRepresentacionDigital.sol
  has: /// @custom:security-contact security@ripio.com
  says: the verified source names Ripio as its security contact
  line: 5650
  for:
  - project
  - what
- id: name
  call: '0xcb2a349dd84c8fb6fd3614d33b78792e9090d8db'
  fn: name()(string)
  is: AL29 Representacion Digital
  says: the token's name
  for:
  - what
- id: symbol
  call: '0xcb2a349dd84c8fb6fd3614d33b78792e9090d8db'
  fn: symbol()(string)
  is: wAL29rd
  says: the token's symbol
  for:
  - notes
- id: supply
  call: '0xcb2a349dd84c8fb6fd3614d33b78792e9090d8db'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: paused
  call: '0xcb2a349dd84c8fb6fd3614d33b78792e9090d8db'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - notes
- id: impl
  storage: '0xcb2a349dd84c8fb6fd3614d33b78792e9090d8db'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a97c5c106a96be7a4b38a64e59279a109ba1d817'
  says: the proxy runs the verified BonoRepresentacionDigital implementation
  for:
  - evidence-1
- id: r-allowed
  call: '0xcb2a349dd84c8fb6fd3614d33b78792e9090d8db'
  fn: allowed(address)(bool)
  args:
  - '0x5ca3f8eeba12d83408fc097c2dad79212456f20f'
  is: 'true'
  says: the role holder 0x5ca3...f20f is allowlisted
  for:
  - notes
- id: r-code
  code: '0x5ca3f8eeba12d83408fc097c2dad79212456f20f'
  is: empty
  says: 0x5ca3...f20f has no code
  for:
  - what
- id: r-nonce
  nonce: '0x5ca3f8eeba12d83408fc097c2dad79212456f20f'
  is: 185
  says: 0x5ca3...f20f has sent 185 transactions
  for:
  - what
- id: role-admin
  call: '0xcb2a349dd84c8fb6fd3614d33b78792e9090d8db'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x5ca3f8eeba12d83408fc097c2dad79212456f20f'
  is: 'true'
  says: 0x5ca3...f20f holds DEFAULT_ADMIN_ROLE (0x00)
  for:
  - notes
- id: role-pauser
  call: '0xcb2a349dd84c8fb6fd3614d33b78792e9090d8db'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  - '0x5ca3f8eeba12d83408fc097c2dad79212456f20f'
  is: 'true'
  says: 0x5ca3...f20f holds PAUSER_ROLE (keccak256("PAUSER_ROLE"))
  for:
  - notes
- id: role-minter
  call: '0xcb2a349dd84c8fb6fd3614d33b78792e9090d8db'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x5ca3f8eeba12d83408fc097c2dad79212456f20f'
  is: 'true'
  says: 0x5ca3...f20f holds MINTER_ROLE (keccak256("MINTER_ROLE"))
  for:
  - what
- id: role-upgrader
  call: '0xcb2a349dd84c8fb6fd3614d33b78792e9090d8db'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x5ca3f8eeba12d83408fc097c2dad79212456f20f'
  is: 'true'
  says: 0x5ca3...f20f holds UPGRADER_ROLE (keccak256("UPGRADER_ROLE"))
  for:
  - notes
- id: role-allowlist
  call: '0xcb2a349dd84c8fb6fd3614d33b78792e9090d8db'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x26a560d834a19637eccba4611bbc09fb32970bb627da0a70f14f83fdc9822cbc'
  - '0x5ca3f8eeba12d83408fc097c2dad79212456f20f'
  is: 'true'
  says: 0x5ca3...f20f holds ALLOWLIST_ROLE (keccak256("ALLOWLIST_ROLE"))
  for:
  - notes
- id: copy-gd30
  storage: '0x879c0277bd8deed9026569925cc090c3d6fff209'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a97c5c106a96be7a4b38a64e59279a109ba1d817'
  says: 0x879c0277bd8deed9026569925cc090c3d6fff209 runs the same implementation
  for:
  - notes
- id: copy-gd30-name
  call: '0x879c0277bd8deed9026569925cc090c3d6fff209'
  fn: name()(string)
  is: GD30 Representacion Digital
  says: 0x879c0277bd8deed9026569925cc090c3d6fff209 is GD30 Representacion Digital
  for:
  - notes
- id: copy-ae38
  storage: '0xd6a329679f6ecb202295a9481bd4cd017c2a2e8d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a97c5c106a96be7a4b38a64e59279a109ba1d817'
  says: 0xd6a329679f6ecb202295a9481bd4cd017c2a2e8d runs the same implementation
  for:
  - notes
- id: copy-ae38-name
  call: '0xd6a329679f6ecb202295a9481bd4cd017c2a2e8d'
  fn: name()(string)
  is: AE38 Representacion Digital
  says: 0xd6a329679f6ecb202295a9481bd4cd017c2a2e8d is AE38 Representacion Digital
  for:
  - notes
- id: copy-gd35
  storage: '0xe31c664db2f20d451f162645a9d4c72a1ffb3d60'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a97c5c106a96be7a4b38a64e59279a109ba1d817'
  says: 0xe31c664db2f20d451f162645a9d4c72a1ffb3d60 runs the same implementation
  for:
  - notes
- id: copy-gd35-name
  call: '0xe31c664db2f20d451f162645a9d4c72a1ffb3d60'
  fn: name()(string)
  is: GD35 Representacion Digital
  says: 0xe31c664db2f20d451f162645a9d4c72a1ffb3d60 is GD35 Representacion Digital
  for:
  - notes
- id: copy-gd41
  storage: '0x31a03c1baee6cca0f481952f756e42ca74d4b977'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a97c5c106a96be7a4b38a64e59279a109ba1d817'
  says: 0x31a03c1baee6cca0f481952f756e42ca74d4b977 runs the same implementation
  for:
  - notes
- id: copy-gd41-name
  call: '0x31a03c1baee6cca0f481952f756e42ca74d4b977'
  fn: name()(string)
  is: GD41 Representacion Digital
  says: 0x31a03c1baee6cca0f481952f756e42ca74d4b977 is GD41 Representacion Digital
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcb2a349dd84c8fb6fd3614d33b78792e9090d8db'
  is: '0'
  says: the token holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-cb2a349d, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Ripio AL29 Representacion Digital proxy 0xcb2a (added in review; same implementation as the 0x31a0
    card): permit is ECDSA only, no ERC-1271; approve stays open to allowlisted holders (PQ-19). Dormant: totalSupply
    0, not paused, no ETH; the minter 0x5ca3 (no code, 185 txs; hasRole for all five roles) can mint. whose empty.
    INFORMATIONAL, liveness. The refuter agreed, having checked every value is this token''s own.'
- who: "reader-60"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code plus pinned allowlist, supply and role checks establish PQ-19; the other finding covers a different proxy address."
  claims: "aea33ffb55ee28d3a81684f354332f6aeb50ec6e7b991f7a2d39d64fcb1b476c"
related: []
---

## What happens

Ripio's AL29 Representacion Digital token lets an allowlisted holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. It has no supply today; its minter can still mint.

## Evidence

- [permit](https://etherscan.io/address/0xa97c5c106a96be7a4b38a64e59279a109ba1d817#code) reverts unless ECDSA recovers the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy runs the verified BonoRepresentacionDigital implementation (EIP-1967 slot). permit (lines 5529-5552) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers it with ECDSA.recover (line 5546) and reverts with ERC2612InvalidSigner unless the signer is the owner, then calls _approve, whose allowlist override (line 5628) requires the owner to be allowlisted. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; tryRecover maps zero to InvalidSignature (lines 5448-5450) and recover reverts with ECDSAInvalidSignature() (line 5473). There is no ERC-1271 branch. approve (lines 1841-1843) sets the same allowance for the caller with no signature, behind the same allowlist check, so the act stays open by a direct call. State at the block: not paused, totalSupply 0. 0x5ca3...f20f holds DEFAULT_ADMIN_ROLE, PAUSER_ROLE, MINTER_ROLE, UPGRADER_ROLE and ALLOWLIST_ROLE, is allowlisted, has no code and has sent 185 transactions. mint (lines 5713-5714) is gated by MINTER_ROLE, so the token is dormant and its minter can start it; permit already works for an allowlisted account. Upgrades are gated by UPGRADER_ROLE (lines 5717-5720).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 5529-5552); ECDSA.recover reverts on a zero recovery.
- Ruled out: a rated issue: the recovery forwards all gas and permit uses the signature in the same call, so nothing breaks with nobody migrating.
- Ruled out: a closed path: the token is not paused, and 0x5ca3...f20f, an account with no code that has sent 185 transactions, holds DEFAULT_ADMIN_ROLE, PAUSER_ROLE, MINTER_ROLE, UPGRADER_ROLE and ALLOWLIST_ROLE.
- Ruled out: holders at stake: totalSupply is 0 at the block, so no holder has a balance; the token holds no ETH.
- Ruled out: copies: 0x31a0...b977 (GD41, its own card), 0x879c...f209 (GD30), 0xe31c...3d60 (GD35) and 0xd6a3...2e8d (AE38) Representacion Digital run the same implementation with their own state; they are not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
