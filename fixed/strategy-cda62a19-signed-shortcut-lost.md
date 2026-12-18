---
id: strategy-cda62a19-signed-shortcut-lost
format: 2
title: Yield strategy share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval stops for a holder with real code; approve by direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2'
  name: Strategy
  project: yield-protocol
  code: verified
  code_url: https://etherscan.io/address/0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2#code
  copies: 9
  family: c2ea67794ceecb28c2bc9ca8dd765380
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of a permit signature once the holder's account takes
  real code.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: recover
  source: '0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2'
  file: '@yield-protocol/utils-v2/contracts/token/ERC20Permit.sol'
  line: 77
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2'
  file: '@yield-protocol/utils-v2/contracts/token/ERC20Permit.sol'
  line: 79
  has: signer != address(0) && signer == owner
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2'
  file: '@yield-protocol/utils-v2/contracts/token/ERC20.sol'
  lines:
  - 69
  - 70
  has: return _setAllowance(msg.sender, spender, wad);
  says: approve sets the caller's own allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2'
  fn: totalSupply()(uint256)
  is: 0
  says: no strategy shares exist at the block
  for:
  - what
- id: pool
  call: '0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2'
  fn: pool()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no pool is selected
  for:
  - what
- id: next-pool
  call: '0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2'
  fn: nextPool()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no next pool is set
  for:
  - what
- id: start-auth
  source: '0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2'
  file: '@yield-protocol/strategy-v2/contracts/Strategy.sol'
  lines:
  - 159
  - 161
  has: auth
  says: startPool is restricted to holders of its role
  for:
  - what
- id: start-mint
  source: '0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2'
  file: '@yield-protocol/strategy-v2/contracts/Strategy.sol'
  line: 205
  has: if (_totalSupply == 0) _mint(msg.sender, cached);
  says: starting a pool with no supply mints the first shares
  for:
  - what
- id: root
  call: '0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2'
  fn: hasRole(bytes4,address)(bool)
  args:
  - '0x00000000'
  - '0x3b870db67a45611cf4723d44487eaf398fac51e3'
  is: true
  says: this address holds the ROOT role, the admin of every function role
  for:
  - what
- id: team
  source: '0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2'
  file: '@yield-protocol/strategy-v2/contracts/Strategy.sol'
  line: 43
  has: Gateway to the Yield v2 Collateralized Debt Engine
  says: the verified source is Yield Protocol's strategy-v2, built on Yield v2
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-cda62a19, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19) for a dormant token. The Yield v2 strategy''s permit
    accepts only an ECDSA signature equal to the holder, with no ERC-1271 path; approve works directly. No shares,
    pool or next pool exist at the block, but the ROOT holder 0x3b87... (a contract holding the startPool role)
    can start a pool, so the path is not closed. Holds nothing; whose empty. Project yield-protocol rests on the
    source path @yield-protocol/strategy-v2. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (ERC20Permit.sol:77-79) with no ERC-1271, approve (ERC20.sol:69-70) stays direct; supply, pools, ROOT and role admins read on the node"
  claims: "55fe2c5fc81642e8187ac7a2eea6850a6c57eeed7898c3ef3665c57170ce4ed2"
related: []
---

## What happens

This Yield strategy share token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; approve still works. No shares exist and no pool is set; its root admin can start a new pool.

## Evidence

- [permit](https://etherscan.io/address/0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2#code) recovers the signer with ECDSA and requires it to equal the holder; it never asks the holder's account.
- [approve](https://etherscan.io/address/0xcda62a19da5ee9dc6e3110cf211b483046b0f7d2#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 55-84) builds the EIP-712 digest, recovers the signer with ecrecover on line 77 and requires it to be non-zero and equal to the owner named in the call (lines 78-81) before setting the allowance. Under EIP-8151 a holder whose account has real code recovers nothing, so its permit reverts. approve (ERC20.sol, lines 69-71) sets the caller's own allowance, so the same act stays open by a direct call. The code holds neither ERC-1271 selector. At the block totalSupply, pool and nextPool are all zero: the strategy holds no investment and has no holders. setNextPool and startPool (Strategy.sol, lines 135-206) are auth functions; startPool mints the first shares to its caller when the supply is zero (line 205). Their role admin is ROOT (getRoleAdmin returns 0x00000000 for both), which can grant itself either role; ROOT is held by 0x3b870db67a45611cf4723d44487eaf398fac51e3 (a contract).

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the runtime code holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a fixed gas amount for the recovery: permit uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: a closed path: the contract is dormant (no supply, no pool), but the ROOT holder 0x3b870db67a45611cf4723d44487eaf398fac51e3 can call setNextPool and startPool; whether that holder can still act was not read (it is a contract; its own keys need logs).
- Ruled out: copies: 8 other addresses run this code with their own state; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
