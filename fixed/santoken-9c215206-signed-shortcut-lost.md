---
id: santoken-9c215206-signed-shortcut-lost
format: 2
title: Angle sanUSDC_EUR permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c215206da4bf108ae5aeef9da7cad3352a36dad'
  name: SanToken
  project: angle
  code: verified
  code_url: https://etherscan.io/address/0x04437e94af860afbb0429a7d36b9c00a5a5173b9#code
  proxy_of: '0x04437e94af860afbb0429a7d36b9c00a5a5173b9'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1d941ef0d3bba4ad67dbfbcee5262f4cee53a32b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: proxy-impl
  storage: '0x9c215206da4bf108ae5aeef9da7cad3352a36dad'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000004437e94af860afbb0429a7d36b9c00a5a5173b9'
  says: the proxy runs the SanToken implementation 0x04437e94
  for:
  - evidence-1
- id: permit-recover
  source: '0x04437e94af860afbb0429a7d36b9c00a5a5173b9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 62
  - 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA, requires it to equal the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0x04437e94af860afbb0429a7d36b9c00a5a5173b9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 56
  - 58
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's only guards before the recovery are the deadline and the owner's nonce
  for:
  - what
- id: ecrecover
  source: '0x04437e94af860afbb0429a7d36b9c00a5a5173b9'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x04437e94af860afbb0429a7d36b9c00a5a5173b9'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 137
  - 140
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x04437e94af860afbb0429a7d36b9c00a5a5173b9'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no ERC-1271 selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x04437e94af860afbb0429a7d36b9c00a5a5173b9'
  has: 20c13b0b
  absent: true
  says: the implementation's runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
- id: permit-sel
  selector: '0x04437e94af860afbb0429a7d36b9c00a5a5173b9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed implementation code
  for:
  - notes
- id: name
  call: '0x9c215206da4bf108ae5aeef9da7cad3352a36dad'
  fn: name()(string)
  is: sanUSDC_EUR
  says: the token's name at the block
  for:
  - what
- id: supply
  call: '0x9c215206da4bf108ae5aeef9da7cad3352a36dad'
  fn: totalSupply()(uint256)
  is: '28216102466'
  says: 28,216.102466 sanUSDC_EUR are outstanding at the block, so holders exist
  for:
  - what
- id: admin-owner
  call: '0x1d941ef0d3bba4ad67dbfbcee5262f4cee53a32b'
  fn: owner()(address)
  is: '0xdC4e6DFe07EFCa50a197DF15D9200883eF4Eb1c8'
  says: the proxy admin has a set owner at the block
  for:
  - notes
- id: team
  source: '0x04437e94af860afbb0429a7d36b9c00a5a5173b9'
  file: contracts/sanToken/SanToken.sol
  line: 14
  has: '@author Angle Core Team'
  says: 'the verified source names the team: Angle Core Team'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9c215206, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Angle sanUSDC_EUR proxy: permit accepts only ECDSA, no ERC-1271; a holder whose account takes real
    code loses permit and keeps approve. INFORMATIONAL PQ-19; live (only deadline and nonce guard it). Refuter agreed;
    no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only with just deadline and nonce guards, so live (draft-ERC20PermitUpgradeable.sol:56-65); approve does the same act directly (ERC20Upgradeable.sol:137-140)"
  claims: "0f2224a98f51720cb1328a9895dfe2c2e1704b47b312dae2d9c6866a7f336e3c"
related: []
---

## What happens

Angle's sanUSDC_EUR token lets a holder approve a spender with an ECDSA-signed permit, guarded only by a deadline and a nonce, or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x04437e94af860afbb0429a7d36b9c00a5a5173b9#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation is SanToken (0x04437e94), Angle's sanUSDC_EUR with 6 decimals and 28,216.102466 tokens outstanding at the block. permit (draft-ERC20PermitUpgradeable.sol lines 47-66) requires block.timestamp <= deadline, hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with ECDSAUpgradeable.recover (ecrecover at ECDSAUpgradeable.sol line 170; a zero result is an error and recover reverts) and requires it to equal the owner (line 63), then calls _approve. No flag, pause or phase guards permit: SanToken adds none and approve does not reach _beforeTokenTransfer. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it; an EIP-7702 delegation still recovers. approve (ERC20Upgradeable.sol lines 137-140) sets msg.sender's allowance with no signature, so the same act stays open by a direct call. The proxy admin 0x1d941ef0 (owner 0xdC4e6DFe) can upgrade the implementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas; the dossier records no replay or real transaction of this address, so no sender-gas-limit claim is made.
- Ruled out: a pause or phase that closes permit: SanToken overrides nothing in permit or approve; only StableMaster-gated mint and burn functions are added.
- Ruled out: a signature another party relies on: a permit only sets an allowance, and the holder can void an outstanding one by approving again or moving its balance.
- Ruled out: an unused implementation: this address is the proxy users call, and its supply is non-zero at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
