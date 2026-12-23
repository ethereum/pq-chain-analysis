---
id: dime-b32e1002-signed-shortcut-lost
format: 2
title: DIME holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb32e10022ffbedfe10bc818a1c7e67d9d87e0fa7'
  name: DIME
  project: paradex
  code: verified
  code_url: https://etherscan.io/address/0x515244b743dde07925d2d9e6478930528ae5e3fc#code
  proxy_of: '0x515244b743dde07925d2d9e6478930528ae5e3fc'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: impl
  storage: '0xb32e10022ffbedfe10bc818a1c7e67d9d87e0fa7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000515244b743dde07925d2d9e6478930528ae5e3fc'
  says: the proxy runs the DIME implementation 0x515244b7
  for:
  - what
- id: supply
  call: '0xb32e10022ffbedfe10bc818a1c7e67d9d87e0fa7'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token at this address has a supply of one billion DIME held by its holders
  for:
  - what
  - whose
- id: permit-body
  source: '0x515244b743dde07925d2d9e6478930528ae5e3fc'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 49
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0x515244b743dde07925d2d9e6478930528ae5e3fc'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x515244b743dde07925d2d9e6478930528ae5e3fc'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 67
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x515244b743dde07925d2d9e6478930528ae5e3fc'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 152
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: no-1271
  bytecode: '0x515244b743dde07925d2d9e6478930528ae5e3fc'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x515244b743dde07925d2d9e6478930528ae5e3fc'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: team
  source: '0x515244b743dde07925d2d9e6478930528ae5e3fc'
  file: contracts/DIME.sol
  line: 13
  has: security@paradex.foundation
  says: the verified source names the Paradex Foundation as its security contact
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b32e1002, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DIME proxy (implementation 0x515244b7, OpenZeppelin permit token): permit is ECDSA-only, no ERC-1271
    selector; direct approve still works, not paused. Breaks only if a holder moves to real code. LOW to INFORMATIONAL,
    PQ-19 migration notice. Project paradex from the security-contact line. Refuter agrees.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: permit recovers via ECDSA and requires signer==owner (ERC20PermitUpgradeable.sol:66-67), no 1271 selector in bytecode, beside signature-free approve (ERC20Upgradeable.sol:150): PQ-19 holds"
  claims: "7d924b5c40c4f6272c1515f32ad78399ba068da94252a719551d44ee9d6d4183"
related: []
---

## What happens

The DIME token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x515244b743dde07925d2d9e6478930528ae5e3fc#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x515244b743dde07925d2d9e6478930528ae5e3fc#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy whose implementation slot holds 0x515244b7 (DIME, OpenZeppelin upgradeable ERC20 with Permit, Pausable, AccessControl, UUPS). permit (ERC20PermitUpgradeable, lines 49-72) builds the EIP-712 digest, recovers the signer with ECDSA.recover on line 66 and requires it to equal owner on line 67 before _approve. approve (ERC20Upgradeable, lines 150-154) sets the caller's own allowance with no signature. No code path calls the holder's account (neither isValidSignature selector is in the implementation). Under EIP-8151 recovery returns no address for an account with real code, so its permits revert; a 7702-delegated account still recovers. Nothing is locked: transfers and approve need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's bytecode, and permit has no such branch.
- Ruled out: an unused or uninitialized proxy: totalSupply() through the proxy is 1,000,000,000 DIME (1e27 base units) and paused() is false at the block.
- Ruled out: another signed function: the only recovery in the source is permit's (line 66); the other match is a comment in EIP712Upgradeable.
- Ruled out: a break with nobody migrating: permit forwards all gas through OpenZeppelin ECDSA (no fixed gas amount), and no replay is listed for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
