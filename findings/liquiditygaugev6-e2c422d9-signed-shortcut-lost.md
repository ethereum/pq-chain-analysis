---
id: liquiditygaugev6-e2c422d9-signed-shortcut-lost
format: 2
title: Curve gauge permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: The lost path is a gasless approval beside a direct call that still works, so nothing locks.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2c422d954db416a69fb29137fe552cce0e160e9'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xe2c422d954db416a69fb29137fe552cce0e160e9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Set allowances with approve directly before moving a holding account to real code; the permit path stops.
evidence_level: source
checks:
- id: permit-recovers
  source: '0xe2c422d954db416a69fb29137fe552cce0e160e9'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit approves only when ecrecover returns the owner named in the call
  for:
  - evidence-1
  - what
- id: permit-sets
  source: '0xe2c422d954db416a69fb29137fe552cce0e160e9'
  file: LiquidityGaugeV6.vy
  lines:
  - 575
  - 576
  has: self.allowance[_owner][_spender] = _value
  says: a passing permit sets that owner's allowance and steps the owner's nonce
  for:
  - what
- id: approve-direct
  source: '0xe2c422d954db416a69fb29137fe552cce0e160e9'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance from msg.sender, with no signature
  for:
  - action
  - justification
  - what
- id: team
  source: '0xe2c422d954db416a69fb29137fe552cce0e160e9'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as the author
  for:
  - project
- id: permit-works
  call: '0xe2c422d954db416a69fb29137fe552cce0e160e9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xB0Dee5B112077E26F969aa2e99FCeC7b3a03916f'
  - '0x00000000000000000000000000000000dEaD1337'
  - '1000000000000000000'
  - '340282366920938463463374607431768211455'
  - 28
  - '0x698e711f3097c7ca2c4412680d43311feaed750453178df255c9f73ee3c29048'
  - '0x22232095c437ce95b351c0e81d7f32d3ad8712be350d7c22f3bea4f05d5db3f8'
  is: true
  says: a permit signed by the owner's key approves at the block
  for:
  - what
- id: permit-empty
  call: '0xe2c422d954db416a69fb29137fe552cce0e160e9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xB0Dee5B112077E26F969aa2e99FCeC7b3a03916f'
  - '0x00000000000000000000000000000000dEaD1337'
  - '1000000000000000000'
  - '340282366920938463463374607431768211455'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x22232095c437ce95b351c0e81d7f32d3ad8712be350d7c22f3bea4f05d5db3f8'
  reverts: true
  says: a permit whose recovery returns nothing reverts at the block
  for:
  - evidence-2
  - justification
  - what
- id: approve-coded
  call: '0xe2c422d954db416a69fb29137fe552cce0e160e9'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000dEaD1337'
  - '1000000000000000000'
  from: '0xb0dee5b112077e26f969aa2e99fcec7b3a03916f'
  override:
    '0xb0dee5b112077e26f969aa2e99fcec7b3a03916f':
      code: '0x600160015500'
  is: true
  says: an account with real code approves by direct call at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-erc1271
  selector: '0xe2c422d954db416a69fb29137fe552cce0e160e9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the deployed code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: erc1271-reverts
  call: '0xe2c422d954db416a69fb29137fe552cce0e160e9'
  data: '0x1626ba7e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000410000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: 'calling isValidSignature on the gauge reverts: no ERC-1271 check exists to answer'
  for:
  - notes
