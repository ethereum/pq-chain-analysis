---
id: witplans-7fad7e06-rotate-signer-before-migrating
format: 2
title: "WITPlans discount vouchers stop if the discount signer's account takes code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if a discount signer the owner sets takes real code; none is set now, and the owner can replace it."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x7fad7e0623528a8ef5be6b21b53fc61239bcae19"
  name: "WITPlans"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7fad7e0623528a8ef5be6b21b53fc61239bcae19#code
  proxy_of:
  copies: 1
  family: "0x20ee4acb0414c894d86901db94d47e3839d18854a56ee26fa0634de28dbb6f05"
  upgradeable: "no"
  admin: "0x0aabd8db2015d394e2da7a8aa7f70fdf87fce393"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Schedule setDiscountSigner through the timelock at least a day before the discount signer's account takes real code."
evidence_level: "source"
checks:
- id: voucher-recover
  source: "0x7fad7e0623528a8ef5be6b21b53fc61239bcae19"
  file: src/payments/DiscountVouchers.sol
  lines: [60, 63]
  has: "if (signer == address(0) || signer != discountSigner) revert BadVoucher();"
  says: a redeemed voucher must recover to the stored discountSigner
  for: [what, evidence-1]
- id: signer-set
  source: "0x7fad7e0623528a8ef5be6b21b53fc61239bcae19"
  file: src/payments/WITPlans.sol
  lines: [207, 209]
  has: "function setDiscountSigner(address signer) external onlyOwner {"
  says: the owner can replace the discount signer
  for: [evidence-1, justification, action]
- id: signer-unset
  call: "0x7fad7e0623528a8ef5be6b21b53fc61239bcae19"
  fn: discountSigner()(address)
  is: "0x0000000000000000000000000000000000000000"
  says: no discount signer is set at the block, so every voucher is refused today
  for: [what, evidence-1, justification, notes]
- id: owner-timelock
  call: "0x7fad7e0623528a8ef5be6b21b53fc61239bcae19"
  fn: owner()(address)
  is: "0x0aabd8db2015d394e2da7a8aa7f70fdf87fce393"
  says: the owner is the timelock contract
  for: [evidence-1, action, notes]
- id: timelock-delay
  call: "0x0aabd8db2015d394e2da7a8aa7f70fdf87fce393"
  fn: getMinDelay()(uint256)
  is: 86400
  says: an owner action waits at least 86,400 seconds, one day, in the timelock
  for: [evidence-1, action]
- id: timelock-proposer
  call: "0x0aabd8db2015d394e2da7a8aa7f70fdf87fce393"
  fn: hasRole(bytes32,address)(bool)
  args:
  - "0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1"
  - "0x4973d0e0f75bcfba26bfef5211723c18282b12c8"
  is: true
  says: the multisig holds the timelock's proposer role, so the owner can still act
  for: [action, notes]
- id: multisig-threshold
  call: "0x4973d0e0f75bcfba26bfef5211723c18282b12c8"
  fn: getThreshold()(uint256)
  is: 3
  says: the multisig behind the timelock needs three signatures
  for: [notes]
- id: no-voucher
  source: "0x7fad7e0623528a8ef5be6b21b53fc61239bcae19"
  file: src/payments/DiscountVouchers.sol
  line: 58
  has: "if (v.signature.length == 0) return 0;"
  says: a purchase without a voucher still goes through at full price
  for: [what, justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _redeem requires ECDSA.recover to the stored discountSigner (src/payments/DiscountVouchers.sol:61-62); signer unset, owner timelock (1-day delay) with Safe proposer can set it"
  claims: "6a236e2940f6014db9da0aec982692354966078f9bf4604120fff7119bc8e746"
related: []
---

## What happens

This contract gives a plan referral discount only against a voucher its stored discount signer signs with ECDSA. No signer is set today, so vouchers are refused; full-price buying goes on. A signer whose account takes real code would be refused the same way until the owner, a timelock, sets another.

## Evidence

- [_redeem](https://etherscan.io/address/0x7fad7e0623528a8ef5be6b21b53fc61239bcae19#code) requires the discount signer's signature, and none is set today; [setDiscountSigner](https://etherscan.io/address/0x7fad7e0623528a8ef5be6b21b53fc61239bcae19#code) lets the owner, a timelock with a one-day delay, set one.

## Reviewer notes

### Mechanism

WITPlans inherits DiscountVouchers. A purchase carries an optional voucher; _redeem recovers the EIP-712 digest over buyer, discount, expiry and nonce with ECDSA.recover and requires the recovered address to equal the stored discountSigner, marking one-time vouchers used. An empty signature returns a zero discount, so only the discounted path depends on the key. setDiscountSigner, restricted to the owner, rotates the key. At the block discountSigner is zero, so ECDSA.recover's address can never match and every voucher reverts; the voucher path is dormant until the owner sets a signer. The owner is a TimelockController (getMinDelay one day) whose proposer and executor is a 3-of-4 Safe, so a rotation must be scheduled at least a day before the signer migrates. Under EIP-8151 a discount signer whose account has real code is not recovered, and every voucher fails until rotation; an EIP-7702 delegation still recovers.

### Checks

- Header facts at block 26,590,000; row 307 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x20ee4acb`, 1 address of the sweep runs this code.
- Confirmer, at the block: discountSigner() is zero; paused() is false; owner() is the timelock 0x0aabd8db…, whose verified source is OpenZeppelin's TimelockController; hasRole(PROPOSER_ROLE) and hasRole(EXECUTOR_ROLE) are true for the Safe 0x4973d0e0…, threshold 3 of 4 owners. The verified source has no ERC-1271 call and writes discountSigner only through setDiscountSigner.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): the card said a discount signer was set, but discountSigner is zero at the block, so vouchers are refused today; What happens, Evidence, title and justification say so; the action names the one-day timelock delay; checks added for the unset signer, the timelock owner, its delay, its proposer and the Safe's threshold.
