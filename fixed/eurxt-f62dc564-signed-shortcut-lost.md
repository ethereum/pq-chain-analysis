---
id: eurxt-f62dc564-signed-shortcut-lost
format: 2
title: EURXT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; approve stays open to that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf62dc56438f13e9cd8076b7d6cf3e616cf756cd0'
  name: EURXT
  code: verified
  code_url: https://etherscan.io/address/0x305bf189d18f53a3970283d863e7509ec661eae0#code
  proxy_of: '0x305bf189d18f53a3970283d863e7509ec661eae0'
  copies: 1
  upgradeable: 'yes'
  admin: '0xad0151f42c84babb6ca153f7627a2f3b730c14f6'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that will move their accounts to real code to set allowances with approve, not permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x305bf189d18f53a3970283d863e7509ec661eae0'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x305bf189d18f53a3970283d863e7509ec661eae0'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x305bf189d18f53a3970283d863e7509ec661eae0'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xf62dc56438f13e9cd8076b7d6cf3e616cf756cd0'
  fn: totalSupply()(uint256)
  is: '4366000000000'
  says: 4,366,000 EURXT (6 decimals) are issued to holders
  for:
  - what
  - whose
- id: self-balance
  call: '0xf62dc56438f13e9cd8076b7d6cf3e616cf756cd0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf62dc56438f13e9cd8076b7d6cf3e616cf756cd0'
  is: '0'
  says: the token holds none of its own supply; the balances are its holders'
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r76-f62dc564, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; EURXT proxy permit is ECDSA only, approve direct; live, not paused,
    4,366,000 EURXT. Added by reader-76 step 5. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: EURXT permit ecrecover vs owner, no 1271; approve direct; not paused, 4,366,000 EURXT"
  claims: "490f48dc8040544f310c67c000eac365e00dbeabf1005ee55e40e8e27bda6126"
related: []
---

## What happens

EURXT, a euro token with 4,366,000 EURXT issued, sets an allowance by permit when the holder's ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; approve from its own account still works, as does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0x305bf189d18f53a3970283d863e7509ec661eae0#code) requires the ECDSA signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy 0xf62dc564 delegates to EURXT 0x305bf189 (EIP-1967). permit (ERC20PermitUpgradeable, lines 56-75) builds the EIP-712 hash, recovers the signer with ECDSAUpgradeable.recover, which calls ecrecover (ECDSAUpgradeable line 139), requires signer == owner (lines 71-72) and calls _approve. There is no ERC-1271 branch anywhere in the sources. approve (ERC20Upgradeable lines 141-144) sets the allowance of _msgSender() with no signature, so a holder with real code keeps the direct path. _approve has no pause or blacklist check, so the permit path is live at the block (paused() is false); the token is initialized (name() answers) with 4,366,000 EURXT supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: none in permit or anywhere in the verified sources (grep isValidSignature/1271: no match).
- Ruled out: unused implementation: this row is the proxy itself, initialized (name() is 'Euro eXchange Token') and holding a supply of 4,366,000 EURXT; the implementation 0x305bf189 is used through it.
- Ruled out: the ERC-2771 trusted forwarder: it is an immutable of the implementation; whatever signature it checks is checked in the forwarder, not in this contract, which only reads the appended sender.
- Ruled out: a rated issue: no fixed gas to the precompile (ECDSA library uses the ecrecover builtin with all gas), and no signature is rechecked later; a permit takes effect at once.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
