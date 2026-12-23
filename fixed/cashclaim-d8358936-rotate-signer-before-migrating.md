---
id: cashclaim-d8358936-rotate-signer-before-migrating
format: 2
title: CashClaim's signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Claims pay until the signer's account takes real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd83589364b7a3d4d40680fc1c623524c9dbf645c'
  name: CashClaim
  code: bytecode
  code_url: https://etherscan.io/address/0xd83589364b7a3d4d40680fc1c623524c9dbf645c#code
  proxy_of: '0x4d8143db00b8ac4ca2f6febe80b27137507efc57'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 1
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSigner before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x4d8143db00b8ac4ca2f6febe80b27137507efc57'
  has: 5afa158015611084573d6000803e3d6000fd5b5050604051601f1901516001549092506001600160a01b0380841691161490
  says: the recovery call to the precompile gets all remaining gas and its result is compared with the signer stored
    in slot 1
  for:
  - evidence-1
  - justification
  - what
- id: claim
  bytecode: '0x4d8143db00b8ac4ca2f6febe80b27137507efc57'
  has: 3385858585610fc556
  says: claim passes the caller, the amount, the order id and the signature to the signature check
  for:
  - what
- id: setsigner
  bytecode: '0x4d8143db00b8ac4ca2f6febe80b27137507efc57'
  has: 600061089481610c72565b6001600160a01b0382166108e3
  says: setSigner checks the caller holds role 0x00 (DEFAULT_ADMIN_ROLE), rejects the zero address and then writes
    slot 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setsigner-sel
  selector: '0x4d8143db00b8ac4ca2f6febe80b27137507efc57'
  fn: setSigner(address)
  says: the code has a setSigner function
  for:
  - notes
- id: role
  bytecode: '0x4d8143db00b8ac4ca2f6febe80b27137507efc57'
  has: 5b610c7c813361117556
  says: the role check tests the role against the caller
  for:
  - action
  - evidence-1
- id: withdraw
  bytecode: '0x4d8143db00b8ac4ca2f6febe80b27137507efc57'
  has: 600061094181610c7256
  says: emergencyWithdraw is gated by role 0x00 (DEFAULT_ADMIN_ROLE)
  for:
  - notes
- id: admin
  call: '0xd83589364b7a3d4d40680fc1c623524c9dbf645c'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc32fe7f2fd4b41da3e7764caac9d8adc37ebafa1'
  is: true
  says: the deployer 0xc32fe7f2 holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - justification
  - what
- id: admin-eoa
  code: '0xc32fe7f2fd4b41da3e7764caac9d8adc37ebafa1'
  is: empty
  says: the admin is an ordinary account that can send transactions
  for:
  - notes
- id: signer
  call: '0xd83589364b7a3d4d40680fc1c623524c9dbf645c'
  fn: signer()(address)
  is: '0x07b1dc60139bf9eeeb7c483a4b062a3d6fc7b410'
  says: the stored signer at the block
  for:
  - what
- id: signer-eoa
  code: '0x07b1dc60139bf9eeeb7c483a4b062a3d6fc7b410'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: paused
  call: '0xd83589364b7a3d4d40680fc1c623524c9dbf645c'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - notes
- id: token
  call: '0xd83589364b7a3d4d40680fc1c623524c9dbf645c'
  fn: token()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the token paid out is USDT
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd83589364b7a3d4d40680fc1c623524c9dbf645c'
  is: 1350000
  says: the contract holds 1.35 USDT at the block
  for:
  - notes
- id: claim-tx
  tx: '0x673fb34d0eb11f0e39df7bee1fb22e7fbabccb73be752ec9a1e346434fd905a5'
  to: '0xd83589364b7a3d4d40680fc1c623524c9dbf645c'
  ok: true
  says: a claim to this address succeeded
  for:
  - evidence-2
- id: signer-then
  storage: '0xd83589364b7a3d4d40680fc1c623524c9dbf645c'
  slot: '0x1'
  is: '0x07b1dc60139bf9eeeb7c483a4b062a3d6fc7b410'
  at: 25837782
  says: the same signer was stored in the claim's block
  for:
  - evidence-2
- id: name
  call: '0xd83589364b7a3d4d40680fc1c623524c9dbf645c'
  fn: NAME()(string)
  is: CashClaim
  says: the contract names itself CashClaim
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d8358936, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17), candidate (bytecode only): the CashClaim proxy (added in review) pays
    USDT only for a claim whose ecrecover result equals the signer in slot 1 (no code, no ERC-1271 path); an admin-role
    holder (0xc32fe7f2, live) replaces it with setSigner and can withdraw, so unpaid claims are not vouchers anyone
    relies on beyond the admin''s control. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: claims pay only when ecrecover returns the signer in slot 1 with no ERC-1271 path, and a live admin-role holder can call setSigner. A PQ-17 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "c83d8bdd003e0c0064284a52dd1fa551c2abbfdf625e7997317b164dbf4c58bb"
related: []
---

## What happens

This contract pays USDT to a caller who presents a claim signed by one stored signer key, an ordinary account today. If that account moves to real code, claims stop paying until the admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [unverified code](https://etherscan.io/address/0x4d8143db00b8ac4ca2f6febe80b27137507efc57#code) recovers the claim's signer and compares it with the stored signer; setSigner, for the admin, replaces it.
- A user's [claim](https://etherscan.io/tx/0x673fb34d0eb11f0e39df7bee1fb22e7fbabccb73be752ec9a1e346434fd905a5) paid out while the same signer was stored.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x4d8143db (unverified; judged from bytecode). claim(uint256 amount, bytes32 orderId, bytes sig), selector 0x8127bcf2, requires not paused, amount > 0, order not yet claimed, then calls the check at 0x0fc5 with CALLER, amount, orderId and the signature (bytes 0x0b56). The check requires a 65-byte signature, builds an EIP-712 digest from the domain separator in slot 3 and a struct of (caller, amount, orderId), calls precompile 0x01 with all remaining gas (GAS STATICCALL at 0x1072), and requires the result to equal slot 1 (signer) and be nonzero. It then marks the order claimed and transfers USDT (slot 0) to the caller. setSigner(address), 0x6c19e783, checks role 0x00 (DEFAULT_ADMIN_ROLE) against CALLER via 0x0c72/0x1175, rejects zero, and writes slot 1. The same role gates emergencyWithdraw (sends the whole token balance to any address), pause and upgrades (_authorizeUpgrade at 0x0e7f). At the block: not paused, signer 0x07b1dc60 (no code, 102 transactions), DEFAULT_ADMIN_ROLE held by the deployer 0xc32fe7f2 (no code).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery gets all remaining gas (GAS before STATICCALL at 0x1072).
- Ruled out: an ERC-1271 path for a signer with code: the check compares the recovered address with slot 1 only, and no isValidSignature call exists in the code.
- Ruled out: a voucher checked again after its holder relied on it: no check shows what a claimant gave for a claim, and the admin can already void every unpaid claim without the signer migrating (setSigner, or emergencyWithdraw of the whole balance), so this stays a notice.
- Ruled out: a lock: emergencyWithdraw lets the admin move the whole token balance out without any signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
