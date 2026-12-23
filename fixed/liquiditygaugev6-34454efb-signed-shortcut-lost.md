---
id: liquiditygaugev6-34454efb-signed-shortcut-lost
format: 2
title: Gauge holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut stops for a holder that moves to real code; a direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34454efbba74f4637f8378d8f282ed54841267e1'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x34454efbba74f4637f8378d8f282ed54841267e1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve with a direct call instead of permit before their accounts take real code.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0x34454efbba74f4637f8378d8f282ed54841267e1'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature that recovers to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x34454efbba74f4637f8378d8f282ed54841267e1'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
- id: approve
  source: '0x34454efbba74f4637f8378d8f282ed54841267e1'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x34454efbba74f4637f8378d8f282ed54841267e1'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code never calls the ERC-1271 isValidSignature selector
  for:
  - what
- id: name
  call: '0x34454efbba74f4637f8378d8f282ed54841267e1'
  fn: name()(string)
  is: Curve.fi SpankR Gauge Deposit
  says: the gauge is the Curve gauge of the SpankR pool token
  for:
  - what
- id: supply
  call: '0x34454efbba74f4637f8378d8f282ed54841267e1'
  fn: totalSupply()(uint256)
  is: '0'
  says: no gauge tokens exist at the block
  for:
  - what
- id: killed
  call: '0x34454efbba74f4637f8378d8f282ed54841267e1'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-34454efb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; whose
    empty at usd 0; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "30e22c5d1515a2cc1da55a1f42f4d2ee22ced540d07e3631264157e663712d83"
related: []
---

## What happens

This Curve gauge for the SpankR pool lets a holder approve a spender by an ECDSA permit signature or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. Permit is open, but nobody holds gauge tokens.

## Evidence

- [permit](https://etherscan.io/address/0x34454efbba74f4637f8378d8f282ed54841267e1#code) sets the allowance only when the ECDSA signer equals the owner; approve needs no signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-712 digest with the owner's nonce and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets the allowance (line 575). No other check runs: the ERC1271 interface is declared (line 27) and the docstring says smart contract wallets are supported (line 547), but permit never calls isValidSignature and its selector is absent from the runtime code. Under EIP-8151 an owner whose account has real code recovers to nothing, so its permit reverts. approve (lines 514-530) sets the allowance for msg.sender with no signature, so the holder keeps the same act by a direct call. is_killed (false at the block) only stops CRV emissions in _checkpoint (lines 237-247) and does not gate permit, deposit or approve. totalSupply is 0 at the block, so no account holds gauge tokens for a permit to approve today. The address's one call in the 90 days to the block was a SetGaugeManager on 2026-10-30 (tx 0xf881992c9c0779138b24164a162616b388be6df82131df6f3e24d70bf564ec11).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (line 573), and the isValidSignature(bytes32,bytes) selector 0x1626ba7e is absent from the runtime code, despite the docstring at line 547.
- Ruled out: a closed path: permit has no pause or kill guard; is_killed is false and gates only CRV emissions (lines 237-247).
- Ruled out: a rated issue: ecrecover is a builtin given all gas, and nothing here checks a signature another party already acted on.
- Ruled out: holdings: ETH 0, the LP token balance of the gauge is 0, totalSupply 0 and reward_count 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
