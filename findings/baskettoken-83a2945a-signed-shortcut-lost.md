---
id: baskettoken-83a2945a-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the owner with ECDSA and no ERC-1271 selector; the holder's direct approve call remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x83a2945af2ae315b12504c375141068a656e30d8'
  name: BasketToken
  code: verified
  code_url: https://etherscan.io/address/0x186688a6e39be68d1840f553c7d1ac2fca3a2195#code
  proxy_of: '0x186688a6e39be68d1840f553c7d1ac2fca3a2195'
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Ask holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: cname
  source: '0x186688a6e39be68d1840f553c7d1ac2fca3a2195'
  file: src/BasketToken.sol
  has: contract BasketToken is
  says: the implementation is BasketToken
  line: 39
  for:
  - name
- id: permit
  source: '0x186688a6e39be68d1840f553c7d1ac2fca3a2195'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: function permit(
  says: the whole permit function
  lines:
  - 49
  - 72
  for:
  - notes
- id: permith
  source: '0x186688a6e39be68d1840f553c7d1ac2fca3a2195'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: function permit(
  says: permit header
  line: 49
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig
  source: '0x186688a6e39be68d1840f553c7d1ac2fca3a2195'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: ECDSA.recover(hash, v, r, s)
  says: permit recovers with ECDSA.recover
  line: 66
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x186688a6e39be68d1840f553c7d1ac2fca3a2195'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer equals the owner
  line: 67
  for:
  - evidence-1
  - justification
  - what
- id: apprp
  source: '0x186688a6e39be68d1840f553c7d1ac2fca3a2195'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: _approve(owner, spender, value);
  says: permit calls _approve for the owner
  line: 71
  for:
  - evidence-1
- id: approve
  source: '0x186688a6e39be68d1840f553c7d1ac2fca3a2195'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/ERC20Upgradeable.sol
  has: function approve(address spender, uint256 value)
  says: approve header
  line: 150
  for:
  - action
  - evidence-2
  - justification
  - what
- id: appr
  source: '0x186688a6e39be68d1840f553c7d1ac2fca3a2195'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/ERC20Upgradeable.sol
  has: _approve(owner, spender, value);
  says: approve calls _approve for the caller
  line: 152
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noerc
  bytecode: '0x186688a6e39be68d1840f553c7d1ac2fca3a2195'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no 1626ba7e byte sequence
  for:
  - justification
  - what
- id: clone
  bytecode: '0x83a2945af2ae315b12504c375141068a656e30d8'
  has: 186688a6e39be68d1840f553c7d1ac2fca3a2195
  says: the runner's runtime code embeds the implementation address
  for:
  - notes
- id: supply
  call: '0x83a2945af2ae315b12504c375141068a656e30d8'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply through the runner reads 0
  for:
  - what
- id: ecr
  source: '0x186688a6e39be68d1840f553c7d1ac2fca3a2195'
  file: dependencies/@openzeppelin-contracts-5.1.0/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library function behind ECDSA.recover calls ecrecover
  for:
  - evidence-1
  - what
- id: rech
  source: '0x186688a6e39be68d1840f553c7d1ac2fca3a2195'
  file: dependencies/@openzeppelin-contracts-5.1.0/utils/cryptography/ECDSA.sol
  line: 160
  has: function recover(bytes32 hash, uint8 v, bytes32 r, bytes32 s)
  says: recover with v, r, s header
  for:
  - evidence-1
  - what
- id: recb
  source: '0x186688a6e39be68d1840f553c7d1ac2fca3a2195'
  file: dependencies/@openzeppelin-contracts-5.1.0/utils/cryptography/ECDSA.sol
  line: 161
  has: tryRecover(hash, v, r, s);
  says: recover calls tryRecover, which holds the ecrecover call
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x83a2945a, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers the owner with ECDSA and no ERC-1271 selector; the holder''s
    direct approve call remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit lines 49-72 (ERC20PermitUpgradeable.sol) recover via ECDSA to ecrecover (ECDSA.sol:148) and require signer==owner; no 1626ba7e in code; approve (ERC20Upgradeable.sol:150) is the direct twin"
  claims: "2350d079829666c08f1961116b36b26be278e60826e67a7e41966ea27895f77a"
related: []
---

## What happens

permit recovers the signer with ECDSA and requires it to equal the owner argument. The holder's own approve call also approves. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x186688a6e39be68d1840f553c7d1ac2fca3a2195#code) requires the recovered signer to equal the owner and then calls _approve.
- [approve](https://etherscan.io/address/0x186688a6e39be68d1840f553c7d1ac2fca3a2195#code) calls _approve for the caller.

## Reviewer notes

### Mechanism

permit (permith) recovers with ECDSA.recover (sig, rech), which reaches ecrecover (recb, ecr) and requires the result to equal the owner argument (cmp); the implementation's code has no 1626ba7e selector (noerc); approve (approve, appr) is the direct twin. The runner embeds the implementation address (clone).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the whole permit body (permit) has none and the selector is absent (noerc).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
