---
id: liquiditygaugev6-3461c04d-signed-shortcut-lost
format: 2
title: Curve cvxprismLP gauge permit stops working for holders with real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails only after a holder moves to real code; a direct approve call still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3461c04df342eec0d89e8481396d85075aab3214'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x3461c04df342eec0d89e8481396d85075aab3214#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call approve directly from the account instead of signing a permit once the account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x3461c04df342eec0d89e8481396d85075aab3214'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature whose recovered address is the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-set
  source: '0x3461c04df342eec0d89e8481396d85075aab3214'
  file: LiquidityGaugeV6.vy
  line: 575
  has: self.allowance[_owner][_spender] = _value
  says: after the signature check permit sets the owner's allowance
  for:
  - evidence-1
- id: approve
  source: '0x3461c04df342eec0d89e8481396d85075aab3214'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x3461c04df342eec0d89e8481396d85075aab3214'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 isValidSignature selector
  for:
  - what
- id: supply
  call: '0x3461c04df342eec0d89e8481396d85075aab3214'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge token's total supply is 0
  for:
  - what
- id: deposit
  source: '0x3461c04df342eec0d89e8481396d85075aab3214'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls LP tokens from the depositor into the gauge
  for:
  - whose
- id: withdraw
  source: '0x3461c04df342eec0d89e8481396d85075aab3214'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw returns LP tokens to the depositor
  for:
  - whose
- id: lp-held
  call: '0x76f75669faf76da6637c5fa63462b49bc81696e0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3461c04df342eec0d89e8481396d85075aab3214'
  is: '0'
  says: the gauge holds 0 of its LP token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3461c04d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "ba3abd74e4ad9acd8c0b2f4085f7a45c5739a6e4470454ab098352699f4bfc74"
related: []
---

## What happens

This Curve gauge token lets a holder set an allowance with an ECDSA-signed permit and has no smart-wallet check. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve still works. Permit has no pause, but no gauge tokens exist at this date.

## Evidence

- [permit](https://etherscan.io/address/0x3461c04df342eec0d89e8481396d85075aab3214#code) requires the ECDSA-recovered address to equal the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0x3461c04df342eec0d89e8481396d85075aab3214#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 533-579) builds the EIP-712 digest, asserts ecrecover(digest, v, r, s) == _owner (line 573), then writes allowance[_owner][_spender] and bumps the nonce (lines 575-576). The ERC1271 interface is declared (lines 27-28) and the docstring claims ERC-1271 support, but nothing calls it and the runtime code lacks the isValidSignature selector. approve (lines 513-530) writes allowance[msg.sender][_spender] for the caller with no signature, so the act stays open by a direct call. The gauge holds users' LP deposits (deposit line 430, withdraw line 459); at the block totalSupply is 0 and its LP token balance is 0, so no holder has tokens to approve today.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the interface is declared but never called, and the runtime code does not contain 0x1626ba7e.
- Ruled out: a rated issue: ecrecover is a Vyper builtin that forwards enough gas, and no other party's signature is checked later; nothing fails with nobody migrating.
- Ruled out: a proxy or upgrade: the tool reads upgradeable no and no admin; the code hash read at the block equals the dossier's.
- Ruled out: closed path: permit has no pause or kill guard (is_killed only stops CRV emission), so it stays open.
- Ruled out: other copies: the dossier lists none for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
