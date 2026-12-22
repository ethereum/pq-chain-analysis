---
id: vault-0907741d-rotate-signer-before-migrating
format: 2
title: Prize vault stops paying out if its one validator moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator's account takes real code, and the owner can swap in a new validator
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0907741d97989844b9b2c69ae8fe98b4f4ab09a5'
  name: Vault
  code: verified
  code_url: https://etherscan.io/address/0xfdccfa3766c1641a80c041378bd2690f7755b2dd#code
  proxy_of: '0xfdccfa3766c1641a80c041378bd2690f7755b2dd'
  copies: 4
  family: 7cf902db0f64955676fdeac3acbcbb23
  upgradeable: 'yes'
  admin: '0x65ca21a83af05776d42f34d9d518e161e65dd293'
value:
  usd: 127
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new validator with addValidator and remove the old one with removeValidator before its account moves
  to real code.
evidence_level: source
checks:
- id: release
  source: '0xfdccfa3766c1641a80c041378bd2690f7755b2dd'
  file: contracts/Vault.sol
  lines:
  - 67
  - 93
  has: erc20Prize.tokenAddress.erc20TransferFrom(pool, userAccount, erc20Prize.amount);
  says: release sends the prizes from the vault to the user after the signatures are validated
  for:
  - what
- id: ecdsa
  source: '0xfdccfa3766c1641a80c041378bd2690f7755b2dd'
  file: contracts/Vault.sol
  line: 161
  has: address validator = ecrecover(hash, signatures[i].v, signatures[i].r, signatures[i].s);
  says: each signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xfdccfa3766c1641a80c041378bd2690f7755b2dd'
  file: contracts/Vault.sol
  lines:
  - 162
  - 171
  has: if (validatorId == 0 || used[validatorId]) {
  says: only recovered addresses registered as validators count, and too few valid signatures revert
  for:
  - evidence-1
  - justification
  - what
- id: required
  source: '0xfdccfa3766c1641a80c041378bd2690f7755b2dd'
  file: contracts/Vault.sol
  line: 110
  has: return totalValidators() * threshold() / THRESHOLD_DIVIDER;
  says: the number of signatures needed comes from the validator count and the threshold
  for:
  - evidence-1
  - what
- id: required-now
  call: '0x0907741d97989844b9b2c69ae8fe98b4f4ab09a5'
  fn: getRequiredSignatures()(uint32)
  is: '1'
  says: one signature is needed at the block
  for:
  - evidence-1
  - what
- id: total
  call: '0x0907741d97989844b9b2c69ae8fe98b4f4ab09a5'
  fn: totalValidators()(uint32)
  is: '1'
  says: one validator is registered
  for:
  - what
- id: validator
  storage: '0x0907741d97989844b9b2c69ae8fe98b4f4ab09a5'
  slot: '0x187c808bcd1c85e9e76d255bee06db2c9b9934da0a7f59ba98af141469579d3c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x504090810534909bfbc50fe1e6883d550216e6d2 is registered as validator id 1
  for:
  - what
- id: validator-eoa
  code: '0x504090810534909bfbc50fe1e6883d550216e6d2'
  is: empty
  says: the validator account has no code at the block
  for:
  - what
- id: rotate
  source: '0xfdccfa3766c1641a80c041378bd2690f7755b2dd'
  file: contracts/Vault.sol
  lines:
  - 113
  - 124
  has: function removeValidator(address account) public onlyOwner {
  says: the owner adds and removes validators
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  source: '0xfdccfa3766c1641a80c041378bd2690f7755b2dd'
  file: contracts/Vault.sol
  lines:
  - 104
  - 107
  has: function withdrawERC20(address tokenAddress, uint256 amount) public onlyOwner {
  says: the owner can take any token out of the vault without a signature
  for:
  - what
  - whose
- id: owner
  call: '0x0907741d97989844b9b2c69ae8fe98b4f4ab09a5'
  fn: owner()(address)
  is: '0x909a0eaf261054f9c8be2e3d1a9a881cab8e968a'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-eoa
  code: '0x909a0eaf261054f9c8be2e3d1a9a881cab8e968a'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x909a0eaf261054f9c8be2e3d1a9a881cab8e968a'
  is: 99
  says: the owner has sent 99 transactions
  for:
  - action
  - evidence-2
  - justification
- id: tx-release
  tx: '0x09923ce605c1f223e938863eebdffbc796cb09968f7edbe7c144d94973b79065'
  to: '0x0907741d97989844b9b2c69ae8fe98b4f4ab09a5'
  ok: true
  says: a release call to this vault succeeded
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0907741d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Prize vault (verified): release pays a prize on one signature of the single registered validator
    (no code), no ERC-1271; open (no pause, flag or initializer guard), idle 90 days. The live owner (99 txs) can
    rotate validators with addValidator/removeValidator and withdraw the 1,564 APE directly (operator). PQ-17, INFORMATIONAL.
    Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Prize vault (verified): release pays a prize on one signature of the single registered validator (no code), no ERC-1271; open (no pause, flag or initializer guard), idle 90 days. The live owner (99..."
  claims: "785f6dc7a42f20f31b37d5ee7d0b0a1c61ecc652a2e2df3d7c09601e6753ebf5"
related: []
---

## What happens

This vault pays out loot box prizes when its one registered validator signs the release with ECDSA. If that validator's account takes real code, its signature stops counting; an EIP-7702 delegation keeps working. The owner can still withdraw the prizes directly.

## Evidence

- [release](https://etherscan.io/address/0xfdccfa3766c1641a80c041378bd2690f7755b2dd#code) recovers each signature with ecrecover and counts only registered validators; one is needed today.
- [addValidator and removeValidator](https://etherscan.io/address/0xfdccfa3766c1641a80c041378bd2690f7755b2dd#code) let the owner, a live account without code, replace the validator.
- A [release](https://etherscan.io/tx/0x09923ce605c1f223e938863eebdffbc796cb09968f7edbe7c144d94973b79065) paid a prize on one validator signature.

## Reviewer notes

### Mechanism

release (Vault.sol lines 67-98) requires at least getRequiredSignatures() signatures (totalValidators * threshold / 1000, line 110; 1 validator and threshold 1000 at the block, so 1). It marks the loot box ids used, hashes the release with sha256 and calls _validateSignatures (lines 157-172): each signature goes through ecrecover (line 161), and only addresses with a nonzero id in the validator mapping count. The prizes then move from the vault to userAccount. The one validator, 0x504090810534909bfbc50fe1e6883d550216e6d2, has id 1 in storage and no code. release has no pause and no other guard than the used-id bitmap and the count. The owner (an account without code, 99 transactions sent) can add and remove validators (lines 113-124), set the threshold (lines 126-128), and withdraw any prize directly (lines 100-107). The proxy itself is upgradeable through its proxy admin.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a validator with code: _validateSignatures has none (lines 157-172).
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards the gas it needs.
- Ruled out: the path being closed: release has no pause or onlyInitialized modifier (lines 67-68), required signatures is 1 and the validator is registered at the block, so it is dormant (no calls in 90 days), not closed.
- Ruled out: an unused address: the proxy is initialized (owner set, validator registered) and holds 1,564 APE at the block; the dossier lists no copies by address, so the other three addresses of this code family were not compared.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
