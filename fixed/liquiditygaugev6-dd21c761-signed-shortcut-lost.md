---
id: liquiditygaugev6-dd21c761-signed-shortcut-lost
format: 2
title: Curve XAUtPAXG gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder's signed approval stops when the account takes real code; approve still works and nothing
  is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdd21c76187d305d06a6e26e84339a18e4e4c409d'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xdd21c76187d305d06a6e26e84339a18e4e4c409d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to call approve from the account itself once that account takes real code; permit stops for
  it.
evidence_level: source
checks:
- id: code
  code: '0xdd21c76187d305d06a6e26e84339a18e4e4c409d'
  is: contract
  bytes: 10725
  says: the address holds contract code, 10,725 bytes, the size of the verified source
  for:
  - notes
- id: ecrecover
  source: '0xdd21c76187d305d06a6e26e84339a18e4e4c409d'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only a signature whose recovered signer equals the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xdd21c76187d305d06a6e26e84339a18e4e4c409d'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: erc1271
  bytecode: '0xdd21c76187d305d06a6e26e84339a18e4e4c409d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: erc1271-legacy
  selector: '0xdd21c76187d305d06a6e26e84339a18e4e4c409d'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: 'the change: ecrecover returns nothing for a recovered account with real code and still recovers a 7702
    delegation'
  for:
  - justification
  - what
- id: symbol
  call: '0xdd21c76187d305d06a6e26e84339a18e4e4c409d'
  fn: symbol()(string)
  is: XAUtPAXG-gauge
  says: the gauge's token is the XAUtPAXG pool's gauge deposit
  for:
  - what
- id: supply
  call: '0xdd21c76187d305d06a6e26e84339a18e4e4c409d'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - justification
  - what
- id: lpheld
  call: '0xc1693177f97237e3108c7e5aa7a24b692a5bd4bd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdd21c76187d305d06a6e26e84339a18e4e4c409d'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - justification
  - what
- id: crvheld
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdd21c76187d305d06a6e26e84339a18e4e4c409d'
  is: 0
  says: the gauge holds no CRV
  for:
  - justification
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdd21c76187d305d06a6e26e84339a18e4e4c409d'
  is: 0
  says: the gauge holds no ETH
  for:
  - justification
  - what
- id: killed
  call: '0xdd21c76187d305d06a6e26e84339a18e4e4c409d'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - notes
- id: team
  source: '0xdd21c76187d305d06a6e26e84339a18e4e4c409d'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dd21c761, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve LiquidityGaugeV6 XAUtPAXG gauge: EIP-2612 permit recovers
    with ecrecover and requires equality with the named owner (LiquidityGaugeV6.vy:573), so a holder whose account
    takes real code loses permit while direct approve (line 527) keeps working; the docstring claims ERC-1271 support
    but no selector is in the runtime code, so permit has never worked for contract owners; migration notice, INFORMATIONAL
    PQ-19, nothing locked, gauge live but empty at block 26438999. Correction: the author''s erc1271 check probed
    the wrong overload (isValidSignature(bytes,bytes) 0x20c13b0b); the refuter verified both it and ERC-1271''s
    real isValidSignature(bytes32,bytes) 0x1626ba7e absent, so the sentence stands.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit exists (source line 573 asserts ecrecover(digest, _v, _r, _s) == _owner), approve sets the caller's allowance with no signature (line 527), and neither isValidSignature selector (0x1626ba7e ERC-1271, 0x20c13b0b legacy) is in the 10,725 runtime bytes; the gauge is not killed and empty at block 26,438,999 (totalSupply 0, LP balance 0, CRV 0, 0 ETH), its symbol reading XAUtPAXG-gauge; Curve.Fi is named in the verified source. PQ-19 fits (a signed permit lost for an account whose code arrives, beside a direct approve that keeps working), and migration-notice always rates INFORMATIONAL because nothing breaks unless a holder moves its own account to code. No other card is filed for this contract."
  claims: "0544914989302b8675cfb102ac9fee1c2f82ed75b927ad7adc32669d6d8d5eee"
related: []
---

## What happens

This Curve gauge for the XAUtPAXG pool lets a holder set an allowance by permit or by a direct approve call. A holder whose account takes real code loses permit; approve still works, and a 7702 delegation keeps it working. At this block nobody holds its tokens and it holds no ETH or LP token.

## Evidence

- [permit](https://etherscan.io/address/0xdd21c76187d305d06a6e26e84339a18e4e4c409d#code) requires the ECDSA signer to equal the owner; the code has no ERC-1271 path.
- [approve](https://etherscan.io/address/0xdd21c76187d305d06a6e26e84339a18e4e4c409d#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest and asserts ecrecover(digest, _v, _r, _s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and bumps the owner's nonce. Under the change ecrecover returns nothing when the recovered account holds real code, so the assert fails and permit stops for an owner whose account takes real code; an account holding an EIP-7702 delegation still recovers. approve (lines 514-530) sets allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call; increaseAllowance and decreaseAllowance likewise set the caller's own allowance. The permit docstring (line 547) claims ERC-1271 support, but the interface (lines 27-28) is never called and the ERC-1271 selector is absent from the runtime code, so permit has never worked for owners that are contracts. At block 26,438,999 the gauge is not killed, its totalSupply is 0 and it holds no ETH, CRV or LP token; the study's 90-day read holds one call to the gauge.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the permit docstring (line 547) says it supports ERC-1271 wallets, but the code only compares ecrecover with _owner (line 573) and the ERC-1271 selector is absent from the runtime code (check erc1271).
- Ruled out: a fixed gas amount on the recovery: the source calls Vyper's ecrecover builtin, which forwards all but a 64th of the remaining gas and takes no gas argument (line 573), and the dossier lists no replay for this address.
- Ruled out: a signature another party already holds and the contract checks later: permit checks the signature in the same call that sets the allowance; nobody holds it first.
- Ruled out: an unused implementation or retired copy: the gauge is initialized (its symbol and lp_token are read at the block, and it is not killed, check killed) and the study's 90-day read holds one call to it.
- Ruled out: an owner or admin sweep that moves funds without a signature: the gauge's only balance-moving functions are user deposits, withdrawals, transfers and reward claims for the caller or a named user; set_killed (line 752) only stops CRV emission and moves nothing.
- Ruled out: a closed path: permit is open at the block for plain accounts and nothing about the change affects an account that keeps its key un-migrated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
