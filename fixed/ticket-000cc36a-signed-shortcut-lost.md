---
id: ticket-000cc36a-signed-shortcut-lost
format: 2
title: Ticket permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; the holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000cc36a7e83d410a6663d9b0ddbce927579e5d4'
  name: Ticket
  code: verified
  code_url: https://etherscan.io/address/0xcb5e4e37e46e78d172721536c9855cb503984876#code
  proxy_of: '0xcb5e4e37e46e78d172721536c9855cb503984876'
  copies: 37
  family: 7128e50f418dbbd69275c3c5e3dda83f
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: clone
  code: '0x000cc36a7e83d410a6663d9b0ddbce927579e5d4'
  is: contract
  bytes: 45
  says: the address holds a 45-byte clone
  for:
  - what
- id: impl
  bytecode: '0x000cc36a7e83d410a6663d9b0ddbce927579e5d4'
  has: cb5e4e37e46e78d172721536c9855cb503984876
  says: the clone forwards to the implementation whose source is read
  for:
  - what
- id: permit
  source: '0xcb5e4e37e46e78d172721536c9855cb503984876'
  file: '@openzeppelin/contracts-upgradeable/drafts/ERC20PermitUpgradeable.sol'
  lines:
  - 48
  - 69
  has: require(signer == owner
  says: permit requires the recovered signer to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xcb5e4e37e46e78d172721536c9855cb503984876'
  file: '@openzeppelin/contracts-upgradeable/cryptography/ECDSAUpgradeable.sol'
  line: 67
  has: ecrecover(hash, v, r, s)
  says: the signer comes from ecrecover
  for:
  - evidence-1
  - what
- id: approve
  source: '0xcb5e4e37e46e78d172721536c9855cb503984876'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 140
  - 141
  has: _approve(_msgSender(), spender, amount)
  says: the holder can approve by a direct call
  for:
  - justification
  - what
- id: supply
  call: '0x000cc36a7e83d410a6663d9b0ddbce927579e5d4'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is zero at the block
  for:
  - what
- id: deadline
  source: '0xcb5e4e37e46e78d172721536c9855cb503984876'
  file: '@openzeppelin/contracts-upgradeable/drafts/ERC20PermitUpgradeable.sol'
  line: 50
  has: require(block.timestamp <= deadline
  says: permit requires the deadline not passed
  for:
  - evidence-1
- id: nomod
  source: '0xcb5e4e37e46e78d172721536c9855cb503984876'
  file: '@openzeppelin/contracts-upgradeable/drafts/ERC20PermitUpgradeable.sol'
  line: 48
  has: public virtual override {
  says: permit carries no modifier
  for:
  - evidence-1
- id: approveint
  source: '0xcb5e4e37e46e78d172721536c9855cb503984876'
  file: '@openzeppelin/contracts-upgradeable/drafts/ERC20PermitUpgradeable.sol'
  line: 69
  has: _approve(owner, spender, value)
  says: permit sets the allowance for the spender
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-000cc36a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): a clone of the Ticket code: permit accepts only an
    ecrecover match with the owner, so an owner whose account takes real code loses the signed path while a direct
    approve still works; total supply is 0 at the block (no tokens exist).'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:48-69) recovers via ECDSA.recover (ecrecover, line 67), requires signer == owner, no 1271 branch or guard; approve (ERC20Upgradeable.sol:140) remains; supply 0."
  claims: "6ec7fdbf1696c82b69e6d226e2643037a5e15adef357abfdbfc951c5f49e4f61"
related: []
---

## What happens

This clone runs Ticket code with an ERC-2612 permit that approves a spender when the recovered signer equals the named owner. An owner whose account takes real code can no longer sign a permit, and approve still works. At the block its total supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0xcb5e4e37e46e78d172721536c9855cb503984876#code) requires the deadline not passed and the recovered signer to equal the owner and no modifier on the function.

## Reviewer notes

### Mechanism

clone: forwards calls to the implementation; permit: requires signer == owner after a recovery; recover: ecrecover in the library; approveint: sets the allowance; approve: direct path by the holder; supply: zero at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 37 addresses run this code.
- Ruled out: Permit's signature has no modifier (nomod check) and its body requires the deadline (deadline check) and the signer (permit check) before setting the allowance (approveint check), so the signed path is open; total supply is zero at the block (supply check).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
