---
id: liquiditygaugev6-2a9d1b9b-signed-shortcut-lost
format: 2
title: BTC.b/LBTC-gauge holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed approval, and only by moving its account to real code; approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a9d1b9b123bb92428594661d8bdb201ffc79cc3'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x2a9d1b9b123bb92428594661d8bdb201ffc79cc3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x2a9d1b9b123bb92428594661d8bdb201ffc79cc3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x2a9d1b9b123bb92428594661d8bdb201ffc79cc3'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: recover
  source: '0x2a9d1b9b123bb92428594661d8bdb201ffc79cc3'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit requires the ECDSA-recovered signer to equal the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x2a9d1b9b123bb92428594661d8bdb201ffc79cc3'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x2a9d1b9b123bb92428594661d8bdb201ffc79cc3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x2a9d1b9b123bb92428594661d8bdb201ffc79cc3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x2a9d1b9b123bb92428594661d8bdb201ffc79cc3'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge token's supply is 0
  for:
  - what
- id: lp-balance
  call: '0x3124a8526ed3e0513158ac6182725bab1f766033'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2a9d1b9b123bb92428594661d8bdb201ffc79cc3'
  is: '0'
  says: the gauge holds 0 of its LP token
  for:
  - what
- id: lp-token
  call: '0x2a9d1b9b123bb92428594661d8bdb201ffc79cc3'
  fn: lp_token()(address)
  is: '0x3124A8526Ed3E0513158ac6182725bab1f766033'
  says: the gauge's LP token is this address
  for:
  - notes
- id: not-killed
  call: '0x2a9d1b9b123bb92428594661d8bdb201ffc79cc3'
  fn: is_killed()(bool)
  is: 'false'
  says: the gauge is not killed
  for:
  - what
- id: deposit-credit
  source: '0x2a9d1b9b123bb92428594661d8bdb201ffc79cc3'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: a deposit is credited to the depositor's balance
  for:
  - whose
- id: withdraw-pay
  source: '0x2a9d1b9b123bb92428594661d8bdb201ffc79cc3'
  file: LiquidityGaugeV6.vy
  line: 459
  has: ERC20(self.lp_token).transfer(msg.sender, _value)
  says: withdraw pays the LP token back to the depositor
  for:
  - whose
- id: manager-tx
  tx: '0xf881992c9c0779138b24164a162616b388be6df82131df6f3e24d70bf564ec11'
  to: '0x467947ee34af926cf1dcac093870f613c96b1e0c'
  ok: true
  says: a batch transaction that set this gauge's manager succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a9d1b9b, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit or delegateBySig with no ERC-1271 path, direct
    approve or delegate open; the refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "baa5e2b78bbc8e148969c6c2c046052a22f394ce52ac7729318f6091dbf990fa"
related: []
---

## What happens

This Curve gauge token lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. Permit is open, but the gauge is dormant: it has no deposits.

## Evidence

- [permit](https://etherscan.io/address/0x2a9d1b9b123bb92428594661d8bdb201ffc79cc3#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x2a9d1b9b123bb92428594661d8bdb201ffc79cc3#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, lines 534-579) builds the EIP-2612 digest and requires ecrecover(digest, v, r, s) to equal the holder (line 573) before it sets the allowance. approve (line 514) sets the caller's own allowance at line 527 without a signature. The docstring of permit says it supports ERC-1271, but the body never calls the holder: the ERC1271 interface (line 27) is declared and unused, and neither isValidSignature selector is in the runtime code. The recovery is a staticcall to the precompile that forwards all remaining gas (bytes 60015afa), so no fixed gas amount breaks under EIP-8151. Under EIP-8151 an account with real code recovers to nothing, so its permits are refused; a delegated account still recovers. At the block the gauge's totalSupply is 0 and it holds no LP tokens; is_killed is false and deposits stay open. Deposits credit the depositor's balance (line 425) and withdraw pays the LP token back to the caller (line 459): what the gauge holds belongs to its depositors.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither selector 0x1626ba7e nor 0x20c13b0b is in the runtime code, and permit has no such branch (lines 534-579), despite its docstring.
- Ruled out: a fixed gas amount on the recovery: the staticcall to the precompile forwards all gas (60015afa in the runtime code), and no 3,000 constant (610bb8) appears.
- Ruled out: wrong code: the runtime code read at the block hashes to 0x995abc67604f480d7fc0ec6522c9cffbba0f5f03c0d178da6a603ee9a90b599e, the dossier's code hash.
- Ruled out: an unused implementation: the address is a deployed gauge with its own state (symbol BTC.b/LBTC-gauge, LP token set, manager set by a transaction on 2026-10-30), not a proxy target.
- Ruled out: another signed function: permit is the only function in the source that recovers a signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
