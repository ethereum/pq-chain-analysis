---
id: stakedush-834c76cd-signed-shortcut-lost
format: 2
title: StakedUSH share permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x834c76cd94a6bba498373b5b2e282d9eca1a0370'
  name: StakedUSH
  code: verified
  code_url: https://etherscan.io/address/0x834c76cd94a6bba498373b5b2e282d9eca1a0370#code
  copies: 2
  family: fafaf5fb1c215a00d68c9332d5f9d655
  upgradeable: 'no'
  admin: '0x71f054055f48f524d85dbe11605aa1fe736b2d83'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Tell share holders to use approve instead of permit once their account takes real code; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: inherit
  source: '0x834c76cd94a6bba498373b5b2e282d9eca1a0370'
  file: contracts/sush/StakedUSHBase.sol
  line: 21
  has: contract StakedUSHBase is AdminControl, ReentrancyGuard, ERC20Permit, ERC4626, IStakedUSHBase {
  says: the vault inherits ERC20Permit, which adds permit
  for:
  - what
- id: permit
  source: '0x834c76cd94a6bba498373b5b2e282d9eca1a0370'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner); } _approve(owner, spender, value);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x834c76cd94a6bba498373b5b2e282d9eca1a0370'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0));
  says: an empty answer from ecrecover is an invalid signature, so recover reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x834c76cd94a6bba498373b5b2e282d9eca1a0370'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 122
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x834c76cd94a6bba498373b5b2e282d9eca1a0370'
  fn: owner()(address)
  is: '0x71f054055f48f524d85dbe11605aa1fe736b2d83'
  says: the admin is 0x71f0...2d83
  for:
  - what
  - whose
- id: admin
  call: '0x834c76cd94a6bba498373b5b2e282d9eca1a0370'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x71f054055f48f524d85dbe11605aa1fe736b2d83'
  is: true
  says: 0x71f0...2d83 holds the admin role
  for:
  - what
  - whose
- id: supply
  call: '0x834c76cd94a6bba498373b5b2e282d9eca1a0370'
  fn: totalSupply()(uint256)
  is: '10000000000'
  says: the supply is 10,000 shares at 6 decimals
  for:
  - what
  - whose
- id: held
  call: '0x834c76cd94a6bba498373b5b2e282d9eca1a0370'
  fn: balanceOf(address)(uint256)
  args:
  - '0x71f054055f48f524d85dbe11605aa1fe736b2d83'
  is: '10000000000'
  says: the admin holds the whole supply
  for:
  - what
  - whose
- id: admin-code
  code: '0x71f054055f48f524d85dbe11605aa1fe736b2d83'
  is: delegation
  says: the admin's account holds an EIP-7702 delegation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-834c76cd, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StakedUSH 0x834c76cd (Manifest Finance vault, on-chain name MockSquarePants, not upgradeable).
    It inherits OpenZeppelin ERC20Permit: permit recovers the signer with ECDSA.recover and reverts unless it equals
    owner. A zero recovery (EIP-8151, holder with real code) reverts, and there is no ERC-1271 branch. approve stays
    open as a direct call with no signature; _approve is not overridden. At block 26438999 the admin 0x71f0...2d83
    holds DEFAULT_ADMIN_ROLE and all 10,000 shares (totalSupply 1e10, 6 decimals). Its account holds an EIP-7702
    delegation, so permit still works for it. The vault holds no ETH and $0 in priced tokens. Rated INFORMATIONAL
    migration notice, PQ-19 (permit beside approve), whose=operator, impact liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code establish PQ-19; pinned checks confirm the sole holder's delegation and live signing path, and no duplicate is listed."
  claims: "0e18e8ec79e0d863645e06a5046e7533497e60fb75fd99f17be9275c9aca5911"
related: []
---

## What happens

This StakedUSH vault lets a share holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit, not approve; an EIP-7702 delegation keeps working. Today its admin holds all 10,000 shares.

## Evidence

- [permit](https://etherscan.io/address/0x834c76cd94a6bba498373b5b2e282d9eca1a0370#code) recovers the signer with ECDSA and reverts unless it is the owner; it never asks the owner by ERC-1271.
- [approve](https://etherscan.io/address/0x834c76cd94a6bba498373b5b2e282d9eca1a0370#code) sets the caller's own allowance and takes no signature.

## Reviewer notes

### Mechanism

StakedUSHBase inherits OpenZeppelin ERC20Permit and ERC4626. permit() builds the EIP-712 hash, calls ECDSA.recover(hash, v, r, s) and reverts with ERC2612InvalidSigner unless the recovered address equals owner; then _approve(owner, spender, value). ECDSA.tryRecover treats a zero answer from ecrecover as an invalid signature and recover reverts, so under EIP-8151 permit reverts for a holder whose account has real code. There is no ERC-1271 branch. approve() takes the owner from _msgSender() and needs no signature; the contract overrides _update (transfer restrictions) but not _approve, so the same approval stays open by a direct call. At the block the admin 0x71f0...2d83 holds DEFAULT_ADMIN_ROLE and all 10,000 shares (totalSupply 1e10 at 6 decimals); its account holds an EIP-7702 delegation, so permit still works for it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path in permit: none; permit compares only the ECDSA-recovered address with owner.
- Ruled out: a fixed gas amount on the recovery: ECDSA.tryRecover calls ecrecover with all remaining gas, so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: a signature checked later by another party: permit uses the signature in the same call.
- Ruled out: an implementation used only behind proxies: the address is a standalone vault with a minted supply and an admin.
- Ruled out: the current holder: the admin's account holds an EIP-7702 delegation, which EIP-8151 still recovers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
