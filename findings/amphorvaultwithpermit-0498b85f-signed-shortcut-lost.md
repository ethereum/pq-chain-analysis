---
id: amphorvaultwithpermit-0498b85f-signed-shortcut-lost
format: 2
title: Amphor vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves its account to real code loses only permit; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0498b85fb4ec85ef5efe82513aa9daf767358a15'
  name: AmphorVaultWithPermit
  code: verified
  code_url: https://etherscan.io/address/0x0498b85fb4ec85ef5efe82513aa9daf767358a15#code
  copies: 3
  family: adbc889d7d2c5e0f387cdd540e8cfe40
  upgradeable: 'no'
  admin: '0x32b0acfbb18c270491cdd124eb104a8d25a182ca'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to use approve, not permit, once their accounts take real code; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x0498b85fb4ec85ef5efe82513aa9daf767358a15'
  file: lib/openzeppelin-contracts-v4.9.3/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 64
  - 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the share owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x0498b85fb4ec85ef5efe82513aa9daf767358a15'
  file: lib/openzeppelin-contracts-v4.9.3/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 139
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: open
  call: '0x0498b85fb4ec85ef5efe82513aa9daf767358a15'
  fn: vaultIsOpen()(bool)
  args: []
  is: true
  says: the vault is open at the block
  for:
  - what
- id: not-paused
  call: '0x0498b85fb4ec85ef5efe82513aa9daf767358a15'
  fn: paused()(bool)
  args: []
  is: false
  says: the vault is not paused at the block
  for:
  - what
- id: supply
  call: '0x0498b85fb4ec85ef5efe82513aa9daf767358a15'
  fn: totalSupply()(uint256)
  args: []
  is: '3000100000000000000000000000000000'
  says: 3,000.1 shares (30 decimals) are outstanding
  for:
  - what
- id: asset
  call: '0x0498b85fb4ec85ef5efe82513aa9daf767358a15'
  fn: asset()(address)
  args: []
  is: '0xb05cabcd99cf9a73b19805edefc5f67ca5d1895e'
  says: the vault's asset token
  for:
  - what
- id: asset-balance
  call: '0xb05cabcd99cf9a73b19805edefc5f67ca5d1895e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0498b85fb4ec85ef5efe82513aa9daf767358a15'
  is: 0
  says: the vault holds none of its asset token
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
- who: r-0498b85f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-149, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AmphorVaultWithPermit: the vault''s share permit accepts only ECDSA, beside a direct approve that
    pause does not block: PQ-19, INFORMATIONAL. Open, not paused, 3,000.1 shares outstanding at the block. The *WithPermit
    deposits call the asset token''s own permit, outside this card. Refuter agreed.'
- who: "reader-149"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ECDSA.recover == owner with no ERC-1271 path (ERC20Permit.sol:64-65) and approve sets the same allowance directly (ERC20.sol:136-139); state checks all ok"
  claims: "dc51911136b21166b2ef0378312378a59e9d098b073e55f638d19fd509e0486c"
related: []
---

## What happens

This Amphor vault issues shares that holders can approve by an ECDSA-signed permit. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve stays open. The vault is open and not paused, with 3,000.1 shares out and none of its asset token held.

## Evidence

- [permit](https://etherscan.io/address/0x0498b85fb4ec85ef5efe82513aa9daf767358a15#code) recovers the signer with ECDSA and requires it to equal the share owner.
- [approve](https://etherscan.io/address/0x0498b85fb4ec85ef5efe82513aa9daf767358a15#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

The vault inherits OpenZeppelin 4.9.3 ERC20Permit for its own shares. permit (ERC20Permit.sol lines 57-67) hashes the EIP-712 permit with the owner's nonce, recovers the signer with ECDSA.recover, which calls ecrecover (ECDSA.sol line 139) with all gas, requires signer == owner and calls _approve. There is no ERC-1271 branch. approve (ERC20.sol lines 136-139) gives the caller's own allowance with no signature, so the act stays open by a direct call. Shares are spent by an allowance in withdraw and redeem through _spendAllowance (AmphorVault.sol line 696). State at the block: vaultIsOpen true, paused false, totalSupply 3,000.1 shares (30 decimals), asset PT-rsETH-27JUN2024 with a vault balance of 0, lastSavedBalance 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for share owners with code: ERC20Permit.permit has none (lines 57-67), and no isValidSignature appears in the verified source.
- Ruled out: a fixed gas amount: ECDSA.recover uses the Solidity ecrecover call (ECDSA.sol line 139), which forwards all gas.
- Ruled out: depositWithPermit and its siblings (AmphorVaultWithPermit.sol line 150) call permit on the asset token, so that recovery runs in the asset's code, not here; the caller can approve the asset itself and call deposit directly.
- Ruled out: a key held by the team: the recovered address must equal the share owner named in the call, so the key is each holder's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
