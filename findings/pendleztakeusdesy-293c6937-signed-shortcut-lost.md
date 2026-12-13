---
id: pendleztakeusdesy-293c6937-signed-shortcut-lost
format: 2
title: SY-zs-USDe holders whose accounts take real code lose permit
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
  address: '0x293c6937d8d82e05b01335f7b33fba0c8e256e30'
  name: PendleZtakeUSDESY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x085ba32515d33b598a3d1d10a11e710e3a7faaec#code
  proxy_of: '0x085ba32515d33b598a3d1d10a11e710e3a7faaec'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0x085ba32515d33b598a3d1d10a11e710e3a7faaec'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 36
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x085ba32515d33b598a3d1d10a11e710e3a7faaec'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 51
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x085ba32515d33b598a3d1d10a11e710e3a7faaec'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-fn
  selector: '0x085ba32515d33b598a3d1d10a11e710e3a7faaec'
  fn: approve(address,uint256)
  says: the running code has a direct approve
  for:
  - evidence-2
  - justification
- id: no-1271
  bytecode: '0x085ba32515d33b598a3d1d10a11e710e3a7faaec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x085ba32515d33b598a3d1d10a11e710e3a7faaec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x293c6937d8d82e05b01335f7b33fba0c8e256e30'
  fn: name()(string)
  is: SY Zircuit Staking USDe
  says: the token at this address is SY Zircuit Staking USDe
  for:
  - what
- id: supply
  call: '0x293c6937d8d82e05b01335f7b33fba0c8e256e30'
  fn: totalSupply()(uint256)
  is: '2772716105944439418396'
  says: holders hold 2,772.7 SY shares at this address
  for:
  - what
  - whose
- id: staked
  call: '0xf047ab4c75cebf0eb9ed34ae2c186f3611aeafa6'
  fn: balance(address,address)(uint256)
  args:
  - '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  - '0x293c6937d8d82e05b01335f7b33fba0c8e256e30'
  is: '2772716105944439418396'
  says: Zircuit staking holds 2,772.7 USDe for this address, equal to the share supply
  for:
  - whose
- id: mint
  source: '0x085ba32515d33b598a3d1d10a11e710e3a7faaec'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol
  lines:
  - 56
  - 61
  has: _mint(receiver, amountSharesOut);
  says: a deposit takes the depositor's tokens and mints shares to its receiver
  for:
  - whose
- id: name-line
  source: '0x085ba32515d33b598a3d1d10a11e710e3a7faaec'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/Zircuit/PendleZtakeUSDESY.sol
  line: 7
  has: contract PendleZtakeUSDESY is SYBaseUpg {
  says: the verified source is Pendle's SY contract
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-293c6937, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY Zircuit-staking USDe proxy: permit accepts only an ECDSA signature of the holder, no
    ERC-1271; approve stays open directly. Migration notice: INFORMATIONAL (PQ-19), from the study''s LOW. Refuter
    agreed; whose (users) backed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "3e079d260dd78e005d69dec1a3811ff648744cb01019b0d72f1e09ee874c3dd8"
related: []
---

## What happens

Pendle's SY Zircuit Staking USDe token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x085ba32515d33b598a3d1d10a11e710e3a7faaec#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x085ba32515d33b598a3d1d10a11e710e3a7faaec#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy runs PendleZtakeUSDESY. permit (PendleERC20PermitUpg.sol, lines 36-55) builds the EIP-712 digest, recovers the signer with ECDSA on line 51 and requires it to equal the owner on line 52 before setting the allowance. approve (PendleERC20Upg.sol, lines 144-147) sets the caller's own allowance. Nothing calls the holder's account: neither ERC-1271 selector is in the implementation's code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The pause gates transfers only (_beforeTokenTransfer), not approvals; paused() is false at the block. Deposits mint shares to the depositor's receiver (SYBaseUpg.sol line 61) and the USDe is staked in Zircuit for this address, 2,772.7 USDe, equal to the share supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and permit has no such branch (lines 36-55).
- Ruled out: another signed function: no other function in the verified source recovers a signature.
- Ruled out: an unused address: totalSupply is 2,772.716 SY at the block, matched by 2,772.716 USDe staked in Zircuit for this address.
- Ruled out: a closed path: paused() is false at the block, and the pause does not gate permit or approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
