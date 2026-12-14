---
id: liquiditygaugev6-c68d8c4a-signed-shortcut-lost
format: 2
title: Curve OETH/primeETH gauge permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only after a holder moves to real code; the direct approve call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344'
  name: LiquidityGaugeV6
  project: curve
  code: verified
  code_url: https://etherscan.io/address/0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344#code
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
  source: '0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts only an ECDSA signature whose recovered signer equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344'
  file: LiquidityGaugeV6.vy
  line: 425
  has: self.balanceOf[_addr] = new_balance
  says: gauge tokens are credited to the depositing users
  for:
  - whose
- id: team
  source: '0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344'
  file: LiquidityGaugeV6.vy
  line: 6
  has: '@author Curve.Fi'
  says: the verified source names Curve as its author
  for:
  - project
- id: permit-fn
  selector: '0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code dispatches permit
  for:
  - notes
- id: approve-fn
  selector: '0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344'
  fn: approve(address,uint256)
  says: the deployed code dispatches approve
  for:
  - notes
- id: lp
  call: '0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344'
  fn: symbol()(string)
  is: OETHprimeE-gauge
  says: the gauge's token is the OETH/primeETH gauge deposit
  for:
  - what
- id: pool
  call: '0xb66d28a1683ba02d63282beecc35dc54b65fb1b0'
  fn: name()(string)
  is: OETH/primeETH
  says: the gauge's LP token is the Curve OETH/primeETH pool token
  for:
  - what
- id: supply
  call: '0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344'
  fn: totalSupply()(uint256)
  is: 0
  says: no gauge tokens exist at the block
  for:
  - what
- id: lpheld
  call: '0xb66d28a1683ba02d63282beecc35dc54b65fb1b0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344'
  is: 0
  says: the gauge holds none of its LP token
  for:
  - notes
- id: killed
  call: '0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344'
  fn: is_killed()(bool)
  is: false
  says: the gauge is not killed at the block
  for:
  - what
- id: no-1271
  bytecode: '0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: recovery-gas
  bytecode: '0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344'
  has: 60015afa
  says: the call to the recovery precompile passes the remaining gas (PUSH1 0x01, GAS, STATICCALL), so the code
    fixes no gas amount on it
  for:
  - evidence-3
  - what
- id: no-fixed-gas
  bytecode: '0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344'
  has: 6001610bb85afa
  absent: true
  says: the code holds no fixed 3,000-gas call to the recovery precompile
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c68d8c4a, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Curve OETH/primeETH LiquidityGaugeV6: permit recovers the signer and requires it to equal the owner
    named in the call (line 573), with no ERC-1271 path despite the docstring''s claim, and the code''s single precompile
    call passes all remaining gas (60015afa; the fixed-3000-gas shape is absent), so no fixed-gas failure hides
    beside the notice; approve stays direct. Empty and live at block 26438999 (totalSupply 0, 0 LP, not killed).
    INFORMATIONAL PQ-19 migration notice, correcting the bulk row''s LOW (fix: use approve directly or keep an EIP-7702
    delegation). The author also noted this strengthens the settled sibling card 0x19d5491d, which had the fixed-gas
    point only as a ruled-out note. No corrections: the refuter re-ran 15 checks and agreed.'
- who: "reader-102"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim re-ran ok at the block: permit recovers and requires the signer to equal the owner named in the call (line 573) with no ERC-1271 path despite the docstring's claim, the single precompile call passes all remaining gas (60015afa; the fixed-3000-gas shape is absent), approve stays direct, and the gauge is empty and live (totalSupply 0, 0 LP, not killed). INFORMATIONAL correctly corrects the bulk row's LOW."
  claims: "78cbaaf09f71072c695b3d8c3d9c77012a29f050f415ac2cf0456c72998f3ae2"
related: []
---

## What happens

This Curve gauge for the OETH/primeETH pool lets a holder approve a spender by an ECDSA permit or a direct approve call. A holder whose account takes real code loses permit; approve still works, and so does an EIP-7702 delegation. Nobody holds its tokens at the block, and the gauge is not killed.

## Evidence

- [permit](https://etherscan.io/address/0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344#code) requires the ECDSA signer to equal the owner and has no ERC-1271 path, though its notes claim wallet support.
- [approve](https://etherscan.io/address/0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344#code) sets the caller's allowance with no signature, so the same act stays open by a direct call.
- The recovery precompile is called with the remaining gas, so no fixed gas amount fails it: see the [deployed code](https://etherscan.io/address/0xc68d8c4af88e2ee2f4b8bc5ec3fedd061afc2344#code).

## Reviewer notes

### Mechanism

permit (lines 534-580) builds the EIP-2612 digest with this contract's domain separator and asserts ecrecover(digest, v, r, s) == _owner (line 573), the owner named in the call, then sets allowance[_owner][_spender] (line 575) and bumps the owner's nonce. The compiler emits the recovery as a staticcall to the precompile with the remaining gas as its gas argument (runtime bytes 60015afa, once). Under EIP-8151 that call returns nothing when the recovered account holds real code, so the assert fails for an owner whose account takes real code; an EIP-7702 delegation still recovers. approve (lines 514-531) sets allowance[msg.sender][_spender] with no signature (line 527). The docstring (line 547) claims ERC-1271 wallet support, but the ERC1271 interface (lines 26-28) is never called and the isValidSignature selector is absent from the code, so a contract wallet never matched either: the signing key's address is not the wallet's. At block 26,438,999 totalSupply is 0, the gauge holds 0 of its LP token, is_killed is false, and one transaction called it in the 90 days before the block (last at block 26,302,230).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the docstring (line 547) claims wallet support, but the code only compares ecrecover with _owner (line 573); the ERC1271 interface (lines 26-28) is never called and the ERC-1271 selector is absent from the code.
- Ruled out: a fixed gas amount: the runtime code holds exactly one call to the recovery precompile, PUSH1 0x01 GAS STATICCALL (bytes 60015afa present once, the fixed 3,000-gas shape absent); every other call carries a contract address; the dossier lists no replay for this code family.
- Ruled out: another signed function: the verified source holds one ecrecover (line 573) and the scan counts one ECDSA site for this code.
- Ruled out: an uninitialized or unused address: the factory built it through its constructor (name, symbol and lp_token are set at the block), it is not a proxy, and one transaction called it in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
