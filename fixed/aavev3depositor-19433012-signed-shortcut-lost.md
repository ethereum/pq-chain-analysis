---
id: aavev3depositor-19433012-signed-shortcut-lost
format: 2
title: VaultCraft USDC adapter permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails once a holder's account takes real code; a direct approve still works, so nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x19433012db9e7f53a969c8a1a5436b219fb72ab6'
  name: AaveV3Depositor
  project: vaultcraft
  label: 'deployed by VaultCraft: Deployer'
  code: verified
  code_url: https://etherscan.io/address/0x19433012db9e7f53a969c8a1a5436b219fb72ab6#code
  copies: 3
  family: e5240303544ccfa54673b06ab2e28e1e
  upgradeable: 'no'
  admin: '0x2c3b135cd7dc6c673b358bef214843dab3464278'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders to approve spenders with a direct approve call, not permit, once their accounts take
  real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x19433012db9e7f53a969c8a1a5436b219fb72ab6'
  file: src/strategies/BaseStrategy.sol
  line: 318
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x19433012db9e7f53a969c8a1a5436b219fb72ab6'
  file: src/strategies/BaseStrategy.sol
  lines:
  - 342
  - 346
  has: recoveredAddress != owner
  says: permit reverts unless the recovered address equals the owner named in the call, then sets the allowance
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x19433012db9e7f53a969c8a1a5436b219fb72ab6'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 155
  has: function approve(address spender, uint256 value) public virtual returns (bool)
  says: a holder can set the same allowance by calling approve directly
  for:
  - action
  - justification
  - what
- id: mint
  source: '0x19433012db9e7f53a969c8a1a5436b219fb72ab6'
  file: src/strategies/BaseStrategy.sol
  lines:
  - 99
  - 108
  has: _mint(receiver, shares);
  says: deposits take the depositor's asset and mint shares to the receiver
  for:
  - what
  - whose
- id: asset
  call: '0x19433012db9e7f53a969c8a1a5436b219fb72ab6'
  fn: asset()(address)
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the adapter's asset is USDC
  for:
  - what
- id: supply
  call: '0x19433012db9e7f53a969c8a1a5436b219fb72ab6'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - what
- id: team
  call: '0x19433012db9e7f53a969c8a1a5436b219fb72ab6'
  fn: name()(string)
  is: VaultCraft AaveV3 USD Coin Adapter
  says: the contract names itself a VaultCraft adapter on chain
  for:
  - project
  - what
- id: pool
  call: '0x19433012db9e7f53a969c8a1a5436b219fb72ab6'
  fn: lendingPool()(address)
  is: '0xC13e21B648A5Ee794902342038FF3aDAB66BE987'
  says: the adapter lends into this pool
  for:
  - what
- id: atoken
  call: '0x19433012db9e7f53a969c8a1a5436b219fb72ab6'
  fn: aToken()(address)
  is: '0x377C3bd93f2a2984E1E7bE6A5C22c525eD4A4815'
  says: the adapter's aToken
  for:
  - what
- id: atoken-pool
  call: '0x377c3bd93f2a2984e1e7be6a5c22c525ed4a4815'
  fn: POOL()(address)
  is: '0xC13e21B648A5Ee794902342038FF3aDAB66BE987'
  says: that pool is the pool of the adapter's aToken
  for:
  - what
- id: atoken-spark
  call: '0x377c3bd93f2a2984e1e7be6a5c22c525ed4a4815'
  fn: name()(string)
  is: Spark USDC
  says: the adapter's aToken is Spark's spUSDC, not an Aave token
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
- who: r-19433012, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the adapter lends USDC on Spark (spUSDC, pool 0xC13e21B6...), not on Aave; the card should
    say Spark, an Aave V3 fork (the card was edited after this answer)'
- who: reader-28, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). The VaultCraft adapter''s permit (BaseStrategy.sol
    304-348) accepts only an ECDSA signature equal to the owner (line 342), with no ERC-1271 path, while approve
    sets the same allowance directly. No shares and no assets at the block. Correction by the reader, on the refuter''s
    objection: the adapter lends on Spark (an Aave V3 fork), not Aave: its lendingPool() is the pool of its aToken
    named Spark USDC; What happens now says so, with the refuter''s pool, atoken, atoken-pool and atoken-spark checks.
    Project vaultcraft rests on the on-chain name().'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover and requires it to equal owner (BaseStrategy.sol:318,342) with no ERC-1271 branch; ERC20 approve (line 155) stays as the direct path"
  claims: "7884bd82f05decd84357094749acf6f6cf2e90e62102099be2f30b021dff4e8a"
related: []
---

## What happens

This VaultCraft adapter issues shares for USDC lent on Spark, an Aave V3 fork, and lets a holder approve a spender by an ECDSA-signed permit. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve works by direct call. No shares exist at this block.

## Evidence

- [permit](https://etherscan.io/address/0x19433012db9e7f53a969c8a1a5436b219fb72ab6#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.

## Reviewer notes

### Mechanism

permit (BaseStrategy.sol, lines 304-348) recovers the EIP-712 Permit digest with ecrecover, reverts unless the recovered address is non-zero and equals the owner argument (line 342), then sets the allowance. There is no ERC-1271 branch. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner. ERC20 approve (ERC20Upgradeable.sol, line 155) sets the same allowance on a direct call from the holder. The adapter is initialized at this address (owner set, name and asset read), unpaused, and has zero total supply and zero total assets at the block. The adapter's lendingPool() is 0xc13e21b6, the pool of its aToken 0x377c3bd9, named Spark USDC: the USDC is lent on Spark, not Aave, despite the adapter's name.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 304-348).
- Ruled out: unused implementation: the address is initialized itself (owner, asset and name read at the block), and the dossier lists no proxies or dependents.
- Ruled out: a rated issue: ecrecover is called through Solidity with all gas forwarded, and nothing rechecks a signature held by another party; a lost permit locks nothing because approve is open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
