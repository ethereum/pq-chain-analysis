---
id: quest-b0e20b4a-signed-shortcut-lost
format: 2
title: Quest holders whose accounts take real code lose permit, not approve
status: confirmed
severity: INFORMATIONAL
justification: Only the gasless permit stops for a holder whose account takes real code; approve by direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0e20b4a013de25741b734e66c0ac08979573a20'
  name: Quest
  code: verified
  code_url: https://etherscan.io/address/0xb0e20b4a013de25741b734e66c0ac08979573a20#code
  copies: 2
  family: 2f94549080bcafa49baf171c89b5c92b
  upgradeable: 'no'
  admin: '0x3a86447f85a8b3e49a11332bf36b4ee9884e4d88'
value:
  usd: 0
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Tell holders to use approve from their own account, not permit, once their account takes real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xb0e20b4a013de25741b734e66c0ac08979573a20'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 64
  - 65
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the token owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xb0e20b4a013de25741b734e66c0ac08979573a20'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: address owner = _msgSender();
  says: approve sets an allowance for the caller with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xb0e20b4a013de25741b734e66c0ac08979573a20'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: 100,000,000 QUEST exist
  for:
  - whose
- id: owner
  call: '0xb0e20b4a013de25741b734e66c0ac08979573a20'
  fn: owner()(address)
  is: '0x3a86447f85a8b3e49a11332bf36b4ee9884e4d88'
  says: the owner of the token contract
  for:
  - whose
- id: owner-balance
  call: '0xb0e20b4a013de25741b734e66c0ac08979573a20'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3a86447f85a8b3e49a11332bf36b4ee9884e4d88'
  is: '98000000000000000000000000'
  says: the owner key holds 98,000,000 QUEST; the rest is with other holders
  for:
  - whose
- id: no-proxy
  storage: '0xb0e20b4a013de25741b734e66c0ac08979573a20'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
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
- who: r-b0e20b4a, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: permit is ECDSA-only and approve stays open'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OpenZeppelin permit is ECDSA-only; approve sets the same allowance by a direct call: PQ-19, INFORMATIONAL."
  claims: "2eb7fc8d89bd5974cfd6a6fc31e7b22c7f8718afb852812c7d92d7425037cb77"
related: []
---

## What happens

The Quest token lets a holder approve a spender with an ECDSA-signed permit, or by calling approve directly. A holder whose account takes real code can no longer use permit; approve still works, and so does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0xb0e20b4a013de25741b734e66c0ac08979573a20#code) recovers the signer with ECDSA and requires it to be the token owner; approve takes the caller as owner.

## Reviewer notes

### Mechanism

Quest (contracts/Quest.sol) is a plain OpenZeppelin ERC20 with ERC20Burnable, Ownable and ERC20Permit. permit (ERC20Permit.sol, lines 49-68) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 64), requires it to equal owner (line 65) and calls _approve. approve (ERC20.sol, lines 136-140) sets the same allowance with msg.sender as owner. Under EIP-8151 the recovery of an address with real code returns nothing, so permit reverts for such holders, while approve from the account itself is unaffected. The owner can only change the logo URI (setLogoURI); it has no power over allowances. At the block the supply is 100,000,000 QUEST, of which the owner key holds 98,000,000.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 64-65 of ERC20Permit.sol).
- Ruled out: a fixed gas amount for the recovery: ECDSA.recover uses the precompile with all gas, so nothing breaks with nobody migrating.
- Ruled out: a proxy or upgrade path: the EIP-1967 implementation slot is empty; the code is immutable.
- Ruled out: a lock: nothing is locked; transfer, approve and transferFrom need no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
