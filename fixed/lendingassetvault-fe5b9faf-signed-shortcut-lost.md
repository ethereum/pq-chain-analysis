---
id: lendingassetvault-fe5b9faf-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code; that holder can still approve by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe5b9fafa5ea0843505a5862558a68ff48b9215a'
  name: LendingAssetVault
  code: verified
  code_url: https://etherscan.io/address/0xfe5b9fafa5ea0843505a5862558a68ff48b9215a#code
  copies: 7
  family: dbae0b75a84276c2d2cb641b614acb42
  upgradeable: 'no'
  admin: '0x21fe3e26e824783ca7e374355a8d30ae8bbf6e37'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call once your account takes real code; permit signatures stop working.
evidence_level: source
checks:
- id: permit
  source: '0xfe5b9fafa5ea0843505a5862558a68ff48b9215a'
  file: contracts/LendingAssetVault.sol
  line: 42
  has: ERC20Permit(_name)
  says: the vault share token includes ERC20Permit
  for:
  - what
- id: recover
  source: '0xfe5b9fafa5ea0843505a5862558a68ff48b9215a'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 62
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and compares it with the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xfe5b9fafa5ea0843505a5862558a68ff48b9215a'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  lines:
  - 127
  - 130
  has: address owner = _msgSender();
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xfe5b9fafa5ea0843505a5862558a68ff48b9215a'
  fn: totalSupply()(uint256)
  is: '1000'
  says: 1,000 shares exist
  for:
  - what
- id: ownerbal
  call: '0xfe5b9fafa5ea0843505a5862558a68ff48b9215a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x21fe3e26e824783ca7e374355a8d30ae8bbf6e37'
  is: '1000'
  says: the owner holds all shares
  for:
  - what
- id: owner
  call: '0xfe5b9fafa5ea0843505a5862558a68ff48b9215a'
  fn: owner()(address)
  is: '0x21fe3e26e824783ca7e374355a8d30ae8bbf6e37'
  says: the vault owner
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
- who: r-fe5b9faf-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LendingAssetVault inherits OpenZeppelin ERC20Permit (constructor, lines 40-42). permit (ERC20Permit.sol
    lines 44-67) recovers the signer of the EIP-712 permit with ECDSA.recover and reverts unless it equals owner,
    then sets the allowance. ERC20.approve (line 127) sets the same allowance for msg.sender without a signature.
    INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: OZ ERC20Permit.permit compares ECDSA.recover with the owner, and ERC20.approve gives the same allowance by a direct call, so it is PQ-19. The supply and owner-balance claims hold, and INFORMATIONAL migration-notice with liveness impact follows the rules."
  claims: "45dd6334b4edf9f0a3bf5338fcb68437cb8c4340489a034495e35a3e9a25adbe"
related: []
---

## What happens

This lending vault's share token accepts permit approvals signed with ECDSA by the share holder. A holder whose account takes real code can no longer approve by signature (an EIP-7702 delegation keeps working); a direct approve call still does it. It has 1,000 shares, all held by its owner.

## Evidence

- [permit](https://etherscan.io/address/0xfe5b9fafa5ea0843505a5862558a68ff48b9215a#code) recovers the signer with ECDSA and requires it to be the owner; approve does the same from the holder's own address.

## Reviewer notes

### Mechanism

LendingAssetVault inherits OpenZeppelin ERC20Permit (constructor, lines 40-42). permit (ERC20Permit.sol lines 44-67) recovers the signer of the EIP-712 permit with ECDSA.recover and reverts unless it equals owner, then sets the allowance. ERC20.approve (line 127) sets the same allowance for msg.sender without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path: permit asks no signer contract (ERC20Permit.sol lines 61-62).
- Ruled out: a lost right: approve from the holder's own address gives the same allowance (ERC20.sol lines 127-130).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
