---
id: liquiditygaugev6-ce386ccf-signed-shortcut-lost
format: 2
title: rsCOMAI-gauge holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the gasless approval path, and only by taking real code on its account; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use a direct approve call once the holding account takes real code; this gauge's permit has no contract-wallet
  fallback.
evidence_level: source
checks:
- id: recover
  source: '0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signature and requires the signer to equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd'
  file: LiquidityGaugeV6.vy
  lines:
  - 559
  - 578
  has: self.allowance[_owner][_spender] = _value
  says: after the deadline and signature checks, permit writes the holder's allowance and bumps the nonce
  for:
  - what
- id: approve-allowance
  source: '0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve writes the caller's allowance with no signature on the way
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd'
  has: '0x1626ba7e'
  absent: true
  says: no ERC-1271 isValidSignature selector appears in the runtime code
  for:
  - action
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd'
  has: '0x20c13b0b'
  absent: true
  says: no legacy isValidSignature selector appears either
  for:
  - notes
- id: supply
  call: '0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd'
  fn: totalSupply()(uint256)
  is: 0
  says: 'the gauge token has no supply at the block: nobody holds it'
  for:
  - what
- id: not-killed
  call: '0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - what
- id: name-check
  call: '0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd'
  fn: name()(string)
  is: Curve.fi rsCOMAI Gauge Deposit
  says: the gauge's own name at the block
  for:
  - what
- id: symbol
  call: '0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd'
  fn: symbol()(string)
  is: rsCOMAI-gauge
  says: the gauge token's symbol, named in the title
  for:
  - notes
- id: lptoken
  call: '0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd'
  fn: lp_token()(address)
  is: '0x32e3d73f398d874a5333a33cab08d400d5dc60a2'
  says: the gauge is initialized for this pool token, so it is a deployed gauge, not a blueprint
  for:
  - notes
- id: lpbal
  call: '0x32e3d73f398d874a5333a33cab08d400d5dc60a2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd'
  is: 0
  says: the gauge holds no pool tokens at the block
  for:
  - notes
- id: crv
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd'
  is: 0
  says: the gauge holds no CRV at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd'
  is: 0
  says: the gauge holds no ETH at the block
  for:
  - notes
- id: team
  source: '0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve.Fi as the author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ce386ccf, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — rsCOMAI gauge live but empty at the block, no ERC-1271 selector
    in the 10,725 bytes, approve direct, fixed gas ruled out by the GAS operand.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 checks re-run green at block 26438999 and every claim is backed: permit's only recovery is the raw ecrecover-equals-owner assert (line 573), neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) appears in the 10,725-byte runtime code despite the stale docstring, approve writes the caller's allowance with no signature, the ecrecover staticcall forwards all remaining gas so no fixed-gas failure applies, and the gauge is live but empty (supply 0, 0 LP, 0 CRV, 0 ETH). PQ-19, INFORMATIONAL migration notice holds."
  claims: "90b225540dcd03cd55ce8350e00a6410468f4e10afd8af3a75c8d688b4c038ce"
related: []
---

## What happens

This Curve gauge takes a holder's EIP-2612 permit or a direct approve; both set a spender's allowance. An owner whose account takes real code stops recovering, so permit reverts; an EIP-7702 delegation still works. The gauge is not killed but has no depositors, so nobody is affected today.

## Evidence

- [permit](https://etherscan.io/address/0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd#code) recovers the signature and requires it to equal the holder; the code never asks a contract wallet.
- [approve](https://etherscan.io/address/0xce386ccfb6ce1d4a37aefb7887cf07dd00bcbcbd#code) sets the caller's allowance with no signature, so the same act stays open by direct call.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-581) rebuilds the EIP-2612 digest, then line 573 asserts that ecrecover(digest, _v, _r, _s) equals the _owner named in the call; on success line 575 writes allowance[_owner][_spender] and line 576 bumps the nonce. The doc comment claims contract-wallet support, but nothing calls isValidSignature: neither its selector (0x1626ba7e) nor the legacy one (0x20c13b0b) appears in the runtime code. approve (lines 514-527) writes allowance[msg.sender][_spender] from the caller with no signature. In the bytecode, the one call to the ecrecover precompile is PUSH1 0x01 GAS STATICCALL: it forwards all remaining gas, so no fixed-gas failure is possible; only the owner comparison changes. Under EIP-8151 an owner whose account has real code (not a 7702 delegation) recovers nothing, the assert fails, and permit reverts for that owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test branch for owners with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) appears anywhere in the 10,725-byte runtime code, and the whole permit body (lines 534-581) has no such branch despite its doc comment.
- Ruled out: a fixed-gas recovery beside the code issue: the bytecode's one call to the ecrecover precompile passes the GAS opcode (PUSH1 0x01 GAS STATICCALL), so it forwards all remaining gas; the study's scan also records no constant gas for this code.
- Ruled out: another signed path: the source's only ecrecover is line 573, and the bytecode's only call to the precompile is permit's (128-byte input, 32-byte output).
- Ruled out: an unused or retired address: the gauge was initialized (lp_token() returns the pool token, name and symbol are set), is not killed, and was called once in the 90 days before the block; but its token has no supply, and its pool-token, CRV and ETH balances are all zero at the block.
- Ruled out: a proxy or blueprint: this address holds the full 10,725-byte Vyper runtime (0x8cb43b79...) and was initialized, so it is the gauge itself; the dossier names no other address running this code.
- Ruled out: a real transaction to cite: the study holds no replay of this code family (scan.families.*.replays is empty), so the card rests on verified source and state only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
