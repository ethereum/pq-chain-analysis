---
id: pendlehgethsy-378fa6c0-signed-shortcut-lost
format: 2
title: SY-hgETH holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder with real code still approves by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x378fa6c08c86d76f0c2511a8addd9464d3dfc723'
  name: PendleHgETHSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x378fa6c08c86d76f0c2511a8addd9464d3dfc723#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 48
impact: liveness
action: Switch from permit to a direct approve call from the account before moving it to real code.
evidence_level: source
checks:
- id: name
  source: '0x378fa6c08c86d76f0c2511a8addd9464d3dfc723'
  file: contracts/sy/contracts/core/StandardizedYield/implementations/KelpDAO/PendleHgETHSY.sol
  line: 10
  has: contract PendleHgETHSY is SYBase {
  says: the verified contract is PendleHgETHSY
  for:
  - name
  - project
  - what
- id: pendle
  source: '0x378fa6c08c86d76f0c2511a8addd9464d3dfc723'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  line: 16
  has: contract PendleERC20Permit is PendleERC20, IERC20Permit, EIP712 {
  says: the token is built on Pendle's own ERC20 permit base
  for:
  - project
- id: permit
  source: '0x378fa6c08c86d76f0c2511a8addd9464d3dfc723'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA, requires it to be the owner and sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x378fa6c08c86d76f0c2511a8addd9464d3dfc723'
  file: contracts/sy/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 42
  - 45
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit has no modifier and checks only the deadline before consuming a nonce
  for:
  - what
- id: approve
  source: '0x378fa6c08c86d76f0c2511a8addd9464d3dfc723'
  file: contracts/sy/contracts/core/erc20/PendleERC20.sol
  lines:
  - 130
  - 134
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: paused
  call: '0x378fa6c08c86d76f0c2511a8addd9464d3dfc723'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - what
- id: redeem
  source: '0x378fa6c08c86d76f0c2511a8addd9464d3dfc723'
  file: contracts/sy/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 72
  - 76
  has: _burn(msg.sender, amountSharesToRedeem);
  says: redeem burns the caller's own shares and pays out the underlying
  for:
  - whose
- id: held
  call: '0xc824a08db624942c5e5f330d56530cd1598859fd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x378fa6c08c86d76f0c2511a8addd9464d3dfc723'
  is: 15251971378790981579
  says: the SY holds about 15.25 hgETH
  for:
  - whose
- id: supply
  call: '0x378fa6c08c86d76f0c2511a8addd9464d3dfc723'
  fn: totalSupply()(uint256)
  args: []
  is: 15251971378790981579
  says: the SY shares outstanding equal the hgETH it holds
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-378fa6c0, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-71, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-hgETH: permit ECDSA-only and live (pause gates transfers only); approve works; project
    from PendleERC20 lines. PQ-19 INFORMATIONAL. Refuter agreed.'
- who: "reader-71"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pendle SY-hgETH: permit ECDSA-only, live, not paused; approve works; project from verified Pendle lines; whose users. Checks back each part. PQ-19 INFORMATIONAL."
  claims: "6c561187f04b9a24d6d16a39575af10a2a1d8cbf3cf9a08a1ea8d75ddac7e9e4"
- who: "skylenet:T-01a26367-058b-7167-81c3-51dffd5c23e5, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA only to the owner (permit) beside a direct approve (approve), unpaused and live (paused, supply); no ERC-1271 selector in the deployed code in any form"
  claims: "6c561187f04b9a24d6d16a39575af10a2a1d8cbf3cf9a08a1ea8d75ddac7e9e4"
related: []
---

## What happens

SY-hgETH lets a holder approve a spender by ECDSA permit or by a direct approve call. Permit is live: it checks only a deadline and a nonce, and the token is not paused. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x378fa6c08c86d76f0c2511a8addd9464d3dfc723#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-53) requires block.timestamp <= deadline, consumes the owner's nonce, recovers the EIP-712 digest with OpenZeppelin ECDSA.recover and requires the result to equal owner, then sets the allowance. approve (PendleERC20.sol, lines 130-134) sets the same allowance for msg.sender with no signature. The pause guard (_beforeTokenTransfer, SYBase.sol line 170) covers transfers, mints and burns, not permit or approve; paused() is false at the block. The address is not a proxy (EIP-1967 slot empty). The SY holds 15.25 hgETH, equal to its total supply of SY; redeem burns the caller's own shares and pays hgETH to the receiver, so the holdings belong to the SY holders. The owner (a contract) can pause transfers but cannot change permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 49-50 compare the ECDSA result with owner).
- Ruled out: a rated issue: permit forwards all gas to the recovery through ECDSA.recover (no fixed gas), and nobody else holds a signature that the contract checks later; a permit only sets an allowance the holder can set directly.
- Ruled out: dormancy: paused() is false and permit ignores the pause; 48 transactions called the token in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
