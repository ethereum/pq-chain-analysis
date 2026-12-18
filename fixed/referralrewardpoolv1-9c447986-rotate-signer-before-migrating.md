---
id: referralrewardpoolv1-9c447986-rotate-signer-before-migrating
format: 2
title: Referral claims stop if a provider key's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a provider moves its account to real code; a config admin can register a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9c4479864632456298fd80faec4b0ba94d5e42f0'
  name: ReferralRewardPoolV1
  code: verified
  code_url: https://etherscan.io/address/0x263dc44b44fe0a168495c99a5d6b38ab7ff3c311#code
  proxy_of: '0x263dc44b44fe0a168495c99a5d6b38ab7ff3c311'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc6f769a0c46cffa57d91e87ed3bc0cd338ce6361'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Register a new provider key with addRewardProvider and remove the old one before a provider's account moves
  to real code.
evidence_level: source
checks:
- id: provider
  source: '0x263dc44b44fe0a168495c99a5d6b38ab7ff3c311'
  file: contracts/reward/pools/BasePermitRewardPool.sol
  line: 91
  has: require(provider != address(0) && _providers[provider], 'INVALID_PROVIDER');
  says: the signer named in the claim must be a registered provider
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x263dc44b44fe0a168495c99a5d6b38ab7ff3c311'
  file: contracts/reward/pools/BasePermitRewardPool.sol
  line: 94
  has: require(provider == ecrecover(digest, v, r, s), 'INVALID_SIGNATURE');
  says: the provider is compared with ecrecover of the claim's digest, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: push
  source: '0x263dc44b44fe0a168495c99a5d6b38ab7ff3c311'
  file: contracts/reward/pools/BasePermitRewardPool.sol
  lines:
  - 102
  - 103
  has: internalPushReward(to, value, uint32(block.timestamp));
  says: a valid claim allocates the value to the recipient
  for:
  - evidence-1
  - what
  - whose
- id: claim
  source: '0x263dc44b44fe0a168495c99a5d6b38ab7ff3c311'
  file: contracts/reward/pools/ReferralRewardPool.sol
  line: 44
  has: doClaimRewardByPermit(provider, spender, spender, value, issuedAt, encodedHash, currentValidNonce, v, r,
    s);
  says: claimRewardByPermit pays the spender named in the provider's signed claim
  for:
  - evidence-1
  - what
  - whose
