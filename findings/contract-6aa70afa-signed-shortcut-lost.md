---
id: contract-6aa70afa-signed-shortcut-lost
format: 2
title: VaultCraft WBTC adapter permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Holders whose accounts take real code lose only the signed permit; approving directly stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6aa70afacb542463e8621b8b098a89a5c17bb1d7'
  project: vaultcraft
  code: bytecode
  code_url: https://etherscan.io/address/0x6aa70afacb542463e8621b8b098a89a5c17bb1d7#code
  proxy_of: '0x84aa5cd5b75f8a9f09b1de8f9b7e71244242fd6d'
  copies: 3
  family: 077877852c4d2e69ababc7aef069b300
  admin: '0x564fbe59c448743fa9382e691a0320458f6dcde5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to call approve directly, not permit, once their accounts take real code; an EIP-7702
  delegation keeps permit working.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x6aa70afacb542463e8621b8b098a89a5c17bb1d7'
  data: '0xd505accf000000000000000000000000acebb567b129f18411897e838047dc1142446b84000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b533eab8face3004a16d6b659833493e39299586ad02b64062995b2989c3fa7980cd3fbfe42691a50196e8a3ab5620607c1bbbe374d8d9d3611dbad9f8ee5bb59'
  is: 0x
  says: a permit signed with ECDSA by the holder 0xacebb567 (a fresh key) for spender 0xdead succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x6aa70afacb542463e8621b8b098a89a5c17bb1d7'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b533eab8face3004a16d6b659833493e39299586ad02b64062995b2989c3fa7980cd3fbfe42691a50196e8a3ab5620607c1bbbe374d8d9d3611dbad9f8ee5bb59'
  reverts_with: '0xbf18af4300000000000000000000000095ee1b6a2d564364b955ccbc0392189bcbee39df'
  says: 'the same signature for another owner reverts InvalidSigner with the recovered address: permit compares
    the recovered signer with the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x84aa5cd5b75f8a9f09b1de8f9b7e71244242fd6d'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271 isValidSignature
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x6aa70afacb542463e8621b8b098a89a5c17bb1d7'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xacebb567b129f18411897e838047dc1142446b84'
  is: 'true'
  says: a holder sets an allowance by calling approve, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: team
  call: '0x6aa70afacb542463e8621b8b098a89a5c17bb1d7'
  fn: name()(string)
  is: VaultCraft AaveV3 Wrapped BTC Adapter
  says: the contract names itself a VaultCraft adapter on chain
  for:
  - project
  - what
- id: asset
  call: '0x6aa70afacb542463e8621b8b098a89a5c17bb1d7'
  fn: asset()(address)
  is: '0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599'
  says: the adapter's asset is WBTC
  for:
  - what
- id: pool
  call: '0x6aa70afacb542463e8621b8b098a89a5c17bb1d7'
  fn: lendingPool()(address)
  is: '0x87870Bca3F3fD6335C3F4ce8392D69350B4fA4E2'
  says: the adapter lends into this pool
  for:
  - what
- id: atoken
  call: '0x6aa70afacb542463e8621b8b098a89a5c17bb1d7'
  fn: aToken()(address)
  is: '0x5Ee5bf7ae06D1Be5997A1A72006FE6C607eC6DE8'
  says: the adapter's aToken
  for:
  - what
- id: atoken-pool
  call: '0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8'
  fn: POOL()(address)
  is: '0x87870Bca3F3fD6335C3F4ce8392D69350B4fA4E2'
  says: that pool is the pool of the aToken
  for:
  - what
- id: atoken-name
  call: '0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8'
  fn: name()(string)
  is: Aave Ethereum WBTC
  says: the aToken is Aave V3's WBTC token
  for:
  - notes
- id: vault
  call: '0x01d0f99d94766f95c62d7a2b968d1ff02057efa0'
  fn: adapter()(address)
  is: '0x6aA70AfaCb542463e8621b8b098A89a5C17BB1d7'
  says: the VaultCraft WBTC vault 0x01d0f99d uses this address as its adapter
  for:
  - what
- id: supply
  call: '0x6aa70afacb542463e8621b8b098a89a5c17bb1d7'
  fn: totalSupply()(uint256)
  is: '0'
  says: no adapter shares exist at the block
  for:
  - evidence-2
  - what
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6aa70afacb542463e8621b8b098a89a5c17bb1d7'
  is: '0'
  says: the adapter holds no WBTC
  for:
  - evidence-2
- id: awbtc
  call: '0x5ee5bf7ae06d1be5997a1a72006fe6c607ec6de8'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6aa70afacb542463e8621b8b098a89a5c17bb1d7'
  is: '0'
  says: the adapter holds no aWBTC
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6aa70afacb542463e8621b8b098a89a5c17bb1d7'
  is: '0'
  says: the adapter holds no ETH
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-6aa70afa, the row's refuter
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VaultCraft Aave V3 WBTC adapter, a clone with its own state that vault 0x01d0f99d uses: permit
    recovers the holder by ECDSA only, approve does the same by a direct call. No shares exist at the block. LOW
    -> INFORMATIONAL PQ-19, liveness, covered by the amended text. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. VaultCraft Aave V3 WBTC adapter, a clone with its own state that vault 0x01d0f99d uses: permit recovers the holder by ECDSA only, approve does the same"
  claims: "40b6fa5e0e5db8ca4436c9e81317560a86e2fd1319d049861ead196027a1b32f"
related: []
---

## What happens

This VaultCraft adapter issues shares for WBTC lent on Aave V3, and serves a VaultCraft WBTC vault. Holders approve spenders by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working. No shares exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x84aa5cd5b75f8a9f09b1de8f9b7e71244242fd6d#code) accepts the holder's ECDSA signature, rejects another signer's, and never asks ERC-1271; approve needs no signature.
- The [adapter](https://etherscan.io/address/0x6aa70afacb542463e8621b8b098a89a5c17bb1d7) has issued no shares and holds no WBTC, aWBTC or ETH.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of 0x84aa5cd5 (unverified). It is initialized itself: name, asset WBTC, Aave V3 pool and aToken are set, owner 0x564fbe59, unpaused, and it is the adapter() of VaultCraft WBTC vault 0x01d0f99d. permit (0xd505accf) recovers the EIP-712 Permit digest and reverts with InvalidSigner(recovered) unless the recovered address equals the owner argument. Simulated at the block: a permit signed by a fresh key for itself succeeds (returns nothing, no revert); the same signature with another owner reverts InvalidSigner(0x95ee1b6a...). The ERC-1271 selector 0x1626ba7e is not in the implementation code, so an owner whose account has real code has no other signed path under EIP-8151. approve (0x095ea7b3) from the holder sets the allowance with no signature (simulated: returns true).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the implementation's code.
- Ruled out: an unused implementation: this clone is initialized (name, asset, owner read at the block) and is the adapter of vault 0x01d0f99d.
- Ruled out: a rated issue: no replay or real recovery is recorded for this address, no shares exist, and nothing rechecks a signature another party holds; a lost permit locks nothing because approve is open.
- Ruled out: the vault 0x01d0f99d itself: it has its own card; it holds none of this adapter's shares at the block.
- Ruled out: other copies: the study's family counts 3 addresses running this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-24: reviewed again and rewritten from checks that were re-run.
