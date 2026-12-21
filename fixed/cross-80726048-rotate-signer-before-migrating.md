---
id: cross-80726048-rotate-signer-before-migrating
format: 2
title: 'Cross: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The bridge holds no minter role, so claims revert. A minter can re-grant it; then a signer with real code breaks claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x80726048ce4ebffd81bd9b6669c8f756b97e69c7'
  name: Cross
  code: verified
  code_url: https://etherscan.io/address/0x80726048ce4ebffd81bd9b6669c8f756b97e69c7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2c5c7dacb422d0fef87248cae158210f6830a7c4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setValidator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x80726048ce4ebffd81bd9b6669c8f756b97e69c7'
  file: Cross.sol
  line: 947
  has: recoverSigner(hash, sig) == _validator,
  says: crossReceive recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x80726048ce4ebffd81bd9b6669c8f756b97e69c7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x80726048ce4ebffd81bd9b6669c8f756b97e69c7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x80726048ce4ebffd81bd9b6669c8f756b97e69c7'
  file: Cross.sol
  line: 721
  has: function setValidator
  says: setValidator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-path
  source: '0x80726048ce4ebffd81bd9b6669c8f756b97e69c7'
  file: Cross.sol
  lines:
  - 997
  - 1005
  has: _cross.mint(
  says: crossReceive's completion branches mint the cross token to the claimer
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: no-role
  call: '0xaad483f97f13c6a20b9d05d07c397ce85c42c393'
  fn: isMinter(address)(bool)
  args:
  - '0x80726048ce4ebffd81bd9b6669c8f756b97e69c7'
  is: false
  says: The bridge holds no minter role on its cross token (WOOP 0xaad4…c393) at the block, so the mint reverts
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: mint-only-minter
  source: '0xaad483f97f13c6a20b9d05d07c397ce85c42c393'
  file: contracts/WoonklyLimitedMinteableV2.sol
  line: 1165
  has: function mint(address _to, uint256 _amount) public onlyMinter {
  says: The token's mint reverts unless the caller holds the minter role
  for:
  - what
  - evidence-1
  - notes
- id: add-minter
  source: '0xaad483f97f13c6a20b9d05d07c397ce85c42c393'
  file: contracts/WoonklyLimitedMinteableV2.sol
  line: 744
  has: function addMinter(address account) public onlyMinter {
  says: A minter can grant the bridge the minter role and reopen the path
  for:
  - what
  - action
  - evidence-2
  - notes
- id: minter-key-1
  call: '0xaad483f97f13c6a20b9d05d07c397ce85c42c393'
  fn: isMinter(address)(bool)
  args:
  - '0x7766adcdffe63d070ce6d23020188bc2a18e3b17'
  is: true
  says: The token still has the minter key 0x7766adcdffe63d070ce6d23020188bc2a18e3b17
  for:
  - what
  - action
  - evidence-3
  - notes
- id: minter-key-2
  call: '0xaad483f97f13c6a20b9d05d07c397ce85c42c393'
  fn: isMinter(address)(bool)
  args:
  - '0x7ed5c3ba22f1c4e1feb2a9e5b7dcac7d5f2c1c22'
  is: true
  says: The token still has the minter key 0x7ed5c3ba22f1c4e1feb2a9e5b7dcac7d5f2c1c22
  for:
  - what
  - action
  - evidence-3
  - notes
- id: minter-key-1-code
  code: '0x7766adcdffe63d070ce6d23020188bc2a18e3b17'
  is: empty
  says: The first minter key's account has no code
  for:
  - what
  - action
  - evidence-3
  - notes
- id: minter-key-2-code
  code: '0x7ed5c3ba22f1c4e1feb2a9e5b7dcac7d5f2c1c22'
  is: empty
  says: The second minter key's account has no code
  for:
  - what
  - action
  - notes
- id: minter-key-1-unused
  nonce: '0x7766adcdffe63d070ce6d23020188bc2a18e3b17'
  is: 0
  says: The first minter key has never sent a transaction (presumed live)
  for:
  - what
  - action
  - notes
- id: minter-key-2-unused
  nonce: '0x7ed5c3ba22f1c4e1feb2a9e5b7dcac7d5f2c1c22'
  is: 0
  says: The second minter key has never sent a transaction (presumed live)
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: crossReceive (Cross.sol:947) accepts only an ecrecover result equal to stored _validator, with no ERC-1271 path; owner-only setValidator (line 721) replaces it, and the owner is a live EOA."
  claims: "98550bfbb109ef268605278ec2ae0592a0fb0b6e5f023155790eb58d188a0654"
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: crossReceive's completion branches mint through WOOP's onlyMinter mint (line 1165) and isMinter(bridge) is false at the block; a live minter key can addMinter (line 744), setValidator (line 721) replaces the signer."
  claims: "9ceddd08e9b2de14d3305318bc4696fb4f8c72dacc1b5bd76e0b357bd8160cf6"
related: []
---

## What happens

Cross checks the stored signer's ECDSA signature for crossReceive claims, but the bridge holds no minter role, so the completion mints revert. A minter can re-grant it; then a signer that takes real code breaks claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [crossReceive](https://etherscan.io/address/0x80726048ce4ebffd81bd9b6669c8f756b97e69c7#code) recovers the signature with ECDSA against the stored signer; its completion branches mint the cross token (WOOP) to the claimer.
- [setValidator](https://etherscan.io/address/0x80726048ce4ebffd81bd9b6669c8f756b97e69c7#code) changes the signer; [addMinter](https://etherscan.io/address/0xaad483f97f13c6a20b9d05d07c397ce85c42c393#code) grants the minter role the WOOP mint requires.
- The bridge holds no minter role at the block; the token's two minter keys ([0x7766…3b17](https://etherscan.io/address/0x7766adcdffe63d070ce6d23020188bc2a18e3b17), [0x7ed5…1c22](https://etherscan.io/address/0x7ed5c3ba22f1c4e1feb2a9e5b7dcac7d5f2c1c22)) are accounts without code.

## Reviewer notes

### Mechanism

crossReceive (Cross.sol, line 933) recovers a signer on line 947 and tests it on line 947 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setValidator (Cross.sol, line 721) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: crossReceive's completion branches mint through WOOP's mint (line 1165), which is onlyMinter, and isMinter(bridge) is false at the block. A minter key (0x7766…3b17 or 0x7ed5…1c22, both accounts without code, neither has ever sent a transaction, presumed live) can re-grant the role with addMinter (line 744); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the missing minter role and the minter keys' way to re-grant it; migration notice and rating stand.
