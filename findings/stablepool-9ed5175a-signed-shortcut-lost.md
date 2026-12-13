---
id: stablepool-9ed5175a-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; that holder keeps approve and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ed5175aecb6653c1bdaa19793c16fd74fbeeb37'
  name: StablePool
  code: verified
  code_url: https://etherscan.io/address/0x9ed5175aecb6653c1bdaa19793c16fd74fbeeb37#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell pool token holders who move to real code to call approve instead of signing a permit; an EIP-7702 delegation
  keeps permit working.
evidence_level: source
checks:
- id: recover
  source: '0x9ed5175aecb6653c1bdaa19793c16fd74fbeeb37'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  line: 145
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner
  source: '0x9ed5175aecb6653c1bdaa19793c16fd74fbeeb37'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  lines:
  - 146
  - 148
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: permitapprove
  source: '0x9ed5175aecb6653c1bdaa19793c16fd74fbeeb37'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  line: 150
  has: _vault.approve(owner, spender, amount);
  says: a valid permit sets the owner's allowance in the Vault
  for:
  - what
- id: direct
  source: '0x9ed5175aecb6653c1bdaa19793c16fd74fbeeb37'
  file: '@balancer-labs/v3-vault/contracts/BalancerPoolToken.sol'
  lines:
  - 94
  - 97
  has: _vault.approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x9ed5175aecb6653c1bdaa19793c16fd74fbeeb37'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile, with no ERC-1271 call
  for:
  - action
  - what
- id: vault
  call: '0x9ed5175aecb6653c1bdaa19793c16fd74fbeeb37'
  fn: getVault()(address)
  is: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  says: the pool token's Vault
  for:
  - evidence-2
- id: extaddr
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: getVaultExtension()(address)
  is: '0x0e8b07657d719b86e06bf0806d6729e3d528c9a9'
  says: the Vault forwards approve to this VaultExtension
  for:
  - evidence-2
- id: extapprove
  source: '0x0e8b07657d719b86e06bf0806d6729e3d528c9a9'
  file: contracts/VaultExtension.sol
  lines:
  - 625
  - 628
  has: external onlyVaultDelegateCall returns (bool) {
  says: the Vault's approve has only the delegate-call guard, no pause guard
  for:
  - evidence-2
- id: extinner
  source: '0x0e8b07657d719b86e06bf0806d6729e3d528c9a9'
  file: contracts/token/ERC20MultiToken.sol
  lines:
  - 179
  - 188
  has: _allowances[pool][owner][spender] = amount;
  says: _approve rejects only a zero owner or spender, then writes the allowance
  for:
  - evidence-2
- id: registered
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolRegistered(address)(bool)
  args:
  - '0x9ed5175aecb6653c1bdaa19793c16fd74fbeeb37'
  is: true
  says: the pool is registered in the Vault
  for:
  - evidence-2
  - whose
- id: supply
  call: '0x9ed5175aecb6653c1bdaa19793c16fd74fbeeb37'
  fn: totalSupply()(uint256)
  is: '579861480222911006478'
  says: '579.86 pool tokens are outstanding: liquidity providers'' shares'
  for:
  - whose
- id: balances
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: getPoolTokenInfo(address)(address[],(uint8,address,bool)[],uint256[],uint256[])
  args:
  - '0x9ed5175aecb6653c1bdaa19793c16fd74fbeeb37'
  is:
  - - '0x775f661b0bd1739349b9a2a3ef60be277c5d2d29'
    - '0xd11c452fc99cf405034ee446803b6f6c1f6d5ed8'
  - - - 1
      - '0xcdaa68ce322728fe4185a60f103c194f1e2c47bc'
      - true
    - - 1
      - '0x7aee5f039da2891bf02414bc6ada1b53c0c3902a'
      - true
  - - '181433523326596129434'
    - '309559605574910944345'
  - - '227560816042817535471'
    - '389828368221532688520'
  says: the Vault holds the pool's two tokens for its liquidity providers
  for:
  - whose
- id: vaultpaused
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isVaultPaused()(bool)
  is: false
  says: the Vault is not paused at the block
  for:
  - notes
- id: poolpaused
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolPaused(address)(bool)
  args:
  - '0x9ed5175aecb6653c1bdaa19793c16fd74fbeeb37'
  is: false
  says: the pool is not paused at the block
  for:
  - notes
- id: permitsel
  selector: '0x9ed5175aecb6653c1bdaa19793c16fd74fbeeb37'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the runtime code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-9ed5175a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: Balancer Stable Surge pool token''s permit is ECDSA only (BalancerPoolToken),
    no ERC-1271 path; approve stays open. Live at the block: deadline and nonce only; pool registered, Vault and
    pool not paused; 579.86 pool tokens outstanding. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: BalancerPoolToken permit by ECDSA, no 1271; approve direct; step 6: live, pool registered, Vault and pool not paused"
  claims: "344b0243fe75268c62d15e4062fce61766ac1cef788e0ea6c7ae6951d3aa4a4d"
related: []
---

## What happens

This Balancer pool token lets a holder approve a spender by a signed permit, checked with ECDSA, or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x9ed5175aecb6653c1bdaa19793c16fd74fbeeb37#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the caller's own allowance.
- Permit is open at the block: the pool is registered, and the [Vault's approve](https://etherscan.io/address/0x0e8b07657d719b86e06bf0806d6729e3d528c9a9#code) has no pause guard.

## Reviewer notes

### Mechanism

permit (BalancerPoolToken, lines 127-151) rejects a passed deadline (the caller's own input), hashes the owner's next nonce (_useNonce, a per-owner counter a fresh signature meets; the owner can bump it with incrementNonce), recovers the signer with OpenZeppelin ECDSA (ecrecover, no ERC-1271), requires it to equal owner, then calls the Vault's approve(owner, spender, amount). The Vault (getVault at the block) has no approve of its own; its fallback delegates to the VaultExtension (getVaultExtension at the block), whose approve has only onlyVaultDelegateCall (met through that fallback) and whose _approve rejects only a zero owner or spender before writing the allowance. No flag, pause, window or cap sits on the path, so no setter can close or reopen it: the path is open at the block for every holder whose account recovers. approve (lines 94-97) sets the allowance for msg.sender through the same Vault call, so a holder whose account takes real code still approves by a direct call. The pool is registered in the Vault and has 579.86 pool tokens outstanding, the liquidity providers' shares of its two tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit (lines 141-150) calls only ECDSA.recover, which uses ecrecover.
- Ruled out: an override of permit or approve: StablePool inherits BalancerPoolToken and defines neither; BalancerPoolToken's are the ones that run (selector d505accf in the runtime code).
- Ruled out: a closed path: the pool is registered (isPoolRegistered true), the Vault's approve carries no pause guard, and isVaultPaused and isPoolPaused are both false at the block anyway.
- Ruled out: an unused address: the pool is registered in the Vault and has 579.86 pool tokens outstanding; the Vault holds about 181.4 waEthLidowstETH and 309.6 tETH for it.
- Ruled out: a break with nobody migrating: ecrecover is called without a fixed gas amount, and no replay is listed for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
