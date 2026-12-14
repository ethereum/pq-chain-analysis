---
id: liquiditygaugev6-2810d885-signed-shortcut-lost
format: 2
title: Curve gauge permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only for a holder that moves to real code; approve() still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2810d88509d625fc0fb838697098529f5cd3a0ae'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x2810d88509d625fc0fb838697098529f5cd3a0ae#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use approve() instead of permit once their accounts take real code; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2810d88509d625fc0fb838697098529f5cd3a0ae'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts the approval only if ecrecover returns the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x2810d88509d625fc0fb838697098529f5cd3a0ae'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: approve
  source: '0x2810d88509d625fc0fb838697098529f5cd3a0ae'
  file: LiquidityGaugeV6.vy
  lines:
  - 514
  - 531
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0x2810d88509d625fc0fb838697098529f5cd3a0ae'
  file: LiquidityGaugeV6.vy
  lines:
  - 407
  - 431
  has: ERC20(self.lp_token).transferFrom(msg.sender, self, _value)
  says: deposit takes the depositor's LP tokens and credits gauge tokens to the user
  for:
  - what
  - whose
- id: supply
  call: '0x2810d88509d625fc0fb838697098529f5cd3a0ae'
  fn: totalSupply()(uint256)
  is: '0'
  says: the gauge token supply is 0
  for:
  - what
- id: lp-held
  call: '0xa3f152837492340daaf201f4dfec6cd73a8a9760'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2810d88509d625fc0fb838697098529f5cd3a0ae'
  is: '0'
  says: the gauge holds 0 of its LP token
  for:
  - notes
- id: manager-log
  logs: '0x2810d88509d625fc0fb838697098529f5cd3a0ae'
  topic: '0xe83c80a0349150991cb09b4c940149ac4c37cb03673b6c0c669b4da27865c28b'
  from: 26302213
  to: 26302213
  count: 1
  says: the gauge logged one SetGaugeManager event in block 26,302,213
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2810d885, the row's refuter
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
  claims: "855575b4d9ab0f941f47e9f2ae6c452a5a3a92ceb3d02a9f620395b578739351"
related: []
---

## What happens

This Curve gauge lets a holder approve a spender by an ECDSA-signed permit or by calling approve() directly. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it. No one holds its tokens at the block, so the signed path is dormant; anyone can deposit.

## Evidence

- [permit](https://etherscan.io/address/0x2810d88509d625fc0fb838697098529f5cd3a0ae#code) requires ecrecover to return the owner and has no ERC-1271 call, despite its comment.
- [approve](https://etherscan.io/address/0x2810d88509d625fc0fb838697098529f5cd3a0ae#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (lines 534-579) builds the EIP-712 digest with the owner's nonce and asserts ecrecover(digest, v, r, s) == _owner (line 573), then sets the allowance and bumps the nonce. The ERC1271 interface is declared (lines 27-28) and the docstring says smart wallets are supported, but permit never calls isValidSignature and its selector 0x1626ba7e is not in the runtime code. approve (lines 514-531) sets allowance[msg.sender][spender] with no signature, so a holder with real code keeps the same act by a direct call. deposit credits balanceOf[_addr] and pulls the LP token from the caller, so gauge tokens are users' staked LP. At the block totalSupply is 0 and the gauge holds none of its LP token (coveYFI/YFI).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for owners with code: the interface is declared but unused; selector 0x1626ba7e is absent from the runtime code.
- Ruled out: A rated issue: no gas amount is passed to the precompile (Vyper ecrecover forwards gas) and no signature is checked later on another party's behalf.
- Ruled out: Unused address: it is a factory-deployed gauge, not killed, and it logged a manager change in block 26,302,213 (tx 0xf881992c…ec11, through a Safe); code hash matches the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
