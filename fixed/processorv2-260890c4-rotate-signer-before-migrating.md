---
id: processorv2-260890c4-rotate-signer-before-migrating
format: 2
title: Payout admins must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signing admin's account takes real code; the default admin can add another admin key
  by a direct call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  name: ProcessorV2
  code: verified
  code_url: https://etherscan.io/address/0x260890c41818925b0d733cd07df4503f71cdfc25#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an admin key with removeAdmin and addAdmin before moving that admin's account to real code.
evidence_level: source
checks:
- id: gate
  source: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  file: contracts/ProcessorV2.sol
  line: 354
  has: onlyRole(ADMIN_ROLE)
  says: only an account with the admin role can send a payout
  for:
  - what
- id: recover
  source: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  file: contracts/ProcessorV2.sol
  line: 533
  has: address recovered = ECDSA.recover(messageHashToCheck, adminSignature);
  says: the approval is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  file: contracts/ProcessorV2.sol
  line: 535
  has: require(hasRole(ADMIN_ROLE, recovered), "Invalid admin signature");
  says: the recovered address must hold the admin role
  for:
  - evidence-1
  - justification
  - what
- id: notself
  source: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  file: contracts/ProcessorV2.sol
  lines:
  - 537
  - 540
  has: recovered != msg.sender
  says: the signing admin must differ from the sender
  for:
  - evidence-1
  - what
- id: addadmin
  source: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  file: contracts/ProcessorV2.sol
  lines:
  - 507
  - 510
  has: function addAdmin(address admin) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the default admin grants the admin role by a direct call
  for:
  - action
  - justification
- id: removeadmin
  source: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  file: contracts/ProcessorV2.sol
  lines:
  - 516
  - 519
  has: revokeRole(ADMIN_ROLE, admin);
  says: the default admin revokes the admin role by a direct call
  for:
  - action
- id: default-admin
  call: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xb71e61694caa337a5609258e997de218e78529f8'
  is: true
  says: 0xb71e...29f8 holds the default admin role
  for:
  - action
  - justification
- id: default-admin-eoa
  code: '0xb71e61694caa337a5609258e997de218e78529f8'
  is: empty
  says: the default admin is a plain account
  for:
  - justification
- id: admin-a
  call: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xb71e61694caa337a5609258e997de218e78529f8'
  is: true
  says: 0xb71e...29f8 holds the admin role
  for:
  - notes
- id: admin-b
  call: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0x53de909fb3ffeeb90b5ee1880510e496d7f24eda'
  is: true
  says: 0x53de...4eda holds the admin role
  for:
  - notes
- id: nonce-a
  call: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  fn: adminNonces(address)(uint256)
  args:
  - '0xb71e61694caa337a5609258e997de218e78529f8'
  is: '0'
  says: 0xb71e...29f8 has approved no payout
  for:
  - notes
- id: nonce-b
  call: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  fn: adminNonces(address)(uint256)
  args:
  - '0x53de909fb3ffeeb90b5ee1880510e496d7f24eda'
  is: '0'
  says: 0x53de...4eda has approved no payout
  for:
  - notes
- id: paused
  call: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x260890c41818925b0d733cd07df4503f71cdfc25'
  is: '0'
  says: it holds no ETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x260890c41818925b0d733cd07df4503f71cdfc25'
  is: '0'
  says: it holds no USDT
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x260890c41818925b0d733cd07df4503f71cdfc25'
  is: '0'
  says: it holds no USDC
  for:
  - what
- id: total-inv
  call: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  fn: totalInvestments()(uint256)
  is: '0'
  says: no investment is recorded
  for:
  - what
- id: investors
  call: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  fn: getActiveInvestorCount()(uint256)
  is: '0'
  says: it has no investors
  for:
  - what
- id: invest-tx
  tx: '0x8e3231ed8e3d66d9703ccababdfd75978aa3f01db3bf2689c8426f0f63faad2d'
  to: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  ok: false
  says: this call to the contract reverted
  for:
  - evidence-2
- id: invest-input
  selector: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  fn: invest(address,uint256)
  says: 0xb9b8c246, the selector of that call, is invest
  for:
  - evidence-2
- id: withdraw-fn
  source: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  file: contracts/ProcessorV2.sol
  lines:
  - 268
  - 270
  has: function withdrawInvestment(
  says: investors call withdrawInvestment directly; it takes no signature
  for:
  - what
- id: withdraw-pay
  source: '0x260890c41818925b0d733cd07df4503f71cdfc25'
  file: contracts/ProcessorV2.sol
  line: 299
  has: IERC20(currency).transfer(msg.sender, amount);
  says: withdrawInvestment pays the investment back to the caller
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-260890c4, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ProcessorV2: a payout needs one admin to send it and another admin''s ECDSA signature; the default
    admin can swap admin keys directly. PQ-17, INFORMATIONAL. A first refuter disagreed with ''tokens leave only
    through a payout'': the default admin and the investors can also withdraw without a signature. The author corrected
    the sentence, and the refuter agreed with the new card.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: payout needs a second admin's recovered signature; the default admin swaps admins directly; investors withdraw without one, as cited: PQ-17."
  claims: "268ecd300023a61decea1f4223929ee812c8aaca1759c217411a53a62fefef48"
related: []
---

## What happens

A payout needs one admin to send it with another admin's ECDSA signature; investors withdraw without one. If a signing admin's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. Today it holds no ETH, USDT or USDC, and has no investors.

## Evidence

- [payout](https://etherscan.io/address/0x260890c41818925b0d733cd07df4503f71cdfc25#code) recovers the approver with ECDSA and requires another account that holds the admin role.
- [A call](https://etherscan.io/tx/0x8e3231ed8e3d66d9703ccababdfd75978aa3f01db3bf2689c8426f0f63faad2d) to invest reverted.

## Reviewer notes

### Mechanism

payout (lines 345-400) is gated by onlyRole(ADMIN_ROLE). It hashes the payout fields, and validateAdminSignatureAndNonce (lines 527-544) recovers the signer of the eth-signed hash with OpenZeppelin ECDSA.recover, requires that the signer holds ADMIN_ROLE, matches its nonce and differs from the sender. Under EIP-8151 an admin account with real code recovers nothing, so its approval fails. addAdmin and removeAdmin (lines 507-519), callable by DEFAULT_ADMIN_ROLE on a direct call, replace admin keys; the default admin 0xb71e...29f8 is a plain account. Both known admins (0xb71e...29f8 and 0x53de...4eda) have adminNonces 0, so neither has approved a payout. The contract is not paused; minimumInvestmentAmount is 5e18 base units.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for admins with code: validateAdminSignatureAndNonce has none (lines 527-544).
- Ruled out: a payout without a signature: payout always calls validateAdminSignatureAndNonce; emergencyWithdraw (lines 618-629) lets the default admin move tokens out by a direct call, which a migration does not break.
- Ruled out: the latest direct call known from call data to block 26,720,000 (selector 0xb9b8c246) is invest(USDT, 5e18) from 0xab73...d7b5, not a migration or an exit; it reverted, and at block 22404287 that sender held 298.5 USDT with an allowance of 250 USDT.
- Ruled out: a rated issue: no fixed gas amount; ECDSA.recover forwards all gas to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
