---
id: silo-8c6564ad-signed-shortcut-lost
format: 2
title: Silo bUSDC-3009 share permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8c6564ad2f1728a0e024dbdbfe8108680b909008'
  name: Silo
  code: verified
  code_url: https://etherscan.io/address/0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe#code
  proxy_of: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  copies: 107
  family: 1af4e4cf3d313c7d4f5903959841de8b
value:
  usd: 31223
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts take real code to call approve directly; a 7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: clone
  bytecode: '0x8c6564ad2f1728a0e024dbdbfe8108680b909008'
  has: 363d3d373d3d3d363d731f39ed01ac23a1abc4038e87291d4e9ff599b7fe5af4
  says: this address is an EIP-1167 clone of Silo 0x1f39ed01
  for:
  - notes
- id: name
  call: '0x8c6564ad2f1728a0e024dbdbfe8108680b909008'
  fn: name()(string)
  is: 'Silo Finance Borrowable USDC Deposit, SiloId: 3009'
  says: this clone's own share token name
  for:
  - what
- id: supply
  call: '0x8c6564ad2f1728a0e024dbdbfe8108680b909008'
  fn: totalSupply()(uint256)
  is: 30535066217672
  says: 30,535,066,217,672 share units are held by depositors
  for:
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8c6564ad2f1728a0e024dbdbfe8108680b909008'
  is: 31230594753
  says: the Silo holds 31,230,594,753 USDC units
  for:
  - what
- id: permit-recover
  source: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  file: gitmodules/openzeppelin-contracts-upgradeable-5/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  file: gitmodules/openzeppelin-contracts-upgradeable-5/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 67
  - 71
  has: _approve(owner, spender, value);
  says: permit reverts unless the signer is the owner, then sets the owner's allowance
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  file: silo-core/contracts/utils/ShareToken.sol
  lines:
  - 158
  - 167
  has: result = ERC20Upgradeable.approve(spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x8c6564ad2f1728a0e024dbdbfe8108680b909008'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: approve from a plain address succeeds at the block
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the implementation's code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe'
  has: 20c13b0b
  absent: true
  says: the legacy ERC-1271 selector is not in the implementation's code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover (OZ5 ERC20PermitUpgradeable.sol:66) and requires owner; approve (ShareToken.sol:158-167) stays open; no ERC-1271; fits PQ-19."
  claims: "0f0a6ad7f13ee50f937e685bc49f860d6bea7a3dc1a2220b401ca7cd870894ed"
related: []
---

## What happens

This Silo's USDC deposit share (bUSDC-3009) lets a holder grant an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. It holds USDC for depositors.

## Evidence

- [permit](https://etherscan.io/address/0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

This address is an EIP-1167 clone of Silo 0x1f39ed01ac23a1abc4038e87291d4e9ff599b7fe. Silo inherits ShareToken, an OpenZeppelin 5 ERC20PermitUpgradeable. permit recovers the signer with ECDSA.recover (line 66), reverts unless it is owner and sets the allowance (line 71). Under EIP-8151 recovery returns nothing for an owner whose account has real code. approve (ShareToken.sol lines 158-167) sets the caller's allowance with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 107 addresses run this code.
- Ruled out: an ERC-1271 path for a holder with code: neither selector is in the implementation's code.
- Ruled out: a fixed gas amount: ECDSA.recover forwards all gas.
- Ruled out: not in use: the share supply is non-zero and the Silo holds USDC at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
