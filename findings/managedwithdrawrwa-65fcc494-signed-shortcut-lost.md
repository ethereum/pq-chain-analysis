---
id: managedwithdrawrwa-65fcc494-signed-shortcut-lost
format: 2
title: spBTC vault has no shares; permit would stop for holders taking real code
status: confirmed
severity: INFORMATIONAL
justification: No shares at the block; deposits are open, and holders taking real code lose only permit, not approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  name: ManagedWithdrawRWA
  code: verified
  code_url: https://etherscan.io/address/0x65fcc494cb4d744057d0e0aec80615c780fab591#code
  copies: 2
  family: 707d06f8bb49b569b47a8dc702d72759
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell share holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 457
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts with InvalidPermit unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 186
  - 208
  has: mstore(0x00, caller())
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-fn
  source: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  file: lib/solady/src/tokens/ERC4626.sol
  lines:
  - 376
  - 380
  has: function deposit(uint256 assets, address to) public virtual returns (uint256 shares) {
  says: deposit is public and mints shares to the receiver
  for:
  - evidence-2
  - justification
  - what
- id: token-name
  call: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  fn: name()(string)
  is: Sova Prime Bitcoin
  says: the vault's share token is named Sova Prime Bitcoin
  for:
  - what
- id: token-asset
  call: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  fn: asset()(address)
  is: '0x2260FAC5E5542a773Aa44fBCfeDf7C193bc2C599'
  says: the vault's asset is WBTC
  for:
  - what
- id: supply
  call: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist
  for:
  - evidence-2
  - justification
  - what
- id: assets
  call: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  fn: totalAssets()(uint256)
  is: '0'
  says: the vault counts no assets
  for:
  - notes
- id: no-deposit-hooks
  call: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 'getHooksForOperation for the deposit operation returns an empty list: no deposit hooks are set'
  data: '0x1af05d10a8518d2c1c36f837b794f71c4989af91cfa8e2f691ec44d51a2faeb243677cd1'
  for:
  - evidence-2
  - what
- id: deposit-sim
  call: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  from: '0x00000000000000000000000000000000000a11ce'
  fn: deposit(uint256,address)(uint256)
  args:
  - '100000000'
  - '0x00000000000000000000000000000000000a11ce'
  override:
    '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599':
      stateDiff:
        '0x9ee878158fd03ad640d4a0705a30c697ca9fe067e51ec5dde8bf6b55f41c298c': '0x0000000000000000000000000000000000000000000000000000000005f5e100'
        '0x92a9427ce913d3de18d7732e738474884df62b9ef78d3eacc224b79cd66c71b7': '0x0000000000000000000000000000000000000000000000000000000005f5e100'
  is: '1000000000000000000'
  says: an account given 1 WBTC and an allowance to the conduit by state override deposits it and receives 1e18
    shares
  for:
  - evidence-2
  - justification
  - what
- id: strategy
  call: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  fn: strategy()(address)
  is: '0x617D91E303cAF9FA5F1634C68FcC50e33de40713'
  says: the vault's strategy is 0x617d...0713
  for:
  - notes
- id: strategy-immutable
  source: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  file: src/token/tRWA.sol
  line: 60
  has: address public immutable strategy;
  says: the strategy is fixed at deployment
  for:
  - notes
- id: strategy-stoken
  call: '0x617d91e303caf9fa5f1634c68fcc50e33de40713'
  fn: sToken()(address)
  is: '0x65fCc494cB4d744057D0e0AEC80615C780fAB591'
  says: the strategy names this address as its token
  for:
  - notes
- id: registry
  call: '0x617d91e303caf9fa5f1634c68fcc50e33de40713'
  fn: registry()(address)
  is: '0xB7F916899f6e4C7d78233537eC9167a1Fb251DB8'
  says: the strategy's registry is 0xb7f9...1db8
  for:
  - notes
- id: registered
  call: '0xb7f916899f6e4c7d78233537ec9167a1fb251db8'
  fn: isStrategyToken(address)(bool)
  args:
  - '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  is: 'true'
  says: the registry lists this address as a strategy token, which the conduit requires for deposits
  for:
  - notes
- id: max-deposit
  call: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x00000000000000000000000000000000000a11ce'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: deposits have no cap
  for:
  - notes
- id: only-strategy
  source: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  file: src/token/tRWA.sol
  line: 418
  has: if (msg.sender != strategy) revert NotStrategyAdmin();
  says: redeem and withdraw run only from the strategy
  for:
  - notes
- id: redeem-by-strategy
  source: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  file: src/token/ManagedWithdrawRWA.sol
  line: 61
  has: _withdraw(strategy, to, owner, assets, shares);
  says: redeem withdraws on the strategy's behalf
  for:
  - notes
- id: spend-allowance
  source: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  file: src/token/tRWA.sol
  line: 216
  has: if (by != owner) _spendAllowance(owner, by, shares);
  says: a withdrawal by the strategy spends the holder's allowance to it
  for:
  - notes
- id: no-owner
  call: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  fn: owner()(address)
  reverts: true
  says: the vault has no owner() function
  for:
  - notes
- id: permit2
  call: '0x65fcc494cb4d744057d0e0aec80615c780fab591'
  fn: allowance(address,address)(uint256)
  args:
  - '0x00000000000000000000000000000000000a11ce'
  - '0x000000000022D473030F116dDEE9F6B43aC78BA3'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: Permit2 holds an infinite allowance over any holder's shares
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
- who: r-65fcc494, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ManagedWithdrawRWA 0x65fcc494 (Sova Prime Bitcoin, spBTC; an ERC4626 vault on WBTC). Its share
    token uses Solady ERC20 permit. permit calls ecrecover with all remaining gas and reverts unless the result
    equals the owner. It has no ERC-1271 path. approve does the same act by a direct call. Not a proxy; owner()
    reverts; the strategy 0x617d is immutable and names this address as its sToken, and the registry lists it as
    a strategy token. State at block 26438999: totalSupply 0, totalAssets 0, no deposit hooks, maxDeposit unlimited.
    A simulated 1 WBTC deposit (balance and allowance set by state override) mints 1e18 shares, so the vault is
    dormant but open. Redemption runs from the strategy and spends the holder''s allowance to it. Rated INFORMATIONAL,
    PQ-19 signed-shortcut-lost; whose null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source confirms ECDSA-only permit and surviving approve; pinned checks establish zero shares and open deposits, matching PQ-19, with no duplicate finding."
  claims: "1ffda03e697da1e8469ee0bb63145d86c52d319b949dc14c025d0c1e5050607f"
related: []
---

## What happens

This Sova Prime Bitcoin vault has no shares at the block; anyone can deposit WBTC to mint shares. Share holders whose accounts take real code would lose permit and keep approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x65fcc494cb4d744057d0e0aec80615c780fab591#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.
- [deposit](https://etherscan.io/address/0x65fcc494cb4d744057d0e0aec80615c780fab591#code) is public and has no hooks; a simulated 1 WBTC deposit mints 1e18 shares; totalSupply is 0.

## Reviewer notes

### Mechanism

ManagedWithdrawRWA extends tRWA, a Solady ERC4626 vault whose shares are Solady's ERC20. permit (Solady ERC20 lines 389-469) checks the deadline, builds the EIP-712 digest with the owner's nonce, calls ecrecover with all remaining gas (line 448) and reverts with InvalidPermit unless the returned address equals owner (lines 454-457). Under EIP-8151 ecrecover returns nothing for an owner with real code, so the comparison reads the digest instead of an address and permit reverts. There is no ERC-1271 branch. approve (lines 186-208) stores the allowance of caller() with no signature, so a holder with real code keeps the same act by a direct call. Redemption runs only from the strategy (tRWA line 418; ManagedWithdrawRWA line 61) and spends the holder's allowance to the strategy (tRWA line 216), which permit or approve can grant. State at the block: totalSupply and totalAssets are 0; the strategy, an immutable (tRWA line 60), is 0x617d...0713 and names this address as its sToken; the registry 0xb7f9...1db8 lists this address as a strategy token; no deposit hooks are set; maxDeposit is unlimited; deposit (Solady ERC4626 lines 376-380) is public, and a simulated deposit of 1e8 WBTC units from an account given WBTC balance and conduit allowance by state override mints 1e18 shares. owner() reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit has none (Solady ERC20 lines 389-469).
- Ruled out: a rated issue: ecrecover is called with all remaining gas, and a permit is spent when submitted, so no other party holds a signature the vault checks later.
- Ruled out: a closed path: deposits are open at the block, as a simulated deposit shows.
- Ruled out: Permit2 as the same act: shares give Permit2 an infinite allowance, but redemption spends the holder's allowance to the strategy in this token, which only permit or approve sets.
- Ruled out: a proxy or implementation: the address runs its own code and is the token of a live strategy that the registry lists.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
