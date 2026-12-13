---
id: slp-da6a067d-signed-shortcut-lost
format: 2
title: Sivo SLP holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda6a067d9435a28549d75dd459c0016911c26e54'
  name: SLP
  project: sivo
  code: verified
  code_url: https://etherscan.io/address/0xd5e689fe68dd61735fb14cbd84a7032b57b707d9#code
  proxy_of: '0xd5e689fe68dd61735fb14cbd84a7032b57b707d9'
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
- id: no-1271
  bytecode: '0xd5e689fe68dd61735fb14cbd84a7032b57b707d9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd5e689fe68dd61735fb14cbd84a7032b57b707d9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve-fn
  selector: '0xd5e689fe68dd61735fb14cbd84a7032b57b707d9'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
- id: permit-body
  source: '0xd5e689fe68dd61735fb14cbd84a7032b57b707d9'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 47
  has: function permit(
  says: permit is defined here
  for:
  - what
- id: recover
  source: '0xd5e689fe68dd61735fb14cbd84a7032b57b707d9'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xd5e689fe68dd61735fb14cbd84a7032b57b707d9'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 65
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xd5e689fe68dd61735fb14cbd84a7032b57b707d9'
  file: npm/@openzeppelin/contracts-upgradeable@5.6.1/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xda6a067d9435a28549d75dd459c0016911c26e54'
  fn: totalSupply()(uint256)
  is: '12376204006509'
  says: 'the token has a supply held by its holders: it is in use here'
  for:
  - what
  - whose
- id: symbol
  call: '0xda6a067d9435a28549d75dd459c0016911c26e54'
  fn: symbol()(string)
  is: SLP
  says: the token's symbol is SLP
  for:
  - what
- id: team
  source: '0xd5e689fe68dd61735fb14cbd84a7032b57b707d9'
  file: project/contracts/SLP.sol
  line: 13
  has: /// @title SLP - Sivo Liquidity Provider Token
  says: the verified source names Sivo as the token's team
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-da6a067d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sivo SLP: ECDSA-only permit, direct approve stays. PQ-19 migration notice, INFORMATIONAL (was
    LOW): nothing breaks unless a holder moves its account to real code; the direct call stays. Refuter agreed;
    check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and must equal the holder (ERC20PermitUpgradeable 64-65), no ERC-1271 selector, approve sets the caller's allowance; no guard stops permit"
  claims: "fe5128b106d45a84fecd3af021c1c86db9bcabd1ba405ff2c5663aa2a19beeb7"
related: []
---

## What happens

The Sivo SLP token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd5e689fe68dd61735fb14cbd84a7032b57b707d9#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xd5e689fe68dd61735fb14cbd84a7032b57b707d9#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy runs SLP (EIP-1967, UUPS, upgrades restricted through an AccessManager). permit (ERC20PermitUpgradeable, lines 47-70) builds the EIP-712 digest, recovers the signer with ECDSA.recover (line 64) and requires it to equal the owner (line 65) before setting the allowance. approve (ERC20Upgradeable, lines 143-147) sets the caller's own allowance. Nothing asks the holder's account: neither isValidSignature selector is in the implementation's code. Under EIP-8151 the recovery returns no address for an account with real code, so its permits are refused; a delegated account still recovers. The recovery forwards all gas, so no fixed gas amount breaks.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code, and permit has no such branch.
- Ruled out: another signed function: no other function in the source recovers a signature.
- Ruled out: an unused address: totalSupply() at this proxy is 12,376,204,006,509 base units (6 decimals) and paused() is false at the block.
- Ruled out: a pause that blocks approve: pausing affects only transfers, mints and burns (_update), not approve or permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
