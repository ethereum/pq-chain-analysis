---
id: stablepool-c05ff985-signed-shortcut-lost
format: 2
title: Holders of this empty test pool whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc05ff9851c2a000f3c319d2986d8712317583b79'
  name: StablePool
  label: 'created by Balancer: Stable Surge Pool Factory'
  code: verified
  code_url: https://etherscan.io/address/0xc05ff9851c2a000f3c319d2986d8712317583b79#code
  copies: 15
  family: ee5614af2a575c0bba538318160fbae6
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell any holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  call: '0xc05ff9851c2a000f3c319d2986d8712317583b79'
  fn: name()(string)
  is: DO NOT USE - Mock Stable Surge Pool
  says: the pool's own name marks it as a test pool not to be used
  for:
  - what
- id: supply
  call: '0xc05ff9851c2a000f3c319d2986d8712317583b79'
  fn: totalSupply()(uint256)
  is: '0'
  says: no pool tokens exist at the block
  for:
  - what
- id: registered
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolRegistered(address)(bool)
  args:
  - '0xc05ff9851c2a000f3c319d2986d8712317583b79'
  is: true
  says: the Vault has the pool registered
  for:
  - what
- id: not-init
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolInitialized(address)(bool)
  args:
  - '0xc05ff9851c2a000f3c319d2986d8712317583b79'
  is: false
  says: the pool is not initialized yet
  for:
  - what
- id: not-paused
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolPaused(address)(bool)
  args:
  - '0xc05ff9851c2a000f3c319d2986d8712317583b79'
  is: false
  says: the pool is not paused
  for:
  - what
- id: no-recovery
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: isPoolInRecoveryMode(address)(bool)
  args:
  - '0xc05ff9851c2a000f3c319d2986d8712317583b79'
  is: false
  says: the pool is not in recovery mode
  for:
  - notes
- id: hooks
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: getHooksConfig(address)((bool,bool,bool,bool,bool,bool,bool,bool,bool,bool,address))
  args:
  - '0xc05ff9851c2a000f3c319d2986d8712317583b79'
  is:
  - false
  - false
  - false
  - true
  - false
  - false
  - false
  - true
  - false
  - true
  - '0xb18fA0cb5DE8cecB8899AAE6e38b1B7ed77885dA'
  says: 'shouldCallBeforeInitialize is false: no hook gates initialization'
  for:
  - notes
- id: vault-init
  selector: '0x0e8b07657d719b86e06bf0806d6729e3d528c9a9'
  fn: initialize(address,address,address[],uint256[],uint256,bytes)
  says: the Vault extension carries initialize
  for:
  - notes
- id: balances
  call: '0xba1333333333a1ba1108e8412f11850a5c319ba9'
  fn: getPoolTokenInfo(address)(address[],(uint8,address,bool)[],uint256[],uint256[])
  args:
  - '0xc05ff9851c2a000f3c319d2986d8712317583b79'
  is:
  - - '0xba100000625a3754423978a60c9317c58a424e3D'
    - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  - - - 0
      - '0x0000000000000000000000000000000000000000'
      - false
    - - 0
      - '0x0000000000000000000000000000000000000000'
      - false
  - - '0'
    - '0'
  - - '0'
    - '0'
  says: the Vault holds nothing for this pool
  for:
  - what
- id: recover
  source: '0xc05ff9851c2a000f3c319d2986d8712317583b79'
  file: BalancerPoolToken.sol
  line: 145
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc05ff9851c2a000f3c319d2986d8712317583b79'
  file: BalancerPoolToken.sol
  lines:
  - 146
  - 150
  has: if (signer != owner) {
  says: the recovered address must be the holder before the Vault sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc05ff9851c2a000f3c319d2986d8712317583b79'
  file: BalancerPoolToken.sol
  lines:
  - 94
  - 98
  has: _vault.approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xc05ff9851c2a000f3c319d2986d8712317583b79'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc05ff9851c2a000f3c319d2986d8712317583b79'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c05ff985, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Balancer V3 mock Stable Surge pool: registered with the Vault, not paused, never initialized
    and empty; its permit accepts only an ECDSA signature from the holder (no ERC-1271) while approve stays open.
    If it ever gets holders, one that takes real code loses only permit: INFORMATIONAL PQ-19 (re-rated from LOW).
    The first draft proposed removal; the refuter objected that the pool is deployed and can still be initialized,
    the reader agreed and sent it back, and the new card has the refuter''s agreement. The largest copy in use,
    0x9ed5175a, is its own row.'
- who: "reader-59"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers and matches the holder with no ERC-1271 call (recover, match, no-1271); approve-body sets the caller's allowance"
  claims: "2e04c9bd3d20fce351b52316dd04683d68d9471e4bd3b6a8df370b9c90877cc5"
related: []
---

## What happens

This Balancer test pool, named DO NOT USE, holds nothing: it is registered with the Vault and not paused, but never initialized, so no pool tokens exist yet. Its holders can approve by ECDSA-signed permit or by direct approve; one whose account takes real code loses permit only.

## Evidence

- [permit](https://etherscan.io/address/0xc05ff9851c2a000f3c319d2986d8712317583b79#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc05ff9851c2a000f3c319d2986d8712317583b79#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (BalancerPoolToken.sol, lines 127-151) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with ECDSA (line 145), requires it to equal owner (line 146) and calls the Vault's approve for the owner (line 150). approve (lines 94-98) asks the Vault to set the caller's own allowance with no signature. StablePool inherits both and overrides neither. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so such a holder's permit reverts; an EIP-7702 delegation still recovers. State at block 26,438,999: the Vault reports the pool registered, not paused, not in recovery mode and not initialized, with balances 0 and 0 for BAL and WETH, and totalSupply is 0. Its hooks config does not call a before-initialize hook, and the Vault extension carries initialize, so the pool can still receive liquidity, after which holders have both paths.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: Not-affected as unused code: this is a deployed pool registered with the Vault, not an implementation behind proxies, and it can still be initialized (registered, not paused, no before-initialize hook, initialize on the Vault extension); an empty address is filed like any other.
- Ruled out: An ERC-1271 path for holders with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code, and permit has no such branch (lines 127-151).
- Ruled out: Another signed function: permit is the only function in the pool's source that recovers a signature.
- Ruled out: Overrides: StablePool overrides neither permit nor approve; the BalancerPoolToken functions are the ones that run.
- Ruled out: Project: no source line names the team (no @author or copyright line read), so project is left empty; the explorer tag is only a label.
- Ruled out: Copies: 14 other pools of the factory 0xd53f5d8d926fb2a0f7be614b16e649b8ac102d83 run the same 14,459 bytes, the largest 0x9ed5175aecb6653c1bdaa19793c16fd74fbeeb37 (Surge tETH-Lido wstETH, 579.86 BPT); each is its own row and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
