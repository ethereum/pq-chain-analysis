---
id: liquiditygaugev6-c9817964-signed-shortcut-lost
format: 2
title: Curve gauge holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost, and only when a holder's account takes real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc98179648625316a8e1763e58256d31f517ea02a'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xc98179648625316a8e1763e58256d31f517ea02a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Tell depositors that permit stops once their account takes real code; a direct approve call from the account
  still works.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc98179648625316a8e1763e58256d31f517ea02a'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the signature only if ECDSA recovery returns the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xc98179648625316a8e1763e58256d31f517ea02a'
  file: LiquidityGaugeV6.vy
  lines:
  - 558
  - 559
  has: assert block.timestamp <= _deadline
  says: the only guards before the recovery are a non-zero owner and a deadline
  for:
  - what
- id: approve
  source: '0xc98179648625316a8e1763e58256d31f517ea02a'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0xc98179648625316a8e1763e58256d31f517ea02a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector, in neither its plain nor its shifted form
  for:
  - evidence-1
  - what
- id: gas
  bytecode: '0xc98179648625316a8e1763e58256d31f517ea02a'
  has: 60015afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas, not a fixed amount
  for:
  - notes
- id: team
  source: '0xc98179648625316a8e1763e58256d31f517ea02a'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: lp
  call: '0xc98179648625316a8e1763e58256d31f517ea02a'
  fn: name()(string)
  is: Curve.fi ynRWAx/USD Gauge Deposit
  says: this gauge is the ynRWAx/USD pool's gauge
  for:
  - notes
- id: supply
  call: '0xc98179648625316a8e1763e58256d31f517ea02a'
  fn: totalSupply()(uint256)
  is: 41021818771469182044976
  says: 41,021.818771469182044976 gauge tokens (18 decimals) are minted, so the gauge is in use
  for:
  - what
- id: lpbal
  call: '0xf05bc5c38a8f5e3d98c72f11bc59e713f8a32228'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc98179648625316a8e1763e58256d31f517ea02a'
  is: 41021818771469182044976
  says: the gauge holds 41,021.818771469182044976 of its pool's 18-decimal LP token, the depositors' deposits
  for:
  - what
  - whose
- id: killed
  call: '0xc98179648625316a8e1763e58256d31f517ea02a'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - what
- id: version
  call: '0xc98179648625316a8e1763e58256d31f517ea02a'
  fn: version()(string)
  is: v6.1.0
  says: the code that runs reports the verified source's version
  for:
  - notes
- id: deposit
  source: '0xc98179648625316a8e1763e58256d31f517ea02a'
  file: LiquidityGaugeV6.vy
  line: 430
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit pulls the depositor's own LP tokens into the gauge
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9817964-2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Curve ynRWAx/USD gauge (verified source, LiquidityGaugeV6.vy): its permit (line 573, ecrecover(...)
    == _owner, no ERC-1271 branch) fails for holders whose accounts take real code, while direct approve keeps working
    — PQ-19, INFORMATIONAL (the row was LOW): the migration-notice shape, not a rated loss. The gauge is live and
    holds value in kind: 41,021.818771469182044976 of its 18-decimal ynRWAx/USD LP tokens (equal to totalSupply,
    depositors'' funds), is_killed() false, 13 calls in 90 days — the $0 priced value just means the LP token is
    unpriced. The permit docstring claims ERC-1271 support, but the interface is never called; selector 0x1626ba7e
    and the OZ 5.6 shifted byte shape (0x0b135d3f) are both absent from the 10,725-byte runtime code. The recovery
    forwards all remaining gas (bytecode 60015afa), so nothing fails for everyone, and no real permit transaction
    of this family is in the study''s replay record — no PQ-18 sender-gas-limit claim was made. Refuters: both agreed
    with no objections (the first on all 13 refuter attempts with checks re-run at the block; the second on the
    permit guards, the absent fallback and code check, the surviving direct approve, and its own reads of the lp_token,
    the balance, the kill state, the version and the absent selector); reader settled from the sheet.'
- who: "reader-80"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers only via ecrecover (LiquidityGaugeV6.vy:573) and never calls the owner's code, while approve sets the caller's allowance by direct call; every check re-ran ok at the block."
  claims: "dd6427ba19b26b1e8cb85cd66a09128369d50f972387385461d4071762b5c013"
related: []
---

## What happens

This Curve gauge lets a holder approve a spender by signed permit or by a direct approve call. A holder whose account takes real code loses permit; EIP-7702 delegation still recovers. Approve still works, so nothing is locked. The live gauge holds 41,021.8 ynRWAx/USD LP tokens deposited by users.

## Evidence

- [permit](https://etherscan.io/address/0xc98179648625316a8e1763e58256d31f517ea02a#code) approves only when ECDSA recovery returns the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0xc98179648625316a8e1763e58256d31f517ea02a#code) sets the caller's own allowance without any signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) asserts a non-zero owner and an unexpired deadline (558-559), builds the EIP-712 digest with the owner's nonce, and requires ecrecover(digest, v, r, s) == _owner (573) before setting allowance[_owner][_spender] (575) and bumping the nonce. The ERC1271 interface is declared (27-28) but never called; the isValidSignature selectors 0x1626ba7e and 0x20c13b0b are absent from the runtime code. Under the change a recovery of an account with real code returns nothing, so the assert fails and permit reverts for that holder; an EIP-7702 delegation still recovers. approve (514-530), increaseAllowance (583-597) and decreaseAllowance (601-615) set or change the caller's own allowance with no signature. The recovery forwards all remaining gas (60 01 5a fa), so no call layer fails for everyone. The gauge is live: is_killed() is false and the kill flag only zeroes emissions; totalSupply() reads 41,021.818771469182044976 gauge tokens (18 decimals) and the gauge holds the same 41,021.818771469182044976 ynRWAx/USD LP tokens (0xf05bc5c38a8f5e3d98c72f11bc59e713f8a32228, 18 decimals), which deposit() pulls in from depositors (line 430). The study's tables count 13 transactions that called this gauge in the 90 days to the block. Permit is the only function in the source that recovers a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the interface is declared but never called, and the isValidSignature selectors are absent from the runtime code (the no1271 check rules out both the final and the shifted byte shape).
- Ruled out: a rated loss instead of a notice: permit is checked in the same call that sets the allowance, and approve does the same act by a direct call, so nothing is locked.
- Ruled out: a closed or dormant gauge: is_killed() is false, the kill flag only zeroes emissions, and the gauge holds 41,021.8 LP tokens of deposits.
- Ruled out: a fixed gas amount on the recovery: the code calls the precompile with all remaining gas (the gas check), so no call fails for everyone.
- Ruled out: a wrong-code read: the on-chain version() reads v6.1.0, matching the verified source, and the pool name matches the source's construction.
- Ruled out: a proxy or an unused copy: the address is not a proxy, and it is the one address on this code, in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
