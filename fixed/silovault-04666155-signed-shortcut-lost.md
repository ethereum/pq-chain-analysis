---
id: silovault-04666155-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: a holder still approves by a direct call, so nothing is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x04666155e9142ca706413cdecc4e8b76ab4d754c'
  name: SiloVault
  code: verified
  code_url: https://etherscan.io/address/0x04666155e9142ca706413cdecc4e8b76ab4d754c#code
  copies: 5
  family: 65892cad19ebbff5dc865cd229404cd0
  admin: '0x74241123229c92e7c5eeaad5c47dd1a442b2ad12'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders to set allowances with approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: inherit
  source: '0x04666155e9142ca706413cdecc4e8b76ab4d754c'
  file: lib/silo-contracts-v2/silo-vaults/contracts/SiloVault.sol
  line: 40
  has: contract SiloVault is ERC4626, ERC20Permit
  says: the vault's share token includes OpenZeppelin's permit
  for:
  - what
  - whose
- id: permit
  source: '0x04666155e9142ca706413cdecc4e8b76ab4d754c'
  file: lib/silo-contracts-v2/gitmodules/openzeppelin-contracts-5/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 66
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA and approves the holder's shares only when the signer is the holder
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: recover
  source: '0x04666155e9142ca706413cdecc4e8b76ab4d754c'
  file: lib/silo-contracts-v2/gitmodules/openzeppelin-contracts-5/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile and has no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: approve
  source: '0x04666155e9142ca706413cdecc4e8b76ab4d754c'
  file: lib/silo-contracts-v2/gitmodules/openzeppelin-contracts-5/contracts/token/ERC20/ERC20.sol
  lines:
  - 132
  - 136
  has: _approve(owner, spender, value);
  says: approve sets the same allowance for the caller by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x04666155e9142ca706413cdecc4e8b76ab4d754c'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares exist at the block
  for:
  - what
- id: maxdep
  call: '0x04666155e9142ca706413cdecc4e8b76ab4d754c'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '0'
  says: the vault takes no deposits at the block
  for:
  - what
- id: owner
  call: '0x04666155e9142ca706413cdecc4e8b76ab4d754c'
  fn: owner()(address)
  is: '0x74241123229c92e7c5eeaad5c47dd1a442b2ad12'
  says: the vault's owner
  for:
  - notes
- id: owner-code
  code: '0x74241123229c92e7c5eeaad5c47dd1a442b2ad12'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0x74241123229c92e7c5eeaad5c47dd1a442b2ad12'
  min: 44
  says: the owner has sent transactions
  for:
  - notes
- id: roles
  source: '0x04666155e9142ca706413cdecc4e8b76ab4d754c'
  file: lib/silo-contracts-v2/silo-vaults/contracts/SiloVault.sol
  lines:
  - 140
  - 151
  has: sender != owner()
  says: the owner holds the curator and allocator roles that set caps and the supply queue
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
- who: r-04666155, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: the shares'' permit is ECDSA-only and approve stays open'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the shares' permit is ECDSA-only; approve stays open; no shares at the block and the live owner can reopen the vault: PQ-19, INFORMATIONAL."
  claims: "294c1f91eca12a77b93606c2c980374791d9203dd5e64c5f38b757a27f4d099e"
related: []
---

## What happens

This Silo vault's shares accept permit: a holder's ECDSA signature sets an allowance, as approve does by a direct call. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. The vault has no shares and takes no deposits at this block.

## Evidence

- [permit](https://etherscan.io/address/0x04666155e9142ca706413cdecc4e8b76ab4d754c#code) recovers the signer with ECDSA and approves only when it equals the holder.

## Reviewer notes

### Mechanism

SiloVault inherits OpenZeppelin 5 ERC20Permit for its share token (SiloVault.sol line 40). permit (ERC20Permit.sol lines 44-67) hashes the EIP-712 permit, recovers the signer with ECDSA.recover, which calls ecrecover (ECDSA.sol line 142), reverts unless it equals owner, then calls _approve(owner, spender, value). ERC20.approve (ERC20.sol lines 132-136) sets the same allowance for msg.sender without a signature. Under EIP-8151 a holder whose account has real code recovers to nothing, so permit reverts for it; approve and transfer stay open. At block 26,438,999 totalSupply is 0 and maxDeposit is 0, so the vault is dormant; its owner, an account with no code and 44 transactions sent, holds the curator and allocator roles (lines 140-151) and can add markets with submitCap and setSupplyQueue (lines 268, 288), which reopens deposits.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (ERC20Permit.sol lines 61-64).
- Ruled out: another signature check in the vault: SiloVault.sol and its libraries call no other recovery; only ERC20Permit imports ECDSA.
- Ruled out: a path closed for good: the owner is a live account with no code that can set caps and the supply queue.
- Ruled out: a rated issue: permit forwards all gas to the recovery and checks a signature only once, at use; nothing breaks with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
