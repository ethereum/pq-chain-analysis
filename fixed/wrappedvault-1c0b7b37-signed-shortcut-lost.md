---
id: wrappedvault-1c0b7b37-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals stop for holders whose accounts take real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c0b7b379dede9cc83201620725ba733fc52971f'
  name: WrappedVault
  code: verified
  code_url: https://etherscan.io/address/0x3c44c20377e252567d283dc7746d1bea67eb3e66#code
  proxy_of: '0x3c44c20377e252567d283dc7746d1bea67eb3e66'
  copies: 11
  family: 55abc7e5e04fe9d331460536255f8b08
  upgradeable: 'no'
  admin: '0xbe656fb7ff370f973d7fc7598e02de31f359fcac'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call approve directly instead of signing permit once your account takes real code.
evidence_level: source
checks:
- id: permit
  source: '0x3c44c20377e252567d283dc7746d1bea67eb3e66'
  file: src/periphery/InitializableERC20.sol
  line: 118
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x3c44c20377e252567d283dc7746d1bea67eb3e66'
  file: src/periphery/InitializableERC20.sol
  line: 140
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the owner
  for:
  - evidence-1
  - what
- id: approve
  source: '0x3c44c20377e252567d283dc7746d1bea67eb3e66'
  file: src/periphery/InitializableERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve lets the holder set the allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: burn
  source: '0x3c44c20377e252567d283dc7746d1bea67eb3e66'
  file: src/WrappedVault.sol
  line: 149
  has: _mint(address(0), 10_000);
  says: setup mints 10,000 shares to the zero address
  for:
  - what
- id: asset
  call: '0x1c0b7b379dede9cc83201620725ba733fc52971f'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's asset is USDC
  for:
  - what
- id: assets
  call: '0x1c0b7b379dede9cc83201620725ba733fc52971f'
  fn: totalAssets()(uint256)
  is: 0
  says: the vault holds no assets
  for:
  - what
- id: supply
  call: '0x1c0b7b379dede9cc83201620725ba733fc52971f'
  fn: totalSupply()(uint256)
  is: 10000
  says: the share supply is 10,000
  for:
  - what
- id: burned
  call: '0x1c0b7b379dede9cc83201620725ba733fc52971f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 10000
  says: the zero address holds all 10,000 shares
  for:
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
- who: r-1c0b7b37, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WrappedVault clone of verified 0x3c44c203 (initialized): its share permit takes only an ECDSA
    signature from the holder, no ERC-1271; approve works directly. Holds nothing at the block; its 10,000 shares
    sit at the zero address. Re-rated from LOW to INFORMATIONAL PQ-19, as the author found and the refuter agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover to equal the owner and has no ERC-1271 path, while approve offers the same act by a direct call: PQ-19, INFORMATIONAL, liveness. Every check and header fact passed on the node at the block."
  claims: "dfaf20137f6aa3e958323c9ab29e56ba1936ac8d3274740f10a17b859df8cfa3"
related: []
---

## What happens

This USDC vault's shares accept permit, an approval checked by recovering an ECDSA signature against the holder. A holder whose account takes real code can no longer use permit, but can still call approve itself. The vault holds no USDC, and its only shares are the 10,000 burned at setup.

## Evidence

- [permit](https://etherscan.io/address/0x3c44c20377e252567d283dc7746d1bea67eb3e66#code) recovers the signer with ecrecover and requires it to equal the owner; approve sets allowance for the caller.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the WrappedVault implementation. Its share token (InitializableERC20) has permit (lines 112-145): ecrecover over the EIP-712 Permit hash, required equal to owner, then sets the allowance. approve (lines 68-74) sets allowance for msg.sender with no signature, so a holder can do the same act by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 112-145).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards the gas it needs.
- Ruled out: an unused implementation: this clone was initialized (10,000 shares minted to the zero address at setup).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
