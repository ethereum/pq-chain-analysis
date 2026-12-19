---
id: airdropvault-bfff9c38-rotate-signer-before-migrating
format: 2
title: 'AirdropVault: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Claim is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbfff9c38b90a28589caca2599c1d68b7989b0f3e'
  name: AirdropVault
  code: verified
  code_url: https://etherscan.io/address/0xbfff9c38b90a28589caca2599c1d68b7989b0f3e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x844c0031c3de569d2c5546e9bc9e16d2326bc117'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbfff9c38b90a28589caca2599c1d68b7989b0f3e'
  file: contracts/AirdropClaim/AirdropClaim.sol
  line: 84
  has: address signer = ecrecover(
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbfff9c38b90a28589caca2599c1d68b7989b0f3e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbfff9c38b90a28589caca2599c1d68b7989b0f3e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xbfff9c38b90a28589caca2599c1d68b7989b0f3e'
  file: contracts/AirdropClaim/AirdropClaim.sol
  line: 93
  has: require(owner() == signer, "Not Authorized by deployer");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0xbfff9c38b90a28589caca2599c1d68b7989b0f3e'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xbfff9c38b90a28589caca2599c1d68b7989b0f3e'
  fn: owner()(address)
  is: '0x844c0031c3de569d2c5546e9bc9e16d2326bc117'
  says: Its owner is 0x844c0031c3de569d2c5546e9bc9e16d2326bc117 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x844c0031c3de569d2c5546e9bc9e16d2326bc117'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xbfff9c38b90a28589caca2599c1d68b7989b0f3e'
  file: 'AirdropClaim.sol'
  line: 76
  has: 'require(isAirdropLive, "Airdrops not open");'
  says: 'claim reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xbfff9c38b90a28589caca2599c1d68b7989b0f3e'
  fn: 'isAirdropLive()(bool)'
  is: false
  says: 'isAirdropLive at the block: claim is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xbfff9c38b90a28589caca2599c1d68b7989b0f3e'
  file: 'AirdropClaim.sol'
  lines: [45, 46]
  has: 'function setlive(bool _isLive) external onlyOwner { isAirdropLive = _isLive;'
  says: 'the owner can turn it on with setlive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xbfff9c38b90a28589caca2599c1d68b7989b0f3e'
  fn: 'owner()(address)'
  is: '0x844c0031c3de569d2c5546e9bc9e16d2326bc117'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claim ecrecovers and requires owner()==signer (AirdropClaim.sol:84,93), no 1271 selector, transferOwnership present, owner 0x844c\u2026c117 has no code"
  claims: "553b1ba1354aafacf72056667e4849ab2c59f6ff2e6559eca95baad21d4f1978"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim is shut at the block (isAirdropLive() read; AirdropClaim.sol:76); the owner can reopen it with setlive (line 45); recovery against the signer, no 1271 selector."
  claims: "db7d34c46793b7e002eeccb558ab6ef9ddc8e89772db717b50469aa39d6613c0"
related: []
---

## What happens

AirdropVault's claim checks its owner's ECDSA signature, and at the block claim is shut: isAirdropLive is off. The owner can turn it on; then a signer that takes real code breaks claim. EIP-7702 delegations still work. Ownership can move first.

## Evidence

- [claim](https://etherscan.io/address/0xbfff9c38b90a28589caca2599c1d68b7989b0f3e#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership and setlive](https://etherscan.io/address/0xbfff9c38b90a28589caca2599c1d68b7989b0f3e#code) change the signer and reopen claim, which is shut at the block.
- The signer at the block is [0x844c…c117](https://etherscan.io/address/0x844c0031c3de569d2c5546e9bc9e16d2326bc117), an account without code.

## Reviewer notes

### Mechanism

claim (contracts/AirdropClaim/AirdropClaim.sol, line 69) recovers a signer on line 84 and tests it on line 93 against its owner (owner() returns 0x844c0031c3de569d2c5546e9bc9e16d2326bc117). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isAirdropLive() is false at the block, so claim reverts (line 76). The owner, an account without code that has sent transactions, can turn it on with setlive (line 45); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
