---
id: liquiditygaugev6-dd6b8c4a-signed-shortcut-lost
format: 2
title: Curve crv-USDS gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve from their own account instead of permit once that account takes real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose recovered signer equals the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-fn
  source: '0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f'
  file: LiquidityGaugeV6.vy
  line: 534
  has: def permit(
  says: permit is the function the recovery sits in (lines 534-579)
  for:
  - evidence-1
  - what
- id: approve-fn
  source: '0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f'
  file: LiquidityGaugeV6.vy
  line: 514
  has: 'def approve(_spender : address, _value : uint256) -> bool:'
  says: approve is the direct function for the same act
  for:
  - evidence-2
  - what
- id: approve
  source: '0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noncebump
  source: '0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f'
  file: LiquidityGaugeV6.vy
  lines:
  - 575
  - 576
  has: self.nonces[_owner] = unsafe_add(nonce, 1)
  says: permit consumes the signature in the same call, setting the allowance and the nonce
  for:
  - notes
- id: deposit
  source: '0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: gauge tokens are credited to the depositing users
  for:
  - whose
- id: team
  source: '0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: symbol
  call: '0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f'
  fn: symbol()(string)
  is: crv-USDS-gauge
  says: the gauge's token is the crv-USDS gauge deposit
  for:
  - what
- id: version
  call: '0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f'
  fn: version()(string)
  is: v6.1.0
  says: the deployed code reports the version the verified source sets
  for:
  - notes
- id: supply
  call: '0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: lpheld
  call: '0x3f3fa55cb5a9908efb10ac018c9f631789d87198'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - what
- id: noproxy
  storage: '0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - upgradeable
- id: ec-gas
  bytecode: '0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f'
  has: 60015afa
  says: the call to the signature precompile pushes the address 1 and takes its gas from the gas opcode, not a constant
  for:
  - notes
- id: no1271
  selector: '0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the deployed code
  for:
  - evidence-1
  - what
- id: no1271-legacy
  selector: '0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the deployed code
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dd6b8c4a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve LiquidityGaugeV6 crv-USDS gauge: permit takes only ECDSA (recovered
    signer must equal the named owner), so a holder whose account takes real code loses permit while direct approve
    and increase/decreaseAllowance keep working; gas comes from the GAS opcode (no constant), and the refuter re-derived
    the domain separator from the source immutables and ran a fresh live permit at block 26438999; migration notice,
    INFORMATIONAL PQ-19, nothing locked, gauge empty at the block. No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit is the function holding the recovery (line 534) and its only signature check is assert ecrecover(digest, _v, _r, _s) == _owner (line 573); approve (line 514) sets the caller's allowance with no signature (line 527) and permit consumes the signature in the same call (lines 575-576); neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the 10,725 runtime bytes; the recovery call takes its gas from the gas opcode (60015afa present), so no fixed-gas issue; the EIP-1967 implementation slot is empty, so the address is not a proxy; the gauge is empty and live at block 26,438,999 (totalSupply 0, LP balance 0, symbol crv-USDS-gauge, version v6.1.0, is_killed false); Curve.Fi is named in the verified source and gauge tokens credit depositing users (line 425). PQ-19 fits (a signed permit lost for an account whose code arrives, beside a direct approve that keeps working), and migration-notice always rates INFORMATIONAL because nothing breaks unless a holder moves its own account to code. No other card is filed for this contract."
  claims: "a702159840c30e4077c5755162c677e5cbe8b15d4d548c0d07ec35ba57c0c7d6"
related: []
---

## What happens

This Curve gauge for the crv-USDS pool lets a holder approve a spender with an ECDSA permit signature or with a direct approve call. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. At this block nobody holds its tokens.

## Evidence

- [permit](https://etherscan.io/address/0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f#code) requires the ECDSA signer to equal the named owner and has no ERC-1271 path.
- [approve](https://etherscan.io/address/0xdd6b8c4a3b0dce4b5b554d9b0cbfd6dfae83e86f#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] and bumps the owner's nonce (lines 575-576). Under EIP-8151 ecrecover returns nothing for an owner whose account holds real code, so the assert fails and permit stops for that owner; an account holding an EIP-7702 delegation still recovers. The recovery call in the deployed code takes its gas from the gas opcode, not a constant (PUSH1 0x01, GAS, STATICCALL), so it does not fail for lack of gas. approve (lines 514-530) sets allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call; increaseAllowance and decreaseAllowance also act for the caller without a signature. At block 26,438,999 totalSupply is 0, the gauge holds 0 of its LP token, reward_count is 0 and it is not killed; the study's 90-day read holds one call to the gauge.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the permit docstring (line 547) says it supports ERC-1271 wallets, but the code only compares ecrecover with _owner (line 573); neither ERC-1271 selector is in the deployed bytecode (checks no1271, no1271-legacy).
- Ruled out: a fixed gas amount (the rated fixed-gas issue): the recovery call in the deployed code takes its gas from the gas opcode, not a constant (check ec-gas); the source holds one ecrecover (line 573) and the study's scan counted one in this code.
- Ruled out: a rechecked signature (the rated shape where a migrating signer breaks another party): permit checks the signature and consumes it, setting the allowance and the nonce, in the same call; no other party holds it first (checks permit-fn, ecrecover, noncebump).
- Ruled out: an unused implementation or retired copy: the gauge is initialized (its name, symbol, lp_token and version read at the block), the study's 90-day read holds one call to it, and the scan lists this address alone in its code family.
- Ruled out: a second signed path left out: the one ecrecover in the source is in permit (line 573); no other function recovers a signature.
- Ruled out: a replay to cite: the dossier lists no replay for this address.
- Ruled out: the executable code holds no delegatecall, and the EIP-1967 implementation slot is empty (check noproxy): the code cannot be changed in place, so this notice needs no upgrade.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
