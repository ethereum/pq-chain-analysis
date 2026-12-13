---
id: syruprouter-134ccaaa-signed-shortcut-lost
format: 2
title: Signed deposit approvals stop for permission admins with real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a permission admin moves to real code; it can still set lender bitmaps by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x134ccaaa4f1e4552ec8aecb9e4a2360ddcf8df76'
  name: SyrupRouter
  label: 'Maple: USDC Router'
  code: verified
  code_url: https://etherscan.io/address/0x134ccaaa4f1e4552ec8aecb9e4a2360ddcf8df76#code
  copies: 3
  family: 2f946ab3ce3dfed24c45fc5379ec2285
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1766
impact: liveness
action: Keep an ECDSA permission admin for signed deposits, or set lender bitmaps directly, before an admin's account
  moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x134ccaaa4f1e4552ec8aecb9e4a2360ddcf8df76'
  file: modules/syrup-router/contracts/SyrupRouter.sol
  line: 133
  has: address recoveredAddress_ = ecrecover(digest_, v_, r_, s_);
  says: the approving signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: admincheck
  source: '0x134ccaaa4f1e4552ec8aecb9e4a2360ddcf8df76'
  file: modules/syrup-router/contracts/SyrupRouter.sol
  line: 138
  has: ppm_.permissionAdmins(recoveredAddress_)
  says: the recovered signer must be a permission admin of the permission manager
  for:
  - evidence-1
  - justification
  - what
- id: ppm
  call: '0x134ccaaa4f1e4552ec8aecb9e4a2360ddcf8df76'
  fn: poolPermissionManager()(address)
  args: []
  is: '0xBe10aDcE8B6E3E02Db384E7FaDA5395DD113D8b3'
  says: the router trusts this permission manager
  for:
  - what
- id: asset
  call: '0x134ccaaa4f1e4552ec8aecb9e4a2360ddcf8df76'
  fn: asset()(address)
  args: []
  is: '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  says: the router deposits USDC
  for:
  - what
- id: signeradmin
  call: '0xbe10adce8b6e3e02db384e7fada5395dd113d8b3'
  fn: permissionAdmins(address)(bool)
  args:
  - '0x4f6f1d5efd38130120dd6e7f820e8f8048ccaa1b'
  is: 'true'
  says: the signer recovered in recent deposits is a permission admin
  for:
  - what
- id: direct
  call: '0xbe10adce8b6e3e02db384e7fada5395dd113d8b3'
  from: '0x4f6f1d5efd38130120dd6e7f820e8f8048ccaa1b'
  data: '0x85513663000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the permission admin can set a lender bitmap on the manager by a direct call
  for:
  - action
  - justification
  - what
- id: directstranger
  call: '0xbe10adce8b6e3e02db384e7fada5395dd113d8b3'
  from: '0x0000000000000000000000000000000000009999'
  data: '0x85513663000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: PPM:NOT_PPM_ADMIN_GOV_OR_OA
  says: an account that is not an admin cannot set lender bitmaps
  for:
  - action
- id: addadmin
  call: '0xbe10adce8b6e3e02db384e7fada5395dd113d8b3'
  from: '0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8'
  data: '0xf713318100000000000000000000000000000000000000000000000000000000000012340000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the protocol's operational admin can add a permission admin
  for:
  - action
- id: pull
  source: '0x134ccaaa4f1e4552ec8aecb9e4a2360ddcf8df76'
  file: modules/syrup-router/contracts/SyrupRouter.sol
  line: 157
  has: ERC20Helper.transferFrom(asset, owner_, address(this), amount_)
  says: the deposited USDC comes from the lender
  for:
  - whose
- id: shares
  source: '0x134ccaaa4f1e4552ec8aecb9e4a2360ddcf8df76'
  file: modules/syrup-router/contracts/SyrupRouter.sol
  line: 165
  has: ERC20Helper.transfer(pool_, owner_, shares_)
  says: the pool shares go back to the lender
  for:
  - whose
- id: usetx
  tx: '0x3b049d7840be3c08734a77ac43af837e001156f101e18938dd7b0996aa4823f2'
  to: '0x134ccaaa4f1e4552ec8aecb9e4a2360ddcf8df76'
  ok: true
  says: a real signed deposit through this router succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-134ccaaa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: 0x134ccaaa is a SyrupRouter (verified): authorizeAndDeposit accepts an ecrecover signature from
    a permission admin of the pool''s permission manager, with no ERC-1271 path. An admin whose account takes real
    code can still approve lenders by calling setLenderBitmaps, and the lender then calls deposit, so this is a
    signed shortcut. Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL (from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: signed path needs an admin ECDSA signature (SyrupRouter.sol:133,138) and the same act stays open by direct setLenderBitmaps (direct ok); all checks pass, no duplicate filed"
  claims: "907e0907a2972f23f227bdaff66a27a1055fcb6061272bec9430fa751bdb137f"
related: []
---

## What happens

This router lets a lender deposit USDC in one call, approved by an ECDSA signature from any permission admin of the pool's permission manager. An admin whose account takes real code can no longer sign this; an EIP-7702 delegation keeps working, and the admin can still approve lenders directly.

## Evidence

- [_authorize](https://etherscan.io/address/0x134ccaaa4f1e4552ec8aecb9e4a2360ddcf8df76#code) recovers the signer with ecrecover and requires it to be a permission admin.
- [A signed deposit](https://etherscan.io/tx/0x3b049d7840be3c08734a77ac43af837e001156f101e18938dd7b0996aa4823f2) through this router succeeded at block 26,346,466.

## Reviewer notes

### Mechanism

authorizeAndDeposit and authorizeAndDepositWithPermit call _authorize (lines 112-147): it hashes chain id, this address, the caller, the caller's nonce, the bitmap and the deadline, recovers the signer with ecrecover (line 133) and requires a nonzero signer that the immutable poolPermissionManager reports as a permission admin (line 138), then sets the caller's lender bitmap there. _deposit then checks P:deposit permission, pulls USDC from the lender and sends the pool shares back to the lender (lines 149-168). At the block the manager is 0xbe10adce..., and the signer seen in recent deposits (0x4f6f1d5e..., no code) is a permission admin. The same admin can call setLenderBitmaps on the manager directly (a read-only call from it succeeds; a stranger is refused with PPM:NOT_PPM_ADMIN_GOV_OR_OA), after which the lender uses deposit(). The operational admin can add another permission admin with setPermissionAdmin (a stranger is refused with PPM:NOT_GOV_OR_OA).

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an admin with code: _authorize has none (lines 133-138).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas; the family's replay under EIP-8151 alone succeeds, but it ran on a copy (0xf007476b...), so it is not cited here.
- Ruled out: an unused address: the router is called in real signed deposits up to block 26,346,466 and later.
- Ruled out: a rated issue: the signature is checked in the same call that uses it, so no other party relies on it later.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
