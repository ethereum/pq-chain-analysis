---
id: wusdo-96034812-signed-shortcut-lost
format: 2
title: wUSDO permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their own accounts to real code lose permit, and approve stays open to them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x960348123bbc7a6ce14ac3a5ebbb466cc8ac6df6'
  name: wUSDO
  code: verified
  code_url: https://etherscan.io/address/0x82b09f8b6096039aa0d62a5cee8dff7f95791c04#code
  proxy_of: '0x82b09f8b6096039aa0d62a5cee8dff7f95791c04'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders who move their accounts to real code to use approve instead of permit.
evidence_level: source
checks:
- id: permit-entry
  source: '0x82b09f8b6096039aa0d62a5cee8dff7f95791c04'
  file: contracts/wUSDO.sol
  lines:
  - 147
  - 155
  has: function permit( address owner, address spender, uint256 value, uint256 deadline, uint8 v, bytes32 r, bytes32
    s ) external {
  says: 'permit is external with no modifier: no pause or role check on it'
  for:
  - what
- id: permit-recover
  source: '0x82b09f8b6096039aa0d62a5cee8dff7f95791c04'
  file: contracts/wUSDO.sol
  line: 162
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x82b09f8b6096039aa0d62a5cee8dff7f95791c04'
  file: contracts/wUSDO.sol
  lines:
  - 164
  - 165
  has: if (signer != owner) { revert ERC2612InvalidSignature(signer, owner);
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x82b09f8b6096039aa0d62a5cee8dff7f95791c04'
  file: contracts/wUSDO.sol
  line: 168
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance
  for:
  - evidence-2
  - what
- id: approve
  source: '0x82b09f8b6096039aa0d62a5cee8dff7f95791c04'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the same allowance for the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-internal
  source: '0x82b09f8b6096039aa0d62a5cee8dff7f95791c04'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 313
  - 319
  has: 'require(owner != address(0), "ERC20: approve from the zero address"); require(spender != address(0), "ERC20:
    approve to the zero address"); _allowances[owner][spender] = amount; emit Approval(owner, spender, amount);
    }'
  says: _approve checks only non-zero owner and spender; no pause or transfer hook
  for:
  - notes
- id: no-1271
  bytecode: '0x82b09f8b6096039aa0d62a5cee8dff7f95791c04'
  has: 1626ba7e
  absent: true
  says: the implementation's code has no ERC-1271 isValidSignature selector, in either compiled form
  for:
  - evidence-1
  - what
- id: total-supply
  call: '0x960348123bbc7a6ce14ac3a5ebbb466cc8ac6df6'
  fn: totalSupply()(uint256)
  is: 0
  says: 'no wUSDO shares exist at the block: nobody holds the token'
  for:
  - evidence-3
  - what
- id: paused
  call: '0x960348123bbc7a6ce14ac3a5ebbb466cc8ac6df6'
  fn: paused()(bool)
  is: false
  says: neither wUSDO nor USDO is paused at the block, so deposits and transfers run
  for:
  - evidence-3
  - what
- id: asset
  source: '0x82b09f8b6096039aa0d62a5cee8dff7f95791c04'
  file: contracts/wUSDO.sol
  line: 77
  has: __ERC4626_init(_USDO);
  says: the vault's asset is USDO
  for:
  - what
- id: deposit
  source: '0x82b09f8b6096039aa0d62a5cee8dff7f95791c04'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC4626Upgradeable.sol'
  lines:
  - 158
  - 162
  has: function deposit(uint256 assets, address receiver) public virtual override returns (uint256) {
  says: deposit is a public function of the vault
  for:
  - evidence-3
  - what
- id: deposit-mints
  source: '0x82b09f8b6096039aa0d62a5cee8dff7f95791c04'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC4626Upgradeable.sol'
  lines:
  - 226
  - 227
  has: SafeERC20Upgradeable.safeTransferFrom(_asset, caller, address(this), assets); _mint(receiver, shares);
  says: a deposit takes USDO and mints shares to the receiver
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-96034812, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-137, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the wUSDO token proxy''s permit checks
    ECDSA only against the owner; approve does the same directly. Dormant: no wUSDO exists at the block until a
    USDO deposit mints shares. The refuter agreed; the card check accepted.'
- who: "reader-137"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers by ECDSA and requires owner (wUSDO.sol:162-166) beside approve (ERC20Upgradeable.sol:141-143); no 1271 selector; totalSupply 0 and paused false read at block"
  claims: "5abdbfc89c8b8aa09f41e06d570651c644494f63c14fbffd2daf9bbc546c1f07"
related: []
---

## What happens

wUSDO, a vault token over USDO, sets an allowance by permit when an ECDSA signature recovers to the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps permit. No one holds wUSDO yet, so permit is dormant until a USDO deposit mints shares.

## Evidence

- [permit](https://etherscan.io/address/0x82b09f8b6096039aa0d62a5cee8dff7f95791c04#code) recovers the signer with ECDSA and requires it to equal the owner; it never asks the owner's code (ERC-1271).
- [approve](https://etherscan.io/address/0x82b09f8b6096039aa0d62a5cee8dff7f95791c04#code) sets the same allowance for the caller with no signature.
- The [token](https://etherscan.io/address/0x960348123bbc7a6ce14ac3a5ebbb466cc8ac6df6) has no supply and is not paused; its deposit mints shares for USDO.

## Reviewer notes

### Mechanism

The proxy delegates to the wUSDO implementation (EIP-1967 slot). permit (wUSDO.sol 147-169) checks the deadline, hashes the EIP-712 Permit struct with the owner's next nonce (_useNonce), recovers the signer with ECDSAUpgradeable.recover (line 162, which calls ecrecover) and reverts unless it equals the owner (164-166); then _approve sets the allowance (168). The direct twin is ERC20 approve (ERC20Upgradeable.sol 141-145), which calls the same _approve for msg.sender. Guards on the signed path: the caller's deadline, the owner's sequential nonce (nonces getter), and non-zero owner and spender in _approve (313-319). permit has no whenNotPaused and _approve calls no transfer hook, so the pause (wUSDO paused() = USDO.paused() or its own flag) does not stop permit; it stops only transfers, including transferFrom that spends the allowance (_beforeTokenTransfer, 122-137). At the block totalSupply is 0 and paused() is false: nobody holds shares, so the signed path is dormant; ERC4626 deposit (158-165, _deposit 226-227) takes USDO and mints shares, which reopens it. The code is upgradeable by UPGRADE_ROLE (_authorizeUpgrade, line 142).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none, and the implementation's bytecode has no ERC-1271 selector in either form.
- Ruled out: a pattern other than PQ-19: approve does the same act by a direct call, so this is not PQ-16 or PQ-17; permit is used in the same call it is checked, so not PQ-15.
- Ruled out: this address not in use: it is the proxy that runs the implementation; the implementation's own row was removed as locked (its constructor calls _disableInitializers).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
