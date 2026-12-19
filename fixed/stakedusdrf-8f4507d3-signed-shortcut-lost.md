---
id: stakedusdrf-8f4507d3-signed-shortcut-lost
format: 2
title: sUSDrf holders must approve directly before their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only the off-chain permit signature is lost; approve stays open to the holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f4507d315acf966fe21f9f4fee4f7e1a6d4c400'
  name: StakedUSDrf
  code: verified
  code_url: https://etherscan.io/address/0x66eb66a2666a2d75c1edc2acc822d1d602d2b622#code
  proxy_of: '0x66eb66a2666a2d75c1edc2acc822d1d602d2b622'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, before moving the account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0x8f4507d315acf966fe21f9f4fee4f7e1a6d4c400'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000066eb66a2666a2d75c1edc2acc822d1d602d2b622'
  says: the address runs the StakedUSDrf implementation
  for:
  - what
- id: permit-ecdsa
  source: '0x66eb66a2666a2d75c1edc2acc822d1d602d2b622'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA only and compares it with the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  source: '0x66eb66a2666a2d75c1edc2acc822d1d602d2b622'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  line: 143
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: the holder can set an allowance with a direct approve call
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  pattern: PQ-19
reviews:
- who: r-8f4507d3, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; the live proxy of a removed bare implementation.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit uses ECDSA.recover only (ERC20PermitUpgradeable.sol:64), no ERC-1271 anywhere in source; approve (ERC20Upgradeable.sol:143) stays direct, matching PQ-19."
  claims: "5fb8bfaaa56e30755e95b2f605508b8d2f70e303f370995c4bd1ff1d7fe7fbde"
related: []
---

## What happens

sUSDrf is a staking token whose permit accepts a holder's ECDSA signature to set an allowance. A holder whose account takes real code can no longer sign permits; an EIP-7702 delegation keeps working. The holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x66eb66a2666a2d75c1edc2acc822d1d602d2b622#code) recovers the signer with ECDSA and never asks the owner's account through ERC-1271.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation slot names StakedUSDrf (OpenZeppelin upgradeable 5.x ERC20PermitUpgradeable). permit (lines 47-69) builds the EIP-712 hash, calls ECDSA.recover and requires the result to equal owner; there is no ERC-1271 branch. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. ERC20Upgradeable.approve (line 143) lets the owner set the allowance by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for owners with real code: permit has none (lines 47-69).
- Ruled out: A pause on approve: only _update is guarded by whenNotPaused in this token; paused() is false at the block.
- Ruled out: The earlier row was the bare implementation; this is the proxy in use, with a supply of its own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-11: second sighting (#1386), filed as the linked-library entry contract-fdaa1124, now removed as a duplicate: at block 26,590,000 the implementation slot names 0xacac54e4, installed at block 26,507,791 (Upgraded log), and its permit reaches the linked library 0xfdaa1124 (TokenAuthorizationLib, verified), whose validatePermit recovers with ECDSA only; approve stays dispatched. The card's facts stay pinned to its own block.
