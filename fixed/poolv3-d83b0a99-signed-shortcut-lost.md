---
id: poolv3-d83b0a99-signed-shortcut-lost
format: 2
title: Loop BTC pool share permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit checks only ECDSA; a holder whose account takes real code keeps the direct approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd83b0a990ac3dbc9a5f3862b84883da78f286283'
  name: PoolV3
  code: verified
  code_url: https://etherscan.io/address/0xd83b0a990ac3dbc9a5f3862b84883da78f286283#code
  copies: 2
  family: 822526aea538258f33ca78bed45d2041
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders of lpBTC shares with a direct approve call, not a signed permit, once a holder's account
  takes real code.
evidence_level: source
checks:
- id: shares
  source: '0xd83b0a990ac3dbc9a5f3862b84883da78f286283'
  file: src/PoolV3.sol
  line: 50
  has: contract PoolV3 is ERC4626, ERC20Permit
  says: the pool's share token includes the OpenZeppelin permit
  for:
  - what
- id: permit
  source: '0xd83b0a990ac3dbc9a5f3862b84883da78f286283'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 64
  - 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the share owner
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0xd83b0a990ac3dbc9a5f3862b84883da78f286283'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 136
  - 139
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xd83b0a990ac3dbc9a5f3862b84883da78f286283'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no pool shares exist at the block
  for:
  - what
- id: paused
  call: '0xd83b0a990ac3dbc9a5f3862b84883da78f286283'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the pool is not paused, so deposits that mint shares are open
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d83b0a99, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). The Loop BTC pool (a modified Gearbox PoolV3)
    has an ECDSA-only permit on its lpBTC shares, with no ERC-1271 path, and approve is not overridden, so the direct
    approval works. No shares exist at the block and deposits are open (the lock blocks only withdraw and redeem);
    it holds 0 WBTC and 0 ETH. Project empty (the source credits Gearbox, but the team running this copy is not
    shown). The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20Permit.sol:64-65 requires ECDSA.recover == owner and ERC20.sol:136-139 approve sets the same allowance directly; PoolV3 overrides neither; supply 0 and not paused on node."
  claims: "ff92fa0abdbed0d91dbfe1698ae570f93aecc0facbd5d22c09f1eead25e894d4"
related: []
---

## What happens

This pool's lpBTC shares offer a signed permit: an allowance is set when the ECDSA signature recovers the share owner. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. At the block no shares exist, and deposits are not paused.

## Evidence

- [permit](https://etherscan.io/address/0xd83b0a990ac3dbc9a5f3862b84883da78f286283#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve](https://etherscan.io/address/0xd83b0a990ac3dbc9a5f3862b84883da78f286283#code) sets the same allowance for the caller without a signature.

## Reviewer notes

### Mechanism

PoolV3 inherits OpenZeppelin 4 ERC20Permit for its share token (PoolV3.sol line 50). permit (ERC20Permit.sol lines 49-68) hashes the EIP-712 permit, recovers the signer with ECDSA.recover, requires signer == owner and calls _approve. ERC20.approve (lines 136-140) sets the same allowance for msg.sender directly. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; approve and increaseAllowance stay open. Nothing else in the pool recovers a signature. At block 26,438,999 totalSupply is 0, so no holder is affected today; deposits are not paused.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: ERC20Permit.permit has none (lines 64-65); PoolV3 itself has no other recovery.
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile through the ecrecover builtin, which forwards all gas.
- Ruled out: a rechecked signature: the permit is checked in the same call that sets the allowance.
- Ruled out: unused implementation: the address is a deployed pool with its own name and state (name Loop BTC, not paused), not code behind a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
