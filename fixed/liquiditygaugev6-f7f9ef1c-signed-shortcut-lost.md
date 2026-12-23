---
id: liquiditygaugev6-f7f9ef1c-signed-shortcut-lost
format: 2
title: Gauge holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7f9ef1ce4f496413a490e3925ac4a5f3570503b'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xf7f9ef1ce4f496413a490e3925ac4a5f3570503b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: ecrec
  source: '0xf7f9ef1ce4f496413a490e3925ac4a5f3570503b'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0xf7f9ef1ce4f496413a490e3925ac4a5f3570503b'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 576
  has: assert block.timestamp <= _deadline
  says: the path of permit from its owner check to its nonce bump reads only the owner, the deadline, the nonce
    and the signature
  for:
  - evidence-1
  - what
- id: set-allowance
  source: '0xf7f9ef1ce4f496413a490e3925ac4a5f3570503b'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: approve-body
  source: '0xf7f9ef1ce4f496413a490e3925ac4a5f3570503b'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xf7f9ef1ce4f496413a490e3925ac4a5f3570503b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xf7f9ef1ce4f496413a490e3925ac4a5f3570503b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: runtime
  bytecode: '0xf7f9ef1ce4f496413a490e3925ac4a5f3570503b'
  has: 5f3560e01c
  says: the code is a callable contract that dispatches on the function selector, not a blueprint
  for:
  - what
- id: supply
  call: '0xf7f9ef1ce4f496413a490e3925ac4a5f3570503b'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at this address at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f7f9ef1c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-103, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Gauge holders whose accounts take real
    code lose permit; approve still works. The refuter agreed and the card check accepted.'
- who: "reader-103"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover == _owner (LiquidityGaugeV6.vy:573) with no guard but owner and deadline (558-559) and no 1271 selector; approve (514-527) sets the caller's own allowance"
  claims: "10885be4bd1bcdea9ec4cc5e6bbe6145a941d482fbc02a7bcb234bfd6fa4b27a"
related: []
---

## What happens

This gauge's deposit token lets a holder approve a spender by ECDSA-signed permit or by a direct approve call. Permit never asks the holder's account, so a holder whose account takes real code loses it; an EIP-7702 delegation still works. Permit has no switch and is live; no gauge tokens exist yet.

## Evidence

- [permit](https://etherscan.io/address/0xf7f9ef1ce4f496413a490e3925ac4a5f3570503b#code) checks the owner, deadline and nonce, then requires ECDSA to recover the owner; it never asks the owner's account.
- [approve](https://etherscan.io/address/0xf7f9ef1ce4f496413a490e3925ac4a5f3570503b#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-579) asserts the owner is not zero (558) and the deadline has not passed (559), reads the owner's nonce (561), builds the EIP-712 digest from the contract's own domain separator, and asserts that ecrecover returns the owner (573). It then sets the allowance (575) and bumps the nonce (576). No flag, pause, kill switch or cap is read on the way: is_killed is read only by the CRV checkpoint (line 237) and only zeroes the emission rate. approve (lines 513-530) sets the caller's own allowance; increaseAllowance and decreaseAllowance adjust it by direct call. Under EIP-8151 the recovery returns nothing for an owner with real code, so its permits are refused; a delegated owner still recovers. totalSupply is 0 at the block, so no holder has anything to approve yet.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the NatSpec of permit says it supports ERC-1271 and an ERC1271 interface is declared (line 27), but nothing calls it; neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: another signed function: permit (line 573) is the only ecrecover in the source.
- Ruled out: a blueprint never used alone: the runtime code at this address starts with the function dispatcher, not a blueprint preamble, so it is a callable gauge; it is not a proxy.
- Ruled out: a guard that closes permit: none is read on its path (lines 558-576); is_killed does not touch it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