- id: notpaused
  source: '0x263dc44b44fe0a168495c99a5d6b38ab7ff3c311'
  file: contracts/reward/pools/ReferralRewardPool.sol
  line: 35
  has: ) external notPaused {
  says: claimRewardByPermit is closed while the pool is paused
  for:
  - what
- id: noreward
  source: '0x263dc44b44fe0a168495c99a5d6b38ab7ff3c311'
  file: contracts/reward/pools/ReferralRewardPool.sol
  lines:
  - 85
  - 96
  has: return (0, 0, false);
  says: the controller's claim path returns no reward from this pool
  for:
  - what
- id: add
  source: '0x263dc44b44fe0a168495c99a5d6b38ab7ff3c311'
  file: contracts/reward/pools/BasePermitRewardPool.sol
  lines:
  - 67
  - 72
  has: function addRewardProvider(address provider, address token) external override onlyConfigAdmin { require(provider
    != address(0), 'provider is required'); require(token == address(0), 'token is unsupported'); _providers[provider]
    = true;
  says: a config admin registers a provider key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x263dc44b44fe0a168495c99a5d6b38ab7ff3c311'
  file: contracts/reward/pools/BasePermitRewardPool.sol
  lines:
  - 74
  - 75
  has: function removeRewardProvider(address provider) external override onlyConfigAdmin { delete (_providers[provider]);
  says: a config admin removes a provider key
  for:
  - action
  - evidence-2
  - justification
- id: onlyadmin
  source: '0x263dc44b44fe0a168495c99a5d6b38ab7ff3c311'
  file: contracts/reward/pools/ControlledRewardPool.sol
  lines:
  - 238
  - 244
  has: return address(_controller) != address(0) && _controller.isConfigAdmin(addr);
  says: onlyConfigAdmin asks the reward controller whether the caller is a config admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ctrl
  call: '0x9c4479864632456298fd80faec4b0ba94d5e42f0'
  fn: getRewardController()(address)
  is: '0xd5fc057194472d82e515ccacee976625ca9bde90'
  says: the pool's reward controller is set
  for:
  - notes
- id: paused
  call: '0x9c4479864632456298fd80faec4b0ba94d5e42f0'
  fn: isPaused()(bool)
  is: false
  says: the pool is not paused at the block
  for:
  - what
- id: rate
  call: '0x9c4479864632456298fd80faec4b0ba94d5e42f0'
  fn: getRate()(uint256)
  is: 23148148148148
  says: the pool accrues rewards at a nonzero rate
  for:
  - notes
- id: cfgadmin
  call: '0xd5fc057194472d82e515ccacee976625ca9bde90'
  fn: isConfigAdmin(address)(bool)
  args:
  - '0x55a4d01a140dbb74a901d9240036ecd21233b893'
  is: true
  says: the reward configurator is a config admin of the reward controller
  for:
  - evidence-2
  - justification
  - what
- id: cfgcall
  call: '0x9c4479864632456298fd80faec4b0ba94d5e42f0'
  from: '0x55a4d01a140dbb74a901d9240036ecd21233b893'
  data: '0xb6fe2e9c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: addRewardProvider called by the reward configurator succeeds
  for:
  - action
  - evidence-2
- id: denied
  call: '0x9c4479864632456298fd80faec4b0ba94d5e42f0'
  from: '0x0000000000000000000000000000000000000002'
  data: '0xb6fe2e9c00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023831'
  says: addRewardProvider from an account that is not a config admin reverts with error 81
  for:
  - evidence-2
- id: acowner
  call: '0xc6f769a0c46cffa57d91e87ed3bc0cd338ce6361'
  fn: owner()(address)
  is: '0xcd73243e7d2254e9d919df41b26d0729b7d8a690'
  says: the access controller, the proxy's admin, is owned by 0xcd73…a690
  for:
  - notes
- id: safe
  call: '0xcd73243e7d2254e9d919df41b26d0729b7d8a690'
  fn: VERSION()(string)
  is: 1.3.0
  says: the access controller's owner is a Safe 1.3.0
  for:
  - notes
- id: grant
  call: '0xc6f769a0c46cffa57d91e87ed3bc0cd338ce6361'
  fn: grantRoles(address,uint256)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 8
  from: '0xcd73243e7d2254e9d919df41b26d0729b7d8a690'
  is: 8
  says: the Safe can grant roles in the access controller
  for:
  - notes
- id: mask
  bytecode: '0x0db21847d75ae496828270d2a5d359008030a3e6'
  has: '62800008'
  says: the reward controller's implementation pushes the mask 0x800008 (REWARD_CONFIG_ADMIN with REWARD_CONFIGURATOR);
    a lead only
  for:
  - notes
- id: created
  code: '0x9c4479864632456298fd80faec4b0ba94d5e42f0'
  at: 13340127
  is: empty
  says: the proxy did not exist before block 13,340,128
  for:
  - notes
- id: created2
  code: '0x9c4479864632456298fd80faec4b0ba94d5e42f0'
  at: 13340128
  is: contract
  says: the proxy exists from block 13,340,128
  for:
  - notes
- id: slot5
  storage: '0x9c4479864632456298fd80faec4b0ba94d5e42f0'
  slot: 4
  is: '0x526566506f6f6c0000000000000000000000000000000000000000000000000e'
  says: slot 4 holds the pool name RefPool, so the _providers mapping that follows is at slot 5
  for:
  - notes
- id: available
  call: '0x9c4479864632456298fd80faec4b0ba94d5e42f0'
  fn: availableReward()(uint256)
  is: 5325795406851829572216
  says: about 5,326 reward tokens have accrued and none were consumed
  for:
  - what
- id: consumed-zero
  storage: '0x9c4479864632456298fd80faec4b0ba94d5e42f0'
  slot: 10
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: '_consumed is 0: the pool has never allocated a reward'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9c447986, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what/what-3: the pool is dormant and the card must say so: it has never allocated a referral
    reward (_consumed, slot 10, is 0 since its creation in Oct 2021), its rate was last set in Feb 2022 and it had
    0 transactions in 90 days; ''The pool is not paused'' alone presents it as live. It should say the pool has
    never paid a reward and sits idle, and a config admin can restart it.; key-state (open): the card names no provider
    and does not establish that any provider key is registered; the deployer,  (the card was edited after this answer)'
- who: reader-16, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Augmented Finance referral reward pool proxy (implementation 0x263dc44b): claimRewardByPermit allocates
    rewards only on an ECDSA signature from a registered provider, and a config admin adds and removes providers.
    Moved from signer-upgrade-only (was LOW) to rotate-signer-before-migrating, INFORMATIONAL PQ-17. Reader correction
    on the refuter''s objection: the card now says the pool is dormant (never paid a reward: _consumed is 0, about
    5,326 reward tokens accrued) and that a config admin can restart it. Reader note, not on the card because the
    node allows only short log ranges: Etherscan shows no ProviderAdded event from this proxy between its creation
    (block 13,340,128) and block 26,438,999, so no provider key is trusted today; the card keeps which providers
    are registered as an open question.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claims need provider == ecrecover (BasePermitRewardPool.sol:91-94) and providers are a config-admin mapping (lines 67-77); configurator holds bit 1<<23 and the controller accepts its allocations"
  claims: "c897d2419273fac3b414db8b01f87d0a751af76487dec67f62c26c5cf1b8f2cf"
related: []
---

## What happens

This pool allocates referral rewards only on an ECDSA signature from a registered provider key. A provider whose account moves to real code stops counting until a config admin adds another key. It is dormant: not paused, but it has never paid a reward; a config admin can restart it.

## Evidence

- [claimRewardByPermit](https://etherscan.io/address/0x263dc44b44fe0a168495c99a5d6b38ab7ff3c311#code) needs the recovered signer to be a registered provider, then allocates the reward.
- addRewardProvider and removeRewardProvider change the providers, for config admins only; the [reward configurator](https://etherscan.io/address/0x55a4d01a140dbb74a901d9240036ecd21233b893) is one.

## Reviewer notes

### Mechanism

claimRewardByPermit (ReferralRewardPool, lines 26-48; notPaused) hashes the claim with the spender's nonce and calls doClaimRewardByPermit (BasePermitRewardPool, lines 79-104). That requires the provider to be in the _providers mapping (line 91) and to equal ecrecover of the EIP-712 digest (line 94), then charges the amount to the pool (internalUpdateFunds) and pushes it to the spender through the reward controller's allocatedByPool. claimRewardFor returns nothing for this pool (internalGetReward returns zeros), so the signed claim is the only way a referral reward is allocated here. addRewardProvider and removeRewardProvider (lines 67-77) are onlyConfigAdmin, which asks the reward controller's isConfigAdmin (ControlledRewardPool, lines 238-249). At the block the controller is 0xd5fc…de90, the pool is not paused and getRate returns 23,148,148,148,148; the reward configurator 0x55a4…b893 is a config admin and a call of addRewardProvider from it succeeds, while one from another address reverts with error 81. The proxy's admin is the access controller 0xc6f7…6361, whose owner is a Safe 1.3.0 that can grant roles.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a provider with code: doClaimRewardByPermit compares the provider only with ecrecover (line 94).
- Ruled out: a key only an upgrade can replace (the row's old root issue): providers are a stored mapping that addRewardProvider and removeRewardProvider change (lines 67-77).
- Ruled out: a direct path for the user: claimRewardFor, open to the controller, returns zero for this pool (ReferralRewardPool, lines 85-96).
- Ruled out: a signature another party acted on: a provider issues claims and can issue new ones from a new key, so this is a notice, not a rated finding.
- Ruled out: a paused or unset pool: isPaused is false, the controller is set and the rate is above zero at the block.

### Questions

- Which providers are registered at block 26,438,999? Only ProviderAdded and ProviderRemoved logs of this proxy (created at block 13,340,128) show them; _providers is the mapping at storage slot 5.
- Which account can make the reward configurator 0x55a4d01a140dbb74a901d9240036ecd21233b893 call addRewardProvider on this pool, or holds REWARD_CONFIG_ADMIN in the access controller 0xc6f769a0c46cffa57d91e87ed3bc0cd338ce6361 (its role-grant logs)? The reward controller's code holds the mask 0x800008 (REWARD_CONFIG_ADMIN with REWARD_CONFIGURATOR), a lead that a granted role also counts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
