---
id: erc20gearsupply-23cc14f8-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the owner with ecrecover and no ERC-1271 selector; the holder's direct approve call
  remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23cc14f8d2df19594aab628320b6a0b4faa2b270'
  name: ERC20GearSupply
  code: verified
  code_url: https://etherscan.io/address/0x23cc14f8d2df19594aab628320b6a0b4faa2b270#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa301086bd258a3cc2a73c77033da40a53c065451'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Ask holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: cname
  source: '0x23cc14f8d2df19594aab628320b6a0b4faa2b270'
  file: src/erc20/managed/ERC20GearSupply.sol
  line: 11
  has: contract ERC20GearSupply is
  says: the contract is ERC20GearSupply
  for:
  - name
- id: permith
  source: '0x23cc14f8d2df19594aab628320b6a0b4faa2b270'
  file: dependencies/@openzeppelin-contracts-5.7.0/token/ERC20/extensions/ERC20Permit.sol
  line: 42
  has: function permit(
  says: permit header
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x23cc14f8d2df19594aab628320b6a0b4faa2b270'
  file: dependencies/@openzeppelin-contracts-5.7.0/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 42
  - 65
  has: ECDSA.recover(hash, v, r, s)
  says: the whole permit function
  for:
  - notes
- id: rec
  source: '0x23cc14f8d2df19594aab628320b6a0b4faa2b270'
  file: dependencies/@openzeppelin-contracts-5.7.0/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers with the ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: lib
  source: '0x23cc14f8d2df19594aab628320b6a0b4faa2b270'
  file: dependencies/@openzeppelin-contracts-5.7.0/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x23cc14f8d2df19594aab628320b6a0b4faa2b270'
  file: dependencies/@openzeppelin-contracts-5.7.0/token/ERC20/extensions/ERC20Permit.sol
  line: 60
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer equals the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: apprp
  source: '0x23cc14f8d2df19594aab628320b6a0b4faa2b270'
  file: dependencies/@openzeppelin-contracts-5.7.0/token/ERC20/extensions/ERC20Permit.sol
  line: 64
  has: _approve(owner, spender, value);
  says: permit calls _approve for the owner
  for:
  - evidence-1
- id: approve
  source: '0x23cc14f8d2df19594aab628320b6a0b4faa2b270'
  file: dependencies/@openzeppelin-contracts-5.7.0/token/ERC20/ERC20.sol
  line: 120
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve header
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msgs
  source: '0x23cc14f8d2df19594aab628320b6a0b4faa2b270'
  file: dependencies/@openzeppelin-contracts-5.7.0/token/ERC20/ERC20.sol
  line: 121
  has: address owner = _msgSender();
  says: approve takes the caller as owner
  for:
  - evidence-2
- id: appr
  source: '0x23cc14f8d2df19594aab628320b6a0b4faa2b270'
  file: dependencies/@openzeppelin-contracts-5.7.0/token/ERC20/ERC20.sol
  line: 122
  has: _approve(owner, spender, value);
  says: approve calls _approve for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noerc
  bytecode: '0x23cc14f8d2df19594aab628320b6a0b4faa2b270'
  has: 1626ba7e
  absent: true
  says: the runtime code has no 1626ba7e byte sequence
  for:
  - justification
  - what
- id: supply
  call: '0x23cc14f8d2df19594aab628320b6a0b4faa2b270'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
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
- who: r-0x23cc14f8, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers the owner with ecrecover and no ERC-1271 selector; the holder''s
    direct approve call remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover->ecrecover (ECDSA.sol:190), requires signer == owner (ERC20Permit.sol:60); approve (ERC20.sol:120-122) is the direct twin; no 1626ba7e; supply 0"
  claims: "fbd5f202470075cd0fc7b72b13fa790e6be26c2f68002430b1d390d5c2c58d7a"
related: []
---

## What happens

permit recovers the signer with ecrecover and requires it to equal the owner argument. The holder's own approve call also approves. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x23cc14f8d2df19594aab628320b6a0b4faa2b270#code) requires the ecrecover result to equal the owner and then calls _approve.
- [approve](https://etherscan.io/address/0x23cc14f8d2df19594aab628320b6a0b4faa2b270#code) calls _approve for the caller.

## Reviewer notes

### Mechanism

permit (permith, permit) recovers with ECDSA.recover (rec), which calls ecrecover (lib), and requires the result to equal the owner argument (cmp); the code has no 1626ba7e selector (noerc); approve (approve, msgs, appr) is the direct twin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the whole permit body (permit) has none and the selector is absent (noerc).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
