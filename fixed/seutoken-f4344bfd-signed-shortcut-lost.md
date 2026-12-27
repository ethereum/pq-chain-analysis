---
id: seutoken-f4344bfd-signed-shortcut-lost
format: 2
title: SEU token holders lose permit once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for a holder whose account takes real code; approve still works, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4344bfdf0064b6366d7999f01d76557b2b29e6f'
  name: SEUToken
  code: verified
  code_url: https://etherscan.io/address/0xf4344bfdf0064b6366d7999f01d76557b2b29e6f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve themselves, instead of signing a permit, before their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xf4344bfdf0064b6366d7999f01d76557b2b29e6f'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the typed permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-eq
  source: '0xf4344bfdf0064b6366d7999f01d76557b2b29e6f'
  file: node_modules/@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 65
  - 67
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the owner, and then sets the allowance
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0xf4344bfdf0064b6366d7999f01d76557b2b29e6f'
  file: node_modules/@openzeppelin/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 139
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: supply
  call: '0xf4344bfdf0064b6366d7999f01d76557b2b29e6f'
  fn: totalSupply()(uint256)
  is: 0
  says: no SEU exists at the block
  for:
  - what
- id: mint-eco
  source: '0xf4344bfdf0064b6366d7999f01d76557b2b29e6f'
  file: contracts/SEUToken.sol
  line: 87
  has: function mintEcosystemFunds(address to, uint256 amount) external onlyRole(DEFAULT_ADMIN_ROLE) whenNotPaused
    nonReentrant {
  says: the admin role can mint ecosystem funds while the token is not paused
  for:
  - what
- id: admin-role
  call: '0xf4344bfdf0064b6366d7999f01d76557b2b29e6f'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2fb355b99b2060e42db50d99393d00f47a41d322'
  is: true
  says: the deployer's admin key still holds the admin role
  for:
  - what
- id: admin-live
  nonce: '0x2fb355b99b2060e42db50d99393d00f47a41d322'
  min: 41
  says: the admin key has sent transactions
  for:
  - what
- id: not-decentralized
  call: '0xf4344bfdf0064b6366d7999f01d76557b2b29e6f'
  fn: decentralized()(bool)
  is: false
  says: admin minting is not yet switched off
  for:
  - what
- id: not-paused
  call: '0xf4344bfdf0064b6366d7999f01d76557b2b29e6f'
  fn: paused()(bool)
  is: false
  says: the token is not paused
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
- who: r-f4344bfd, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: permit is ECDSA-only and approve stays open'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only and approve stays open; supply is zero but the live admin can mint: PQ-19, INFORMATIONAL."
  claims: "94aebe89bd4142da54add57f66b42b4e19b6427d2c45454767f66ba071ace7b0"
related: []
---

## What happens

SEU lets a holder approve a spender by a signed permit or by calling approve itself. A holder whose account takes real code can no longer sign a permit; approve still works, and an EIP-7702 delegation keeps working. No SEU exists at the block: the supply is zero, and the admin key can still mint.

## Evidence

- [permit](https://etherscan.io/address/0xf4344bfdf0064b6366d7999f01d76557b2b29e6f#code) recovers the signature with ECDSA and reverts unless it is the owner; approve takes a direct call.

## Reviewer notes

### Mechanism

SEUToken inherits OpenZeppelin ERC20Permit (draft-ERC20Permit import). permit (ERC20Permit.sol lines 49-68) builds the EIP-712 hash, recovers the signer with ECDSA.recover and requires signer == owner, then calls _approve. There is no ERC-1271 branch. Under EIP-8151 an owner whose account has real code recovers to nothing, so permit reverts for it; ERC20.approve (lines 136-139) sets the same allowance from a direct call. The token is not a proxy and has no upgrade path. At the block totalSupply is 0; the constructor granted DEFAULT_ADMIN_ROLE and PAUSER_ROLE to 0x2fb355b99b2060e42db50d99393d00f47a41d322 (RoleGranted logs in its deployment block 24,313,991), which still holds the admin role, is an account without code and has sent 41 transactions. That role can mint ecosystem and treasury funds (lines 87-113) while the token is not decentralized and not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20Permit.sol lines 57-67), and the source imports no SignatureChecker.
- Ruled out: a lock: approve gives the same allowance without a signature (ERC20.sol lines 136-139), and transfers need no signature.
- Ruled out: an effect with nobody migrating: no recovery with a fixed gas amount; ECDSA.recover uses the ecrecover precompile with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
