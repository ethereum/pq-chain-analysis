---
id: l1token-1e45b640-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the owner with ECDSA and has no ERC-1271 selector; the holder's direct approve call
  remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e45b6408c370dfd2a6f27d9a0980034a88b3d7f'
  name: L1Token
  code: verified
  code_url: https://etherscan.io/address/0x18fd967ed6ea671c4fba89438116eff92e3d0fcc#code
  proxy_of: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3f1e5a0376085b35aba976bc16fc6819bd264e28'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Ask holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: cname
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: src/L1Token.sol
  has: contract L1Token is
  says: the implementation's contract is L1Token
  line: 30
  for:
  - name
- id: permit
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: ECDSA.recover(
  says: the whole permit function
  lines:
  - 47
  - 70
  for:
  - what
- id: permith
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: function permit(
  says: permit header
  line: 47
  for:
  - action
  - evidence-1
  - justification
- id: sig
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers with ECDSA
  line: 64
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's recover calls ecrecover
  line: 190
  for:
  - what
- id: cmp
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: if (signer != owner) {
  says: permit reverts unless the recovered address equals the owner argument
  line: 65
  for:
  - evidence-1
  - justification
  - what
- id: apprp
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: _approve(owner, spender, value);
  says: permit calls _approve for the owner
  line: 69
  for:
  - evidence-1
- id: approveh
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: direct approve header
  line: 143
  for:
  - action
  - evidence-2
  - justification
  - what
- id: appr
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  has: _approve(owner, spender, value);
  says: approve calls _approve for the caller
  line: 145
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noerc
  bytecode: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no 1626ba7e byte sequence
  for:
  - justification
  - what
- id: supply
  call: '0x1e45b6408c370dfd2a6f27d9a0980034a88b3d7f'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000
  says: total supply reads 100000000000000000000000000 through the proxy
  for:
  - what
- id: slot
  storage: '0x1e45b6408c370dfd2a6f27d9a0980034a88b3d7f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000018fd967ed6ea671c4fba89438116eff92e3d0fcc'
  says: the EIP-1967 implementation slot holds the implementation
  for:
  - proxy_of
- id: owner
  call: '0x1e45b6408c370dfd2a6f27d9a0980034a88b3d7f'
  fn: owner()(address)
  is: '0x3F1e5A0376085B35aBA976bC16fc6819bd264E28'
  says: owner() reads this address through the proxy
  for:
  - admin
  - upgradeable
- id: upg
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: src/L1Token.sol
  has: function _authorizeUpgrade(
  says: upgrade authorisation header
  lines:
  - 96
  - 98
  for:
  - upgradeable
- id: l1h
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: src/L1Token.sol
  line: 182
  has: function approve(
  says: 'L1Token overrides approve: header'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: l1a
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: src/L1Token.sol
  line: 186
  has: return super.approve(spender_, amount_);
  says: L1Token.approve calls the base approve
  for:
  - action
  - evidence-2
  - justification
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
- who: r-0x1e45b640, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers the owner with ECDSA and has no ERC-1271 selector; the holder''s
    direct approve call remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover/ecrecover (ERC20PermitUpgradeable.sol:64, ECDSA.sol:190), requires signer==owner (65); no 1626ba7e in code; ungated approve override (L1Token.sol:182-186) remains."
  claims: "316f731064a4ca62f28bdbbfe478c39ca7c814a75f18e4fa3ce33fc0d4617eaa"
related: []
---

## What happens

permit recovers the signer with ECDSA and requires it to equal the owner argument. The holder's own approve call also approves. Total supply reads 100000000000000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x18fd967ed6ea671c4fba89438116eff92e3d0fcc#code) requires the recovered address to equal the owner and then calls _approve.
- [approve](https://etherscan.io/address/0x18fd967ed6ea671c4fba89438116eff92e3d0fcc#code) calls _approve for the caller.

## Reviewer notes

### Mechanism

permit (permit, permith) recovers with ECDSA (sig, ecr) and requires the result to equal the owner argument (cmp), then approves (apprp); the implementation code has no 1626ba7e selector (noerc); approve (l1h, l1a, approveh, appr) is the direct twin. The proxy holds the implementation in its slot (slot).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the whole permit body (permit) has none and the selector is absent (noerc).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
