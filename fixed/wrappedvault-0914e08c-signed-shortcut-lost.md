---
id: wrappedvault-0914e08c-signed-shortcut-lost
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
  address: '0x0914e08c2ab824e81cf580999e374f04a8db425f'
  name: WrappedVault
  code: verified
  code_url: https://etherscan.io/address/0xb0a3960b115e0999f33e8afd4a11f16e04e2bf33#code
  proxy_of: '0xb0a3960b115e0999f33e8afd4a11f16e04e2bf33'
  copies: 25
  family: 0eae9cd0d36cb78599f5b4496af7fce3
  upgradeable: 'no'
  admin: '0xcd8f93edd9e8f25ba8917e2ea7fcf119a73f54dd'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call approve directly instead of signing permit once your account takes real code.
evidence_level: source
checks:
- id: permit
  source: '0xb0a3960b115e0999f33e8afd4a11f16e04e2bf33'
  file: src/periphery/InitializableERC20.sol
  line: 118
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xb0a3960b115e0999f33e8afd4a11f16e04e2bf33'
  file: src/periphery/InitializableERC20.sol
  line: 140
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the owner, with no ERC-1271 fallback
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb0a3960b115e0999f33e8afd4a11f16e04e2bf33'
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
  source: '0xb0a3960b115e0999f33e8afd4a11f16e04e2bf33'
  file: src/WrappedVault.sol
  line: 149
  has: _mint(address(0), 10_000);
  says: setup mints 10,000 shares to the zero address
  for:
  - what
- id: asset
  call: '0x0914e08c2ab824e81cf580999e374f04a8db425f'
  fn: asset()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the vault's asset is USDC
  for:
  - what
- id: assets
  call: '0x0914e08c2ab824e81cf580999e374f04a8db425f'
  fn: totalAssets()(uint256)
  is: 0
  says: the vault holds no assets
  for:
  - what
- id: supply
  call: '0x0914e08c2ab824e81cf580999e374f04a8db425f'
  fn: totalSupply()(uint256)
  is: 5010000
  says: the share supply is 5,010,000 base units, 5.01 shares at 6 decimals
  for:
  - what
- id: burned
  call: '0x0914e08c2ab824e81cf580999e374f04a8db425f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 10000
  says: the zero address holds 10,000 shares
  for:
  - what
- id: decimals
  call: '0x0914e08c2ab824e81cf580999e374f04a8db425f'
  fn: decimals()(uint8)
  is: 6
  says: shares have 6 decimals
  for:
  - what
- id: name
  call: '0x0914e08c2ab824e81cf580999e374f04a8db425f'
  fn: name()(string)
  is: Malicious Wrapped Vault
  says: the on-chain name is Malicious Wrapped Vault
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
- who: r-0914e08c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: the shares have 6 decimals, so the supply is 5.01 shares (5,010,000 base units) and 0.01
    was burnt; say so, and say the contract is named "Malicious Wrapped Vault" with an underlying vault that has
    no supply (the card was edited after this answer)'
- who: reader-49, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A clone of the verified WrappedVault code (named ''Malicious Wrapped Vault'' on chain): shares
    accept an ECDSA permit with no ERC-1271 path, approve stays direct: migration notice, INFORMATIONAL (PQ-19),
    down from the study''s LOW. It holds no assets. The refuter objected that the card stated 5,010,000 shares,
    which are base units of a 6-decimal token: the reader corrected What happens to 5.01 shares with 0.01 burnt,
    added decimals() and name() checks, shortened the first sentence, and resubmitted (accepted).'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: InitializableERC20.sol:118-142 recovers and requires owner with no ERC-1271; approve (68-74) sets the caller's allowance; WrappedVault overrides neither; state calls match."
  claims: "c0dcf11d942b4f6cbfa8a6302108577d5cf3734bdd3151760b1d9ed890b6d13d"
related: []
---

## What happens

This USDC vault's shares accept permit, an approval checked by ECDSA against the holder. A holder whose account takes real code can no longer use permit, but can still call approve itself. Named "Malicious Wrapped Vault" on chain, it holds no assets; 0.01 of its 5.01 shares were burnt at setup.

## Evidence

- [permit](https://etherscan.io/address/0xb0a3960b115e0999f33e8afd4a11f16e04e2bf33#code) recovers the signer with ecrecover and requires it to equal the owner; approve sets allowance for the caller.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of the verified WrappedVault implementation 0xb0a3960b. Its share token (InitializableERC20) has permit (lines 112-145): ecrecover over the EIP-712 Permit digest with the owner's nonce, required non-zero and equal to owner (line 140), then allowance[owner][spender] is set (line 142). approve (lines 68-74) sets allowance[msg.sender][spender] with no signature, so a holder does the same act by a direct call. The allowance is what transferFrom, withdraw and redeem spend for a third party. WrappedVault overrides neither permit nor approve. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner. At the block the clone is initialized: asset() is USDC, totalSupply is 5,010,000 and the zero address holds the 10,000 shares minted at setup (WrappedVault.sol line 149); totalAssets() is 0. Its on-chain name() is 'Malicious Wrapped Vault'.

### Checks

- Header facts: this address alone, at block 26,438,999; 25 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (InitializableERC20.sol, lines 112-145).
- Ruled out: a fixed gas amount: permit uses Solidity's ecrecover builtin, which forwards the gas it needs (line 118).
- Ruled out: an unused implementation: this clone was initialized (totalSupply 5,010,000, 10,000 held by the zero address).
- Ruled out: a second recovery: WrappedVault.sol has no other ecrecover; the other 24 addresses running this code are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
