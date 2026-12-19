---
id: l1token-5c63e61c-signed-shortcut-lost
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
  address: '0x5c63e61c5e110f1cae6addb4f51022b7674f62b0'
  name: L1Token
  code: verified
  code_url: https://etherscan.io/address/0x18fd967ed6ea671c4fba89438116eff92e3d0fcc#code
  proxy_of: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x1726cf86da996bc4b2f393e713f6f8ef83f2e4f6'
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
  says: the implementation's contract is L1Token
  has: contract L1Token is
  line: 30
  for:
  - name
- id: implslot
  storage: '0x5c63e61c5e110f1cae6addb4f51022b7674f62b0'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000018fd967ed6ea671c4fba89438116eff92e3d0fcc'
  says: the EIP-1967 implementation slot holds the implementation address
  for:
  - proxy_of
- id: permit
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: the whole permit function body
  has: function permit(
  lines:
  - 47
  - 70
  for:
  - what
- id: permith
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit header
  has: function permit(
  line: 47
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit recovers the signer with ECDSA
  has: address signer = ECDSA.recover(hash, v, r, s);
  line: 64
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit reverts unless the recovered signer equals the owner argument
  has: if (signer != owner) {
  line: 65
  for:
  - evidence-1
  - justification
  - what
- id: apprp
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  says: permit calls _approve for the owner
  has: _approve(owner, spender, value);
  line: 69
  for:
  - evidence-1
  - what
- id: approveh
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  says: approve header
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  line: 143
  for:
  - action
  - evidence-2
  - justification
  - what
- id: appr
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  says: approve calls _approve for the caller's own address
  has: _approve(owner, spender, value);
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
  call: '0x5c63e61c5e110f1cae6addb4f51022b7674f62b0'
  fn: totalSupply()(uint256)
  is: 100000000000000000000
  says: total supply reads 100000000000000000000 through this address
  for:
  - what
- id: l1appr
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: src/L1Token.sol
  line: 182
  has: function approve(
  says: the contract's own approve header
  for:
  - action
  - evidence-2
  - justification
  - what
- id: l1act
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: src/L1Token.sol
  line: 186
  has: return super.approve(spender_, amount_);
  says: the contract's approve calls the base approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecr
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's tryRecover calls ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: msgs
  source: '0x18fd967ed6ea671c4fba89438116eff92e3d0fcc'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 144
  has: address owner = _msgSender();
  says: the base approve takes the caller as owner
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
- who: r-0x5c63e61c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers the owner with ECDSA and no ERC-1271 selector; the holder''s
    direct approve call remains.; the refuter was agree, with no objections. The wording the refuter or reviewer
    remarked on was fixed by the author after that answer and the reviewer accepts it later, so no new refuter was
    run.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover/ecrecover (ECDSA.sol:190), requires signer == owner (permit:65); no 1626ba7e in implementation; L1Token.approve (src/L1Token.sol:182-186) calls base approve with _msgSender (144)."
  claims: "6dc074638c613fc2356b93fcd994f8beeabad228f5ce8aa8ae7c98a6244d70eb"
related: []
---

## What happens

permit recovers the signer with ECDSA, requires it to equal the owner argument, then calls _approve. The holder's own call to the contract's approve also approves. Total supply reads 100000000000000000000.

## Evidence

- [permit](https://etherscan.io/address/0x18fd967ed6ea671c4fba89438116eff92e3d0fcc#code) requires the ECDSA recovery result to equal the owner and then calls _approve.
- [approve](https://etherscan.io/address/0x18fd967ed6ea671c4fba89438116eff92e3d0fcc#code) in the contract calls the base approve, which calls _approve for the caller.

## Reviewer notes

### Mechanism

permit (permith, permit) recovers with ECDSA (sig; the library calls ecrecover: ecr) and requires the result to equal the owner argument (cmp); the implementation code has no 1626ba7e selector (noerc); the contract's approve (l1appr, l1act) calls the base approve (approveh, msgs, appr), the direct twin; the implementation address is read from the EIP-1967 slot of this address (implslot).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the whole permit body (permit) has none and the selector is absent (noerc).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