- id: supply
  call: '0xe2c422d954db416a69fb29137fe552cce0e160e9'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the gauge token has no supply at the block: nobody holds it'
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'EIP-8151 as specified: ecrecover returns nothing when the recovered account has real code; an EIP-7702
    delegation still recovers'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e2c422d9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve LiquidityGaugeV6 gauge: the single assert ecrecover(digest,
    _v, _r, _s) == _owner at LiquidityGaugeV6.vy line 573 is the whole signed path; executed at block 26438999 a
    valid permit returns true, a permit whose recovery returns nothing reverts, and an account given real code by
    state override approves directly, so a holder whose account takes real code loses permit while direct approve
    keeps working and an EIP-7702 delegation keeps recovering; the ERC-1271 selector is absent and its call reverts;
    the gauge is empty (totalSupply 0) and whose is left unestablished (unclaimable residual CRV dust only); confirmed
    INFORMATIONAL PQ-19 migration notice. No corrections.'
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Candidate PQ-19 migration notice, correctly held at candidate because value.usd is 1 (priced CRV dust) and whose is not established: no reward token is registered, so claim_rewards pays nobody, deposit_reward_token only pulls tokens in, and the contract has no recovery or sweep path, so the balance is claimable by no known party \u2014 the open question is disclosed, not guessed. Every other claim is backed by a check re-run at the block (permit assert 573 and writes, executed permit-live/permit-empty/approve-coded, real ERC-1271 selector absent plus raw-selector call reverting, supply 0). A migration notice is INFORMATIONAL."
  claims: "deba1b1dbce19aefcb3d7f3da097ca164ab4a16f8f93bab6db8a1925e80d6a34"
related: []
---

## What happens

A holder approves a spender on this gauge token with an ECDSA permit or by a direct approve call. Under EIP-8151 a holder whose account takes real code loses the permit, because the recovery returns nothing. The direct call needs no signature and keeps working; no one held the token at the block.

## Evidence

- [permit](https://etherscan.io/address/0xe2c422d954db416a69fb29137fe552cce0e160e9#code) recovers each signature with ecrecover and requires it to equal the owner named in the call.
- [The token](https://etherscan.io/address/0xe2c422d954db416a69fb29137fe552cce0e160e9#code) rejects a permit whose recovery returns nothing and accepts a direct approve call from an account with real code.

## Reviewer notes

### Mechanism

permit (lines 533-579) asserts the deadline and that the owner is not zero, reads the owner's nonce, builds the EIP-712 digest over this contract's domain separator, and asserts ecrecover(digest, _v, _r, _s) == _owner (line 573) before setting allowance[_owner][_spender] and stepping the nonce (lines 575-576). The comparison has no fallback: the deployed code holds no isValidSignature selector and a call to it reverts, although a permit comment claims ERC-1271 support. approve (line 527) sets allowance[msg.sender][_spender] from the caller alone; increaseAllowance has the same shape. Under EIP-8151 ecrecover returns nothing when the recovered account has real code and still recovers an EIP-7702 delegation, so a holder whose account takes real code always fails line 573; the same assert was executed at the block with a permit whose recovery returns nothing, and it reverted. The same permit with the signature intact, and approve from an account with real code, succeeded at the block: the change is not live there, so the coded-owner failure is the specified one, not an observed one. The gauge is a Curve factory deployment (v6.1.0, on-chain name "Curve.fi FRAXcrvUSD Gauge Deposi", factory 0x6a8cbed756804b16e05e741edabd5cb544ae21bf); its token had no supply at the block and the gauge itself was called once in the 90 days before it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for contract wallets beside the recovery: the deployed code holds no isValidSignature selector and a call to it reverts.
- Ruled out: Another signed path: the code's one ecrecover call is in permit; no other function takes a signature.
- Ruled out: A shut or broken signed path: a permit from a fresh key succeeded at the block, though the token had no supply for anyone to use it.
- Ruled out: The direct path failing for migrated accounts: an approve call from an account with real code succeeded at the block.
- Ruled out: The change already live: a permit with real code at the owner's account still succeeded at the block and at a later block on the same node, so the failure is the change's specified one, not an observed one.

### Questions

- Whose is the about-$1 of CRV the gauge holds at the block: no reward token is registered (reward_count 0), so claim_rewards pays nobody, deposit_reward_token only pulls tokens in, and the contract has no recovery or sweep path — the balance looks stuck for every party, which would leave whose unestablishable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
