---
id: liquiditygaugev6-c7995d84-signed-shortcut-lost
format: 2
title: Holders of this Curve gauge lose permit once their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until an owner's account takes real code; nothing locks; approve still works; an EIP-7702 delegation
  recovers.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7995d84bcc245e7526aa953f3ded2231e1335c0'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xc7995d84bcc245e7526aa953f3ded2231e1335c0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve directly instead of permit once your account takes real code; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xc7995d84bcc245e7526aa953f3ded2231e1335c0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: recover
  source: '0xc7995d84bcc245e7526aa953f3ded2231e1335c0'
  file: LiquidityGaugeV6.vy
  lines:
  - 534
  - 579
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit's only signature check matches the recovered address to the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc7995d84bcc245e7526aa953f3ded2231e1335c0'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no final ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xc7995d84bcc245e7526aa953f3ded2231e1335c0'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy isValidSignature selector
  for:
  - what
- id: approve-fn
  selector: '0xc7995d84bcc245e7526aa953f3ded2231e1335c0'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - what
- id: approve-body
  source: '0xc7995d84bcc245e7526aa953f3ded2231e1335c0'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 529
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance by direct call, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transferfrom
  source: '0xc7995d84bcc245e7526aa953f3ded2231e1335c0'
  file: LiquidityGaugeV6.vy
  lines:
  - 482
  - 496
  has: self._transfer(_from, _to, _value)
  says: transferFrom moves an owner's balance once the caller's allowance covers it
  for:
  - notes
- id: supply
  call: '0xc7995d84bcc245e7526aa953f3ded2231e1335c0'
  fn: totalSupply()(uint256)
  is: 0
  says: no address holds a balance of this gauge at the block
  for:
  - what
- id: not-killed
  call: '0xc7995d84bcc245e7526aa953f3ded2231e1335c0'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - notes
- id: lp-token
  call: '0xc7995d84bcc245e7526aa953f3ded2231e1335c0'
  fn: lp_token()(address)
  is: '0x0024271a09284bbf227465a9af312667be62346e'
  says: the deposit token the gauge takes
  for:
  - notes
- id: lp-balance
  call: '0x0024271a09284bbf227465a9af312667be62346e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc7995d84bcc245e7526aa953f3ded2231e1335c0'
  is: 0
  says: the gauge holds none of its deposit token at the block
  for:
  - notes
- id: reward-count
  call: '0xc7995d84bcc245e7526aa953f3ded2231e1335c0'
  fn: reward_count()(uint256)
  is: 0
  says: no reward tokens are configured on the gauge
  for:
  - notes
- id: gas-forwarded
  bytecode: '0xc7995d84bcc245e7526aa953f3ded2231e1335c0'
  has: 60015afa
  says: the recovery precompile is called with all remaining gas, not a fixed amount
  for:
  - notes
- id: factory
  call: '0xc7995d84bcc245e7526aa953f3ded2231e1335c0'
  fn: factory()(address)
  is: '0x6a8cbed756804b16e05e741edabd5cb544ae21bf'
  says: the factory that deployed this gauge
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c7995d84, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — permit matches only the caller-named owner, no ERC-1271 selector,
    all gas forwarded to the precompile; gauge empty, not killed, one 90-day call left as open question (candidate).'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks re-ran clean at the block: permit's only signature check is the ecrecover-equals-owner comparison at line 573, neither ERC-1271 selector is in the 10,725 bytes, approve works without a signature, and the gauge holds nothing it tracks, so the migration notice is exactly what the code allows."
  claims: "a1aa5e90e5efc228b4f57f25c9d0bb6a241dcbbcd7314d622b9032dff21040d9"
related: []
---

## What happens

This Curve gauge lets a holder set an allowance by permit; it held no deposits at the block. Permit matches the recovered address only to the owner named in the call, so an owner whose account takes real code loses the gasless approval. A direct approve still works; an EIP-7702 delegation recovers.

## Evidence

- [permit](https://etherscan.io/address/0xc7995d84bcc245e7526aa953f3ded2231e1335c0#code) recovers the signature and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0xc7995d84bcc245e7526aa953f3ded2231e1335c0#code) sets the caller's own allowance without any signature.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-579) reads the named owner's nonce, builds the EIP-712 digest from the domain separator and requires ecrecover(digest, _v, _r, _s) == _owner (line 573) before writing allowance[_owner][_spender] (line 575). That match is the function's only signature check; the ERC-1271 interface at lines 27-28 is declared but never called. The compiler is Vyper 0.3.10, whose ecrecover is a staticcall to the recovery precompile carrying all remaining gas, so the change's higher recovery cost alone does not break the call. approve (lines 514-529) sets allowance[msg.sender][_spender] by direct call, and transferFrom (lines 482-496) moves the owner's balance once the caller's allowance covers it, so a permit allowance reaches the owner's deposit. State at block 26,438,999: the gauge is not killed, its total supply is 0, it holds none of its deposit token and no reward tokens are configured, so it holds nothing it tracks. The code is immutable (no proxy, no upgrade path), so nothing can restore the signed path for an account that has taken real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners whose accounts have code: permit's body (lines 534-579) holds only the ecrecover match, and neither the final nor the legacy isValidSignature selector is in the runtime code.
- Ruled out: A fixed-gas recovery, which under the change would fail for everyone: the code pushes the recovery precompile's address and then GAS before the staticcall (the study's scan of this code also found no fixed gas), so only owners whose accounts take real code lose the path.
- Ruled out: A stored or settable signer the recovered address is compared with: it is compared only with the owner argument of the call, and the same act stays open by approve, so this is a signed shortcut beside a direct call.
- Ruled out: A replay to cite: the study lists no replay for this code family and its trace window saw no recovery of a signer here, so the card rests on source and cites no transaction.
- Ruled out: A copy or an implementation behind a proxy: the code family holds this one address, and the scaffold read no proxy, so the row's address is the gauge users would call.

### Questions

- The one call to this address in the 90 days before the block came at block 26,302,230; which function it reached, and whether any permit has ever been used here, shows only in the transaction and the Approval logs, which this review cannot read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
