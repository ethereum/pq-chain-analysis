---
id: liquiditygaugev6-f7929348-signed-shortcut-lost
format: 2
title: ZUNPXETH-gauge holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf792934842e86f964bdf19a439797a6e3c9fe17b'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xf792934842e86f964bdf19a439797a6e3c9fe17b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 12
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xf792934842e86f964bdf19a439797a6e3c9fe17b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf792934842e86f964bdf19a439797a6e3c9fe17b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xf792934842e86f964bdf19a439797a6e3c9fe17b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xf792934842e86f964bdf19a439797a6e3c9fe17b'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xf792934842e86f964bdf19a439797a6e3c9fe17b'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: permit-guards
  source: '0xf792934842e86f964bdf19a439797a6e3c9fe17b'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert block.timestamp <= _deadline
  says: permit's guards before the signature are a non-zero owner and the deadline
  for:
  - what
- id: recover
  source: '0xf792934842e86f964bdf19a439797a6e3c9fe17b'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xf792934842e86f964bdf19a439797a6e3c9fe17b'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 529
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance
  for:
  - action
  - evidence-2
  - justification
- id: killed-effect
  source: '0xf792934842e86f964bdf19a439797a6e3c9fe17b'
  file: LiquidityGaugeV6.vy
  lines:
  - 237
  - 243
  has: rate = 0
  says: the killed flag zeroes the CRV rate in the checkpoint
  for:
  - what
- id: killed
  call: '0xf792934842e86f964bdf19a439797a6e3c9fe17b'
  fn: is_killed()(bool)
  is: 'true'
  says: the gauge is killed at the block
  for:
  - what
- id: supply
  call: '0xf792934842e86f964bdf19a439797a6e3c9fe17b'
  fn: totalSupply()(uint256)
  is: '0'
  says: nobody holds the gauge token at the block
  for:
  - what
- id: symbol
  call: '0xf792934842e86f964bdf19a439797a6e3c9fe17b'
  fn: symbol()(string)
  is: ZUNPXETH-gauge
  says: the token's symbol is ZUNPXETH-gauge
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f7929348, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the card is confirmed with value.whose empty; it must say whose the 8.14 USDT of leftover
    reward funds are (past depositors'' unclaimed rewards or the distributor''s), or stay a candidate with that
    question (the card was edited after this answer)'
- who: reader-47, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LiquidityGaugeV6 for the ZUNPXETH pool (verified): permit checks only an ECDSA signature against
    the owner (line 573); an ERC-1271 interface is declared but unused, and neither isValidSignature selector is
    in the runtime code. A holder whose account takes real code loses permit but keeps approve: migration notice,
    LOW to INFORMATIONAL, same pattern. The card states the gauge is killed (CRV rewards off) with zero supply,
    while permit stays live. Reader correction after the refuter: whose stays empty with a question (the 8.14 USDT
    held is a reward token whose period ended: past depositors'' rewards or the distributor''s leftover), so the
    card is a candidate.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573) after only owner and deadline guards (558-559); approve sets the caller's allowance unsigned (514-529); no 1271 selector"
  claims: "22e419cb377038fd573be61c3d9fbca3da54817ea21a244e312fd7167bc86763"
related: []
---

## What happens

The ZUNPXETH-gauge token lets a holder approve a spender by ECDSA-signed permit or by direct approve. At the block nobody holds it and its CRV rewards are off, but permit has no pause and stays live. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xf792934842e86f964bdf19a439797a6e3c9fe17b#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xf792934842e86f964bdf19a439797a6e3c9fe17b#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, line 534) checks only a non-zero owner and the deadline (lines 558-559), builds the EIP-712 digest and requires ecrecover to equal the owner (line 573) before it sets the allowance. approve (line 514) sets the caller's own allowance. The source declares an ERC1271 interface (line 28) but permit never calls it, and neither isValidSignature selector is in the runtime code. is_killed is true at the block; it only zeroes the CRV rate in _checkpoint (lines 237-243) and is not read by permit or approve. totalSupply is zero at the block, so no holder can use permit today; anyone who deposits LP tokens becomes a holder.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the interface is declared but neither selector 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a closed path: is_killed only stops CRV emissions (lines 237-243); permit's only guards are a non-zero owner and the deadline (lines 558-559).
- Ruled out: an implementation used only by proxies: this is a deployed gauge with its own state (symbol ZUNPXETH-gauge, lp_token set); the dossier lists no copies or proxies.
- Ruled out: another signed function: permit is the only ecrecover in the source (line 573).

### Questions

- Whose is the 8.14 USDT the gauge holds, a reward token whose period has ended: past depositors' unclaimed rewards or the reward distributor's leftover?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
