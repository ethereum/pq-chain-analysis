---
id: roycojuniortranche-e974a7bb-signed-shortcut-lost
format: 2
title: Tranche share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its own account to real code; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe974a7bbf26f713225929a1f48e427ab95524846'
  name: RoycoJuniorTranche
  code: verified
  code_url: https://etherscan.io/address/0x9761da14cb892627d76e0fab42c699eab9c88270#code
  proxy_of: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders who move their accounts to real code to set allowances with approve instead of permit.
evidence_level: source
checks:
- id: inherit
  source: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  file: src/tranches/base/RoycoVaultTranche.sol
  line: 23
  has: abstract contract RoycoVaultTranche is IRoycoVaultTranche, RoycoBase, ERC20PausableUpgradeable, ERC20PermitUpgradeable
    {
  says: the tranche token inherits OpenZeppelin's upgradeable ERC20 permit
  for:
  - what
- id: permit-head
  source: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 47
  - 55
  has: ) public virtual {
  says: permit is public with no pause or role modifier
  for:
  - what
- id: recover
  source: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered signer must equal the holder named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit writes the allowance through _approve
  for:
  - action
  - evidence-2
  - what
- id: ecrecover
  source: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: approve
  source: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 143
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve is a public function with no modifier
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 144
  - 145
  has: _approve(owner, spender, value);
  says: approve writes the same allowance for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-internal
  source: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 297
  has: function _approve(address owner, address spender, uint256 value, bool emitEvent) internal virtual {
  says: _approve has no pause modifier
  for:
  - what
- id: pausehook
  source: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  file: src/tranches/base/RoycoVaultTranche.sol
  line: 358
  has: function _update(address _from, address _to, uint256 _value) internal override(ERC20PausableUpgradeable,
    ERC20Upgradeable) whenNotPaused {
  says: the pause stops balance changes, not approvals
  for:
  - notes
- id: deposit
  source: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  file: src/tranches/base/RoycoVaultTranche.sol
  line: 66
  has: function deposit(TRANCHE_UNIT _assets, address _receiver) public virtual override whenNotPaused restricted
    returns (uint256 shares) {
  says: deposits, which mint shares, are gated by the AccessManager and the pause
  for:
  - notes
- id: auth-nonzero
  source: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  file: src/auth/RoycoAuth.sol
  line: 14
  has: require(_initialAuthority != address(0), NULL_ADDRESS());
  says: setup requires a non-zero authority, so a set authority shows the proxy was initialized
  for:
  - notes
- id: upgrade-auth
  source: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  file: src/base/RoycoBase.sol
  line: 30
  has: function _authorizeUpgrade(address _newImplementation) internal override(UUPSUpgradeable) restricted {
  says: upgrades are gated by the AccessManager authority
  for:
  - notes
- id: unpause-auth
  source: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  file: src/auth/RoycoAuth.sol
  line: 25
  has: function unpause() external virtual restricted {
  says: unpause is gated by the AccessManager authority
  for:
  - notes
- id: impl
  storage: '0xe974a7bbf26f713225929a1f48e427ab95524846'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009761da14cb892627d76e0fab42c699eab9c88270'
  says: the proxy's EIP-1967 implementation slot names RoycoJuniorTranche at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0xe974a7bbf26f713225929a1f48e427ab95524846'
  fn: totalSupply()(uint256)
  is: 0
  says: no tranche shares exist at the block
  for:
  - what
- id: paused
  call: '0xe974a7bbf26f713225929a1f48e427ab95524846'
  fn: paused()(bool)
  is: false
  says: the tranche is not paused at the block
  for:
  - notes
- id: authority
  call: '0xe974a7bbf26f713225929a1f48e427ab95524846'
  fn: authority()(address)
  is: '0xde3d20682597e1af06341dc41c8abab6fc8f57f6'
  says: the proxy was set up with this AccessManager, which gates upgrade, pause and deposits
  for:
  - notes
- id: no1271
  bytecode: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 selector
  for:
  - evidence-1
- id: no1271b
  bytecode: '0x9761da14cb892627d76e0fab42c699eab9c88270'
  has: 0b135d3f
  absent: true
  says: nor the shifted form OpenZeppelin 5.6 compiles
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-e974a7bb-b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the RoycoJuniorTranche proxy''s permit
    recovers the holder with ECDSA only, beside the direct approve; permit has no pause check. No shares exist at
    the block; deposits gated by its AccessManager can mint them. The open question on the upgrade role was dropped
    as no sentence needs it; the refuter agreed and the card check accepted.'
- who: "reader-137"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC20PermitUpgradeable.sol:64-69 recovers with ECDSA, compares to owner, then _approve; approve (ERC20Upgradeable.sol:143-145) sets the same allowance; impl slot, paused and supply read as stated"
  claims: "5307907488f42d3f263697321559f397d93f28bae4a931b8f29d75b172a6cdb5"
related: []
---

## What happens

This tranche share token lets a holder set an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Permit has no pause check and runs, but no shares exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0x9761da14cb892627d76e0fab42c699eab9c88270#code) recovers the signature with ECDSA and requires it to equal the holder; the code has no ERC-1271 call.
- [approve](https://etherscan.io/address/0x9761da14cb892627d76e0fab42c699eab9c88270#code) sets the same allowance by a direct call from the holder.
- The [proxy](https://etherscan.io/address/0xe974a7bbf26f713225929a1f48e427ab95524846) runs this code at the block: its implementation slot names it.

## Reviewer notes

### Mechanism

The proxy delegates to RoycoJuniorTranche, which inherits OpenZeppelin's upgradeable ERC20Permit. permit checks the deadline, uses the holder's nonce, recovers the signer with ECDSA.recover (which calls ecrecover) and reverts unless it equals the owner argument, then writes the allowance through _approve. approve writes the same allowance for msg.sender. permit carries no pause or role modifier and _approve has no pause hook; the pause applies to balance changes (_update) and to deposit and redeem. Upgrades, pause and deposits (the path that mints shares) are gated by the AccessManager that authority() names. At the block the authority is set, the tranche is not paused and its total supply is 0, so no holder can use permit or approve on a balance yet. The signature is checked in the same call that uses it, so signing ahead of a migration does not help.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the permit body has none and the implementation's code holds neither 1626ba7e nor its shifted form 0b135d3f.
- Ruled out: PQ-17: the recovered address is compared with the owner argument, not a stored key.
- Ruled out: the implementation address itself: it was removed earlier as not in use; this proxy runs it (implementation slot) and was set up with an authority.
- Ruled out: a pause closing permit: permit and _approve have no pause check; paused() reads false at the block.
- Ruled out: closed for good: the supply is 0, but deposits, gated by the authority's roles, can mint shares.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
