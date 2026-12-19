---
id: liquiditygaugev6-df103acc-signed-shortcut-lost
format: 2
title: Curve crvstUSDT gauge permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves its account to real code; approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf103acc4826c169b5e3ff874548cb82123e9f51'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xdf103acc4826c169b5e3ff874548cb82123e9f51#code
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
  source: '0xdf103acc4826c169b5e3ff874548cb82123e9f51'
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
  source: '0xdf103acc4826c169b5e3ff874548cb82123e9f51'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-from-code
  call: '0xdf103acc4826c169b5e3ff874548cb82123e9f51'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dead'
  - 1
  from: '0x6a8cbed756804b16e05e741edabd5cb544ae21bf'
  is: true
  says: 'approve called from the gauge''s factory, an account holding real code, returns true: the direct call keeps
    working for such an account'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-permit
  selector: '0xdf103acc4826c169b5e3ff874548cb82123e9f51'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed runtime code holds permit's selector, so the verified source above is the code that runs
  for:
  - what
- id: no-erc1271
  bytecode: '0xdf103acc4826c169b5e3ff874548cb82123e9f51'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector, so no smart-wallet signature path exists
  for:
  - evidence-1
  - what
- id: deposit
  source: '0xdf103acc4826c169b5e3ff874548cb82123e9f51'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: gauge tokens are credited to the depositing users
  for:
  - whose
- id: team
  source: '0xdf103acc4826c169b5e3ff874548cb82123e9f51'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
  - what
- id: symbol
  call: '0xdf103acc4826c169b5e3ff874548cb82123e9f51'
  fn: symbol()(string)
  is: crvstUSDT-gauge
  says: the gauge's token is the crvstUSDT gauge deposit
  for:
  - what
- id: supply
  call: '0xdf103acc4826c169b5e3ff874548cb82123e9f51'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: lpheld
  call: '0x678053c553b963f83798b54d7f69dec086d527ba'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdf103acc4826c169b5e3ff874548cb82123e9f51'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - what
- id: rewards
  call: '0xdf103acc4826c169b5e3ff874548cb82123e9f51'
  fn: reward_count()(uint256)
  is: 0
  says: no reward tokens are configured, so the gauge holds none
  for:
  - what
- id: killed
  call: '0xdf103acc4826c169b5e3ff874548cb82123e9f51'
  fn: is_killed()(bool)
  is: true
  says: the gauge's killed flag is set at the block
  for:
  - what
- id: killedrate
  source: '0xdf103acc4826c169b5e3ff874548cb82123e9f51'
  file: LiquidityGaugeV6.vy
  lines:
  - 241
  - 243
  has: 'if gauge_is_killed: rate = 0 new_rate = 0'
  says: when the killed flag is set, the gauge's CRV rate is zero
  for:
  - what
- id: unkill
  source: '0xdf103acc4826c169b5e3ff874548cb82123e9f51'
  file: LiquidityGaugeV6.vy
  lines:
  - 752
  - 760
  has: assert msg.sender == Factory(self.factory).admin()
  says: set_killed sets or clears the killed flag; only the factory's admin may call it
  for:
  - notes
- id: factoryadmin
  call: '0x6a8cbed756804b16e05e741edabd5cb544ae21bf'
  fn: admin()(address)
  is: '0xeDA0108D5bB8cdE2ba4A59E22F3Ed5d211C77187'
  says: the factory's admin, the only caller of set_killed, is this address at the block
  for:
  - notes
