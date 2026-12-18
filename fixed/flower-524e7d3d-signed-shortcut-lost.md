---
id: flower-524e7d3d-signed-shortcut-lost
format: 2
title: Flower token permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x524e7d3db4262c5b6b7dc4db7efe4e0c360af369'
  name: FLOWER
  code: verified
  code_url: https://etherscan.io/address/0x524e7d3db4262c5b6b7dc4db7efe4e0c360af369#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve instead of permit once their account takes real code; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: inherit
  source: '0x524e7d3db4262c5b6b7dc4db7efe4e0c360af369'
  file: src/veTokenomics/token/FLOWER.sol
  line: 10
  has: contract FLOWER is ERC20, EVCUtil, AccessControlEnumerable, ERC20Burnable, ERC20Permit {
  says: the token inherits ERC20Permit, which adds permit
  for:
  - what
- id: permit
  source: '0x524e7d3db4262c5b6b7dc4db7efe4e0c360af369'
  file: token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s); if (signer != owner) { revert ERC2612InvalidSigner(signer,
    owner); } _approve(owner, spender, value);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x524e7d3db4262c5b6b7dc4db7efe4e0c360af369'
  file: utils/cryptography/ECDSA.sol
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
  source: '0x524e7d3db4262c5b6b7dc4db7efe4e0c360af369'
  file: contracts/token/ERC20/ERC20.sol
  lines:
  - 127
  - 129
  has: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender();
    _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-count
  call: '0x524e7d3db4262c5b6b7dc4db7efe4e0c360af369'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds the admin role
  for:
  - what
  - whose
- id: admin
  call: '0x524e7d3db4262c5b6b7dc4db7efe4e0c360af369'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x615c8efa687271ec7da74b73245c51f98ca2ec31'
  says: the admin role is held by 0x615c…ec31
  for:
  - what
  - whose
- id: safe-code
  call: '0x615c8efa687271ec7da74b73245c51f98ca2ec31'
  fn: VERSION()(string)
  is: 1.4.1
  says: the admin is a Safe, version 1.4.1
  for:
  - what
- id: supply
  call: '0x524e7d3db4262c5b6b7dc4db7efe4e0c360af369'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is one billion tokens
  for:
  - what
  - whose
- id: held
  call: '0x524e7d3db4262c5b6b7dc4db7efe4e0c360af369'
  fn: balanceOf(address)(uint256)
  args:
  - '0x615c8efa687271ec7da74b73245c51f98ca2ec31'
  is: '1000000000000000000000000000'
  says: the admin Safe holds the whole supply
  for:
  - what
  - whose
- id: admin-code
  code: '0x615c8efa687271ec7da74b73245c51f98ca2ec31'
  is: contract
  bytes: 171
  says: the admin has real code (a Safe proxy)
  for:
  - what
- id: minters
  call: '0x524e7d3db4262c5b6b7dc4db7efe4e0c360af369'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  is: 0
  says: no account holds the minter role
  for:
  - notes
- id: safe-threshold
  call: '0x615c8efa687271ec7da74b73245c51f98ca2ec31'
  fn: getThreshold()(uint256)
  is: 2
  says: the admin Safe needs 2 signatures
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
- who: r-524e7d3d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Flower (FLOWER) ERC-20: OpenZeppelin permit recovers the holder''s ECDSA signature beside a direct
    approve; no ERC-1271 in permit. A holder that moves to real code loses permit only. Today the admin Safe (2-of-3)
    holds the whole 1e9 supply. LOW -> INFORMATIONAL PQ-19, liveness; whose operator (the admin holds all). The
    refuter agreed and noted that the EVC this token trusts has its own permit, which accepts ERC-1271 and can relay
    an approve; it is in another contract and the card does not rely on it. No corrections.'
- who: "reader-60"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code establish PQ-19; permit has no global closure guard, pinned reads confirm the Safe and supply claims, and no duplicate is listed."
  claims: "deb7e2b25375638f72748b687bb62529c4167b4ac223fe8261d6e2535b2cb758"
related: []
---

## What happens

Flower, an ERC-20 token, lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit, not approve; an EIP-7702 delegation keeps working. Today the token's admin, a Safe, holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x524e7d3db4262c5b6b7dc4db7efe4e0c360af369#code) recovers the signer with ECDSA and reverts unless it is the owner; it never asks the owner by ERC-1271.
- [approve](https://etherscan.io/address/0x524e7d3db4262c5b6b7dc4db7efe4e0c360af369#code) sets the caller's own allowance and takes no signature.

## Reviewer notes

### Mechanism

FLOWER inherits OpenZeppelin ERC20Permit. permit() builds the EIP-712 hash, calls ECDSA.recover(hash, v, r, s) and reverts with ERC2612InvalidSigner unless the recovered address equals owner; then _approve(owner, spender, value). ECDSA.tryRecover reverts when ecrecover returns zero, which is what EIP-8151 returns for an account with real code, so permit reverts for such holders. There is no ERC-1271 branch. approve() takes the owner from _msgSender(), which is msg.sender or, when the EVC calls, the EVC's on-behalf-of account; it needs no signature, so the same approval stays open by a direct call. At the block the only DEFAULT_ADMIN_ROLE member is Safe 0x615c8efa687271ec7da74b73245c51f98ca2ec31 (version 1.4.1, threshold 2), which holds the entire supply of 1e27 base units; no account holds MINTER_ROLE, and the admin can grant it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: none; permit compares only the ECDSA-recovered address with owner.
- Ruled out: a fixed gas amount on the recovery: ECDSA.tryRecover calls ecrecover with all remaining gas, so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: a signature checked later by another party: permit uses the signature in the same call.
- Ruled out: an implementation used only behind proxies: the address is a standalone token with a minted supply and an admin.
- Ruled out: the current only holder: the admin Safe already has real code, so it cannot use permit today either; the notice concerns any holder who later receives tokens and moves to real code.
- Ruled out: the EVC's own permit, which can relay an approve to this token on a holder's behalf, is in another contract and not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
