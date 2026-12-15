---
id: baskettoken-9f53da1e-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the owner with ecrecover and the code has no 1626ba7e selector; the holder's direct
  approve remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f53da1e245207e163e71dfc45dafab2d01770d0'
  name: BasketToken
  code: verified
  code_url: https://etherscan.io/address/0x275423f55c872b53f9b0767d830f173fb11ab6c5#code
  proxy_of: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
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
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: src/BasketToken.sol
  line: 38
  has: contract BasketToken is
  says: the implementation contract is BasketToken
  for:
  - name
- id: clone
  bytecode: '0x9f53da1e245207e163e71dfc45dafab2d01770d0'
  has: 275423f55c872b53f9b0767d830f173fb11ab6c5
  says: the clone's runtime code embeds the implementation address
  for:
  - notes
- id: permith
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 49
  has: function permit(
  says: permit header
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 49
  - 72
  has: ECDSA.recover(hash, v, r, s)
  says: the whole permit function
  for:
  - notes
- id: ecr
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: dependencies/@openzeppelin-contracts-5.1.0/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer equals the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: apprp
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: permit calls _approve for the owner
  for:
  - evidence-1
- id: approve
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/ERC20Upgradeable.sol
  line: 150
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve header
  for:
  - action
  - evidence-2
  - justification
  - what
- id: appr
  source: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.1.0/token/ERC20/ERC20Upgradeable.sol
  line: 152
  has: _approve(owner, spender, value);
  says: approve calls _approve for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noerc
  bytecode: '0x275423f55c872b53f9b0767d830f173fb11ab6c5'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no 1626ba7e byte sequence
  for:
  - justification
  - what
- id: supply
  call: '0x9f53da1e245207e163e71dfc45dafab2d01770d0'
  fn: totalSupply()(uint256)
  is: 10276417118449050146114
  says: total supply reads 10276417118449050146114
  for:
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
- who: r-0x9f53da1e, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers the owner with ecrecover and the code has no 1626ba7e selector;
    the holder''s direct approve remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover->ecrecover (ERC20PermitUpgradeable.sol:66, ECDSA.sol:148), requires signer == owner (:67); approve (ERC20Upgradeable.sol:150-152) is the direct twin; noerc absent."
  claims: "3c60e7b5005fd0f4e758b5494a1273a325ea812866a38f3fb0538e6f899ba9fc"
related: []
---

## What happens

permit recovers the signer with ecrecover and requires it to equal the owner argument. The holder's own approve call also approves. Total supply reads 10276417118449050146114.

## Evidence

- [permit](https://etherscan.io/address/0x275423f55c872b53f9b0767d830f173fb11ab6c5#code) requires the recovered signer to equal the owner and then calls _approve.
- [approve](https://etherscan.io/address/0x275423f55c872b53f9b0767d830f173fb11ab6c5#code) calls _approve for the caller.

## Reviewer notes

### Mechanism

permit (permith, permit) recovers with ecrecover (ecr) and requires the result to equal the owner argument (cmp); the implementation code has no 1626ba7e byte sequence (noerc); approve (approve, appr) is the direct twin; the clone embeds the implementation address (clone).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the whole permit body (permit) has none and the selector is absent (noerc).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