- id: admincode
  code: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
  is: contract
  bytes: 1254
  says: the factory's admin is a live contract at the block
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdf103acc4826c169b5e3ff874548cb82123e9f51'
  is: 0
  says: the gauge holds no ETH at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-df103acc, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve LiquidityGaugeV6 crvstUSDT gauge: permit asserts ecrecover(digest,
    _v, _r, _s) == _owner (line 573), so a holder whose account takes real code loses permit while direct approve
    keeps working; the refuter ran a fresh live permit (true), a permit naming the code-bearing factory as owner
    (reverts at the assert), and approve from that code account (true); the gauge is killed and empty at the block
    but the factory admin''s set_killed can restart it, so the path is not closed for good; no ERC-1271 selector
    in the runtime code; migration notice, INFORMATIONAL PQ-19 (the row''s old LOW re-rated by the card). No corrections.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit (lines 534-579) asserts ecrecover(digest, _v, _r, _s) == _owner (line 573), approve (line 527) sets the caller's allowance with no signature and an approve from the code-bearing factory returned true; the runtime code holds permit's selector (0xd505accf, so the verified source is the running code) and no ERC-1271 selector (0x1626ba7e absent); the gauge is killed and empty at block 26,438,999 (is_killed true zeroing the CRV rate at lines 241-243, totalSupply 0, LP balance 0, reward_count 0, 0 ETH), and set_killed (lines 752-760) is guarded only by the factory's admin (0xeda0108d, a live 1,254-byte contract at the block), so the path is not closed for good; Curve.Fi is named in the verified source and gauge tokens credit depositing users. PQ-19 fits (a signed permit lost for an account whose code arrives, beside a direct approve that keeps working), and migration-notice always rates INFORMATIONAL because nothing breaks unless a holder moves its own account to code. No other card is filed for this contract."
  claims: "94607d5f77ed03c8ea628e10b2e44935e6ce47d390dd6569168769ea3b616b7c"
related: []
---

## What happens

This crvstUSDT Curve gauge lets a holder approve a spender by ECDSA permit or by a direct approve call. A holder whose account takes real code loses permit; approve still works; an EIP-7702 delegation keeps it working. The gauge is killed (it pays no CRV) and empty: nobody holds its tokens.

## Evidence

- [permit](https://etherscan.io/address/0xdf103acc4826c169b5e3ff874548cb82123e9f51#code) requires the ECDSA signer to equal the owner and has no ERC-1271 path.
- [approve](https://etherscan.io/address/0xdf103acc4826c169b5e3ff874548cb82123e9f51#code) sets the allowance for the caller with no signature, so the same act stays open by a direct call.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-2612 digest and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets allowance[_owner][_spender] (line 575) and bumps the owner's nonce. Under the change the recovery returns nothing for an owner whose account holds real code, so the assert fails and permit stops for that owner; an account holding an EIP-7702 delegation still recovers. approve (lines 513-531) sets allowance[msg.sender][_spender] with no signature (line 527), so the same act stays open by a direct call from any account; a simulated call of approve from the gauge's factory, a contract holding real code, returns true. The ERC1271 interface (lines 27-28) is declared and never called, and the runtime code holds no ERC-1271 selector. At block 26,438,999 is_killed is true (the killed flag zeroes the gauge's CRV rate, lines 241-243), totalSupply is 0, the gauge holds 0 of its LP token, no reward tokens are configured and it holds no ETH; set_killed (lines 752-760), callable only by the factory's admin, can clear the flag. The study's 90-day read holds one call to the gauge.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the permit docstring (line 547) says it supports ERC-1271 wallets, but the code only compares ecrecover with _owner (line 573); the runtime code holds no ERC-1271 selector (check no-erc1271).
- Ruled out: a fixed gas amount: the recovery is Vyper's ecrecover builtin, which forwards all but a 64th of the gas; the scan lists no fixed gas constant and the dossier no replay for this address.
- Ruled out: an unused implementation or retired copy: the gauge is initialized (its name, symbol and lp token are set at the block), it is not a proxy, and the study's 90-day read holds one call to it; the family holds this address alone.
- Ruled out: a signature another party holds and this contract checks later: permit checks the signature in the same call that sets the allowance, so this is not the rated rechecked-signature pattern.
- Ruled out: a closed path: the killed flag only zeroes the CRV rate (lines 241-243); permit and approve run regardless, and set_killed (lines 752-760), callable by the factory's admin (0xeDA0108D5bB8cdE2ba4A59E22F3Ed5d211C77187), can clear it.
- Ruled out: wrong code: the keccak of the deployed runtime code equals the dossier's code hash, and the runtime code holds permit's selector (check sel-permit).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
