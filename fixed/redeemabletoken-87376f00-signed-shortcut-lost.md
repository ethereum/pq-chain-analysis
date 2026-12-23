---
id: redeemabletoken-87376f00-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for accounts with real code; holders still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87376f00bb483bfa0d4b9defa13a5f3754e2a280'
  name: RedeemableToken
  code: verified
  code_url: https://etherscan.io/address/0x8e599a9ffc4ae558b38247dfdabfcc50d73bce9e#code
  proxy_of: '0x8e599a9ffc4ae558b38247dfdabfcc50d73bce9e'
  copies: 8
  family: 1269943535ec4aff4455d785e666e7e0
  upgradeable: 'yes'
  admin: '0xd2210ba6dfb72081239d82fb780e4e8be1dc31cd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code; permit stops
  for them.
evidence_level: source
checks:
- id: permit
  source: '0x8e599a9ffc4ae558b38247dfdabfcc50d73bce9e'
  file: lib/yieldnest-vault/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 71
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then approves
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x8e599a9ffc4ae558b38247dfdabfcc50d73bce9e'
  file: lib/yieldnest-vault/lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 158
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: inherits
  source: '0x8e599a9ffc4ae558b38247dfdabfcc50d73bce9e'
  file: lib/yieldnest-vault/src/BaseVault.sol
  line: 62
  has: ERC20PermitUpgradeable
  says: the vault token inherits the OpenZeppelin permit
  for:
  - what
- id: permit-sel
  selector: '0x8e599a9ffc4ae558b38247dfdabfcc50d73bce9e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's runtime code has permit
  for:
  - what
- id: supply
  call: '0x87376f00bb483bfa0d4b9defa13a5f3754e2a280'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-87376f00, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedeemableToken vault behind a proxy (verified): OpenZeppelin permit accepts only an ECDSA signature
    from the owner, no ERC-1271 path; approve stays direct: migration notice, INFORMATIONAL (PQ-19), down from the
    study''s LOW. Not paused; no shares exist yet. The refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit source lines 66-71 require ECDSA.recover == owner; approve lines 155-158 use _msgSender; no override of approve/permit and no isValidSignature in source; supply 0"
  claims: "0d0d1fdaf627456c32daaddd9f05a96d31d485a76b075c183c79cdc85299e516"
related: []
---

## What happens

This vault share token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open. No shares exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x8e599a9ffc4ae558b38247dfdabfcc50d73bce9e#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes the caller as owner.

## Reviewer notes

### Mechanism

The proxy runs RedeemableToken, a BaseStrategy on BaseVault, which inherits ERC20PermitUpgradeable (BaseVault.sol line 62). permit (ERC20PermitUpgradeable.sol lines 49-72) checks the deadline, hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSA.recover and reverts unless it equals owner, then approves. There is no ERC-1271 branch. approve (ERC20Upgradeable.sol lines 155-159) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. At block 26,438,999 totalSupply is 0 and paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 66-68), and no source file of the implementation mentions isValidSignature.
- Ruled out: an override of approve or permit in BaseVault, BaseStrategy or RedeemableToken: none found in their source.
- Ruled out: unused implementation: this address is the proxy users call, and it is initialized (name() returns "Withdrawable ynRWAx").
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile with all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: a team name: the source imports the yieldnest-vault library and names a TERM_REDEEMER_VERSION constant, which does not establish which team deployed or runs it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
