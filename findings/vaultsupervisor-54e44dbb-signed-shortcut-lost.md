---
id: vaultsupervisor-54e44dbb-signed-shortcut-lost
format: 2
title: Karak signed deposits stop for stakers whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a staker that moves its account to real code loses the signed deposit; a direct deposit stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54e44dbb92dba848ace27f44c0cb4268981ef1cc'
  name: VaultSupervisor
  project: karak
  code: verified
  code_url: https://etherscan.io/address/0x3788f64a0805f3ec777ce26080bb2eeeb29c1199#code
  proxy_of: '0x3788f64a0805f3ec777ce26080bb2eeeb29c1199'
  copies: 1
  upgradeable: 'yes'
  admin: '0x275ac9c64ef372f528f7c87d3a987d1e3d76ca65'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell stakers whose accounts will take real code to deposit by a direct call, not by signature.
evidence_level: source
checks:
- id: recover
  source: '0x3788f64a0805f3ec777ce26080bb2eeeb29c1199'
  file: src/entities/VaultSupervisorLib.sol
  lines:
  - 92
  - 93
  has: if (signer != user) revert InvalidSignature();
  says: the deposit signature is recovered with ECDSA and must be the staker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: with-sig
  source: '0x3788f64a0805f3ec777ce26080bb2eeeb29c1199'
  file: src/VaultSupervisor.sol
  lines:
  - 96
  - 100
  has: return depositInternal(user, user, vault, value, minSharesOut);
  says: depositWithSignature verifies the signatures and deposits the staker's tokens for the staker
  for:
  - what
- id: direct
  source: '0x3788f64a0805f3ec777ce26080bb2eeeb29c1199'
  file: src/VaultSupervisor.sol
  lines:
  - 67
  - 73
  has: return depositInternal(msg.sender, msg.sender, vault, amount, minSharesOut);
  says: deposit takes the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paused
  call: '0x54e44dbb92dba848ace27f44c0cb4268981ef1cc'
  fn: paused()(bool)
  is: true
  says: the supervisor is paused at the block
  for:
  - what
- id: pause-fn
  source: '0x3788f64a0805f3ec777ce26080bb2eeeb29c1199'
  file: src/VaultSupervisor.sol
  lines:
  - 121
  - 124
  has: function pause(bool toPause) external onlyRolesOrOwner(Constants.MANAGER_ROLE) {
  says: the owner or a manager can pause and unpause
  for:
  - what
- id: owner
  call: '0x54e44dbb92dba848ace27f44c0cb4268981ef1cc'
  fn: owner()(address)
  is: '0x275ac9c64ef372f528f7c87d3a987d1e3d76ca65'
  says: the owner of the supervisor
  for:
  - what
- id: timelock
  call: '0x275ac9c64ef372f528f7c87d3a987d1e3d76ca65'
  fn: getMinDelay()(uint256)
  is: 172800
  says: the owner is a timelock contract with a two-day delay
  for:
  - what
- id: vault-owner
  call: '0x2dabcea55a12d73191aece59f508b191fb68adac'
  fn: owner()(address)
  is: '0x54e44dbb92dba848ace27f44c0cb4268981ef1cc'
  says: the first vault is owned by this supervisor
  for:
  - whose
- id: vault-held
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2dabcea55a12d73191aece59f508b191fb68adac'
  is: '526666725892799804148'
  says: that vault holds about 526.67 weETH
  for:
  - whose
- id: domain
  source: '0x3788f64a0805f3ec777ce26080bb2eeeb29c1199'
  file: src/entities/VaultSupervisorLib.sol
  line: 83
  has: Karak_Vault_Sup
  says: the signing domain names Karak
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
- who: r57-54e44dbb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Karak VaultSupervisor proxy running 0x3788f64a: depositWithSignature reverts unless ECDSA recovers
    the staker, no ERC-1271 or code-size branch; deposit takes the caller''s tokens with no signature. Paused at
    the block; the owner (a 172,800 s timelock) or a manager can resume. Re-rated LOW to INFORMATIONAL, PQ-19; project
    karak; whose cites the first of 48 vaults (about 526.67 weETH). Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: depositWithSignature requires recovered staker, no 1271 or code-size branch; deposit direct; state stated: paused, timelock owner or manager can resume"
  claims: "d8e074886a481d4810ec9d668b5afe41a97146c69751abe2ac6ad9090477dd50"
related: []
---

## What happens

Karak's vault supervisor deposits a staker's tokens on that staker's ECDSA signature, or by the staker's direct call. A staker whose account takes real code loses the signed path; an EIP-7702 delegation keeps working. Deposits are paused at this block; the owner, a timelock, can resume them.

## Evidence

- [verifyVaultSign](https://etherscan.io/address/0x3788f64a0805f3ec777ce26080bb2eeeb29c1199#code) recovers the deposit signature with ECDSA and reverts unless it is the staker.
- [deposit](https://etherscan.io/address/0x3788f64a0805f3ec777ce26080bb2eeeb29c1199#code) takes the caller's own tokens with no signature.

## Reviewer notes

### Mechanism

depositWithSignature (VaultSupervisor.sol, lines 86-100) calls VaultSupervisorLib.verifySignatures with the staker's nonce, then depositInternal(user, user, ...). verifySignatures (lib lines 44-70) first tries the asset's permit and falls back to an existing allowance, then verifyVaultSign (lines 72-94) builds an EIP-712 hash under the domain Karak_Vault_Sup and requires ECDSA.recover(...) == user, else InvalidSignature. Under EIP-8151 the recovery of an account with real code returns nothing, so the call reverts. deposit and depositAndGimmie (lines 67-84) deposit msg.sender's own tokens with no signature. All three and depositInternal carry whenNotPaused; paused() is true at the block. pause(bool) (line 121) is callable by the owner or MANAGER_ROLE; the owner is a timelock contract with a 172,800-second delay. The proxy itself holds nothing; its 48 child vaults hold stakers' assets (the first vault holds 526.67 weETH and its owner is this supervisor).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for stakers with code: verifyVaultSign has none (lib lines 78-94), so this is not a not-affected case.
- Ruled out: path closed for good: the pause is lifted by pause(false), callable by the owner (a timelock contract with code) or a manager; the managers are not read (logs).
- Ruled out: a rated issue: the signature is checked in the same call that uses it, and ECDSA.recover forwards all gas to the precompile, so nothing breaks with nobody migrating.
- Ruled out: unused implementation: this address is the EIP-1967 proxy with its own owner and 48 vaults, not the implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
