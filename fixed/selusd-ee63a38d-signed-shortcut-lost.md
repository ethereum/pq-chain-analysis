---
id: selusd-ee63a38d-signed-shortcut-lost
format: 2
title: Elara staging sElUSD holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder whose account takes real code; approve by direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee63a38dc2aae5774d8e0036fab6debb7005d2b4'
  name: sElUSD
  project: elara-finance
  code: verified
  code_url: https://etherscan.io/address/0x32373ff1b1994d7a4a79cd3bfed61f15e0bafe15#code
  proxy_of: '0x32373ff1b1994d7a4a79cd3bfed61f15e0bafe15'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve by direct call, not permit, once their accounts take real code; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: permit
  source: '0x32373ff1b1994d7a4a79cd3bfed61f15e0bafe15'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: ecdsa
  source: '0x32373ff1b1994d7a4a79cd3bfed61f15e0bafe15'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - action
  - evidence-1
  - what
- id: approve
  source: '0x32373ff1b1994d7a4a79cd3bfed61f15e0bafe15'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 147
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x32373ff1b1994d7a4a79cd3bfed61f15e0bafe15'
  file: contracts/token/sElUSD.sol
  line: 21
  has: security@elara.finance
  says: the verified source names Elara Finance as its team
  for:
  - project
  - what
- id: proxy
  storage: '0xee63a38dc2aae5774d8e0036fab6debb7005d2b4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x32373ff1b1994d7a4a79cd3bfed61f15e0bafe15'
  says: the proxy runs the sElUSD implementation
  for:
  - what
- id: name
  call: '0xee63a38dc2aae5774d8e0036fab6debb7005d2b4'
  fn: name()(string)
  is: Staked Elara Staging USD
  says: the token is Elara's staging staked USD token
  for:
  - what
- id: supply
  call: '0xee63a38dc2aae5774d8e0036fab6debb7005d2b4'
  fn: totalSupply()(uint256)
  is: '354288693750000000'
  says: 0.354 tokens are issued to holders
  for:
  - what
  - whose
- id: paused
  call: '0xee63a38dc2aae5774d8e0036fab6debb7005d2b4'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ee63a38d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: sElUSD staging: ECDSA-only permit, direct approve stays. PQ-19 migration notice, INFORMATIONAL
    (was LOW): nothing breaks unless a holder moves its account to real code; the direct call stays. Refuter agreed;
    check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the owner, no ERC-1271 branch, approve is direct; the card states the token is unpaused with 0.35 out"
  claims: "af34e840e86a9aac2cb441acf2ba377f75a3eee039898990996ce78c8585a788"
related: []
---

## What happens

This is the staging copy of Elara's staked USD token, an upgradeable ERC-20, not paused, with 0.35 tokens out. Its permit sets an allowance when the holder signs with ECDSA. A holder whose account takes real code loses permit but can still approve by direct call; an EIP-7702 delegation keeps permit.

## Evidence

- [permit](https://etherscan.io/address/0x32373ff1b1994d7a4a79cd3bfed61f15e0bafe15#code) recovers the signer with ECDSA, requires it to be the owner, then sets the allowance.
- [approve](https://etherscan.io/address/0x32373ff1b1994d7a4a79cd3bfed61f15e0bafe15#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy whose implementation is sElUSD (UUPS, upgrades gated by an AccessManager). sElUSD inherits ERC20PermitUpgradeable: permit (lines 47-70) checks the deadline, builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSA.recover (which calls ecrecover, ECDSA.sol line 148), reverts unless it equals owner, then calls _approve. There is no ERC-1271 branch. ERC20Upgradeable.approve (lines 143-147) calls _approve for msg.sender with no signature, so the same allowance stays reachable by a direct call. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner only. The recovery forwards all gas, so no fixed gas amount breaks it by itself. At the block the token is named Staked Elara Staging USD, is not paused, and has a total supply of 0.354 tokens; the proxy holds no ETH or priced tokens.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20PermitUpgradeable lines 64-69), so a migrated owner cannot use permit at all.
- Ruled out: a closed path: paused() is false and the supply is not zero at the block, so permit is live.
- Ruled out: an unused implementation: this address is the initialized proxy (name and supply read through it), not the implementation.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas.
- Ruled out: a signature another party already holds and acts on later: a permit takes effect in the same call, and the holder can revoke the allowance by approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
