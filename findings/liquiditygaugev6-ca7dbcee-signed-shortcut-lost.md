---
id: liquiditygaugev6-ca7dbcee-signed-shortcut-lost
format: 2
title: Curve gauge permit stops working for depositors whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A depositor whose account takes real code loses the gasless permit; approve still works, so nothing
  locks.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xca7dbcee5ec558289b3a42493688a784bb695811'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xca7dbcee5ec558289b3a42493688a784bb695811#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call approve from the signing account instead of a permit before moving it to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: permit-ecrecover
  source: '0xca7dbcee5ec558289b3a42493688a784bb695811'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signature with ecrecover and requires the recovered address to equal the owner named
    in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0xca7dbcee5ec558289b3a42493688a784bb695811'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve writes the caller's allowance from the message sender with no signature check
  for:
  - action
  - evidence-2
  - justification
- id: no-erc1271
  bytecode: '0xca7dbcee5ec558289b3a42493688a784bb695811'
  has: '0x1626ba7e'
  absent: true
  says: 'no ERC-1271 selector in the runtime code: a signer whose account has code is never asked its contract'
  for:
  - notes
- id: gas-forwarded
  bytecode: '0xca7dbcee5ec558289b3a42493688a784bb695811'
  has: '0x60015afa'
  says: the single ecrecover call pushes the precompile address and the GAS opcode before its staticcall, so recovery
    forwards all gas
  for:
  - notes
- id: killed
  call: '0xca7dbcee5ec558289b3a42493688a784bb695811'
  fn: is_killed()(bool)
  is: true
  says: the gauge's kill flag is set at the block, so it pays no rewards
  for:
  - what
- id: empty
  call: '0xca7dbcee5ec558289b3a42493688a784bb695811'
  fn: totalSupply()(uint256)
  is: 0
  says: the gauge's total supply is zero at the block, so nobody holds its token
  for:
  - what
- id: project-curve
  source: '0xca7dbcee5ec558289b3a42493688a784bb695811'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the contract's own header names Curve.Fi as its author
  for:
  - project
  - what
- id: erc20
  source: '0xca7dbcee5ec558289b3a42493688a784bb695811'
  file: LiquidityGaugeV6.vy
  line: 13
  has: 'implements: ERC20'
  says: the gauge is an ERC-20 token itself
  for:
  - what
- id: eip8151
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change returns a recovered address only when its code is empty or exactly an EIP-7702 delegation indicator
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ca7dbcee, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — Curve gauge killed and empty at the block, kill flag gates only
    the reward rate so the signed path stays open; no ERC-1271 branch despite the interface being declared; approve
    direct; project curve from the verified source author line.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 checks re-ran clean at the block: the source-level recovery-equals-owner check with the declared-but-unused ERC-1271 interface, the gas-forwarded staticcall that rules out a fixed-gas finding, approve writing the caller's allowance, and the killed-and-empty state whose kill flag the card correctly says gates only the reward rate."
  claims: "3727480f4e43aaac17ca075fb47eac0f24ab113a1396a95e9c121c2bce4f4693"
related: []
---

## What happens

This Curve gauge is an ERC-20 LP token that pays no rewards and holds no deposits at the block; a depositor approves a spender by a direct call or a signed permit. permit checks ecrecover against the named owner, so a depositor whose account takes real code loses that path; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xca7dbcee5ec558289b3a42493688a784bb695811#code) recovers the signature with ecrecover and requires the result to equal the owner named in the call.
- [approve](https://etherscan.io/address/0xca7dbcee5ec558289b3a42493688a784bb695811#code) writes the caller's allowance from the message sender and takes no signature, so a migrated depositor keeps the direct path.

## Reviewer notes

### Mechanism

permit (lines 534-578) builds the EIP-712 digest, recovers the signature with ecrecover and requires the result to equal the owner named in the call (line 573), then writes the allowance and bumps the nonce. The compiled recovery forwards all gas (PUSH1 0x01, GAS, STATICCALL in the runtime code), so under the change a recovery of an account holding real code returns nothing and the assert fails; an account whose code is exactly an EIP-7702 delegation indicator still recovers. approve (lines 514-530) writes the allowance from the caller with no signature, so a migrated depositor can still approve by sending the transaction itself. The gauge's kill flag is set and its supply is zero at block 26,438,999; the kill only zeroes the reward rate (lines 237-247), and deposit (line 407) does not read it, so deposits, the token and permit stay open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the interface is declared and permit's comment claims smart-wallet support, but no function calls isValidSignature; the final and legacy selectors are absent from the runtime code (no-erc1271).
- Ruled out: a fixed gas amount that would fail for everyone: the single ecrecover call forwards all gas (gas-forwarded), so only a recovery of an account with real code fails.
- Ruled out: the kill flag closing the signed path: is_killed only zeroes the reward rate (lines 237-247); deposit (line 407) and permit do not read it, and set_killed (line 752) can lift the flag, so the path stays open.
- Ruled out: other signed paths: the code holds one ecrecover; transfer, transferFrom, deposit, withdraw and the reward functions compare msg.sender or the caller only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
