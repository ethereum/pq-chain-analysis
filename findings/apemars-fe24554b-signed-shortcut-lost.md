---
id: apemars-fe24554b-signed-shortcut-lost
format: 2
title: ApeMars holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: 'Only a signed shortcut is lost: a holder with real code still approves by calling approve itself.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfe24554bdbbb567f0cf565ef9f099123b3c24c37'
  name: ApeMars
  code: verified
  code_url: https://etherscan.io/address/0xfe24554bdbbb567f0cf565ef9f099123b3c24c37#code
  copies: 57
  family: 2d304e2d1f6f53643d290b8093cbadfc
  upgradeable: 'no'
  admin: '0x7c73100301b2a14a279e7cb7c4413c953693b148'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve directly instead of signing permits once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xfe24554bdbbb567f0cf565ef9f099123b3c24c37'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 59
  - 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xfe24554bdbbb567f0cf565ef9f099123b3c24c37'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 64
  has: _approve(owner, spender, value);
  says: a valid permit approves a spender over the signing holder's own tokens
  for:
  - what
  - whose
- id: approve
  source: '0xfe24554bdbbb567f0cf565ef9f099123b3c24c37'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 120
  - 122
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xfe24554bdbbb567f0cf565ef9f099123b3c24c37'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens exist at the block
  for:
  - what
- id: mint
  source: '0xfe24554bdbbb567f0cf565ef9f099123b3c24c37'
  file: ape.sol
  lines:
  - 17
  - 18
  has: function mint(address to, uint256 amount) public onlyOwner {
  says: the owner can mint new tokens
  for:
  - what
- id: owner
  call: '0xfe24554bdbbb567f0cf565ef9f099123b3c24c37'
  fn: owner()(address)
  is: '0x7c73100301b2a14a279e7cb7c4413c953693b148'
  says: the owner is set at the block
  for:
  - what
- id: owner-live
  nonce: '0x7c73100301b2a14a279e7cb7c4413c953693b148'
  min: 3834
  says: the owner account has sent thousands of transactions, so it is live
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fe24554b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ApeMars: standard OpenZeppelin permit, ECDSA from the holder only, no ERC-1271; approve works by
    direct call. PQ-19, INFORMATIONAL. Supply is 0 at the block; the live owner (an EIP-7702-delegated account)
    can mint. Kept as the author wrote it; the refuter agreed on every part.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol:59-64) accepts only the owner's ECDSA signature; approve (ERC20.sol:120-122) does the same act directly; no ERC-1271 anywhere in source"
  claims: "196a18e55ae7733caab1c275673d1ad0f656c22af94f16609a6604bc9f7f9ea9"
related: []
---

## What happens

ApeMars lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working. No tokens exist yet; the owner can mint.

## Evidence

- [permit](https://etherscan.io/address/0xfe24554bdbbb567f0cf565ef9f099123b3c24c37#code) recovers the signer with ECDSA and reverts unless it is the token owner.
- [approve](https://etherscan.io/address/0xfe24554bdbbb567f0cf565ef9f099123b3c24c37#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) checks the deadline, builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSA.recover and reverts with ERC2612InvalidSigner unless it equals owner, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (ERC20.sol, lines 120-122) sets the caller's allowance directly, so the holder keeps the right. The token is not a proxy and not upgradeable. totalSupply is 0 at the block; mint is onlyOwner and the owner is an account with an EIP-7702 delegation and nonce 3,834.

### Checks

- Header facts: this address alone, at block 26,438,999; 57 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 59-61), but approve by direct call covers the same act.
- Ruled out: a rated issue: no gas amount is fixed for the recovery (OpenZeppelin ECDSA.recover uses the ecrecover builtin with all gas), and nobody else holds a permit the contract checks later; a spender acts on a permit only by submitting it.
- Ruled out: a proxy or unused implementation: the address is a standalone token with its own owner and state; 56 other addresses run the same code and are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
