---
id: ev-e7e7e741-signed-shortcut-lost
format: 2
title: Everything (EV) permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit accepts only ECDSA; a holder whose account takes real code loses it but can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7e7e741c23a4767831a56a8c99f522c5ac1e7e7'
  name: EV
  code: verified
  code_url: https://etherscan.io/address/0x0e4ecde30ea6ed356597dcfb1b985a5a06bf6646#code
  proxy_of: '0x0e4ecde30ea6ed356597dcfb1b985a5a06bf6646'
  copies: 1
  upgradeable: 'no'
  admin: '0x1e3e1128f6bc2264a19d7a065982696d356879c5'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops for accounts that take real code, and that approve still works for them.
evidence_level: source
checks:
- id: recover
  source: '0x0e4ecde30ea6ed356597dcfb1b985a5a06bf6646'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.5.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 69
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the owner, then approves the owner's tokens
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x0e4ecde30ea6ed356597dcfb1b985a5a06bf6646'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.5.0/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 146
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0xe7e7e741c23a4767831a56a8c99f522c5ac1e7e7'
  fn: name()(string)
  is: Everything
  says: the proxy answers as the Everything token
  for:
  - what
- id: supply
  call: '0xe7e7e741c23a4767831a56a8c99f522c5ac1e7e7'
  fn: totalSupply()(uint256)
  is: '86226647479837817370000000000'
  says: the token has about 86.2 billion EV in holders' hands at the block
  for:
  - whose
- id: no-upgrade
  source: '0x0e4ecde30ea6ed356597dcfb1b985a5a06bf6646'
  file: src/EV.sol
  lines:
  - 111
  - 113
  has: revert UpgradeNotAuthorized();
  says: _authorizeUpgrade always reverts, so upgradeToAndCall can never change the implementation
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e7e7e741, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The Everything (EV) token proxy (verified): permit checks the signer with ECDSA only, with no
    ERC-1271 path; approve stays open. Its _authorizeUpgrade always reverts, so it cannot be upgraded (the card
    states that against the tool''s read, with the source check). A PQ-19 migration notice, INFORMATIONAL (added
    at LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover only and requires signer == owner (ERC20PermitUpgradeable.sol:64-67), approve sets msg.sender's allowance (ERC20Upgradeable.sol:143-146); EV.sol overrides neither"
  claims: "1edeb87939224ade35bd964450ecf73125832ba13a46e33375770e5773c56084"
related: []
---

## What happens

The Everything (EV) token lets a holder approve a spender with a signed permit, checked with ECDSA only. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working. The holder can still approve with a direct call, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x0e4ecde30ea6ed356597dcfb1b985a5a06bf6646#code) recovers the signer with ECDSA and requires it to equal the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x0e4ecde30ea6ed356597dcfb1b985a5a06bf6646#code) sets the caller's allowance without a signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to EV. permit (ERC20PermitUpgradeable, lines 47-70) builds the EIP-712 hash, recovers the signer with ECDSA.recover (line 64), reverts unless it equals owner (lines 65-67), then calls _approve. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (ERC20Upgradeable, lines 143-146) sets the allowance of msg.sender directly. The token is in use: name() is Everything and totalSupply is about 86.2 billion EV at the block. _authorizeUpgrade always reverts (EV.sol lines 111-113), so the permit cannot be changed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 64-67).
- Ruled out: a break with nobody migrating: permit forwards all gas to the recovery through the library; no fixed gas amount.
- Ruled out: an unused implementation: this address is the proxy users call, its name() answers Everything and its supply is non-zero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
