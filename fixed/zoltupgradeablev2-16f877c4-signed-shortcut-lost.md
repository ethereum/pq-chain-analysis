---
id: zoltupgradeablev2-16f877c4-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit recovers the owner with ECDSA and no ERC-1271 selector; the holder's direct approve call remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16f877c44879be0a71d7caf804dfab4fecfb57ac'
  name: ZolTUpgradeableV2
  code: verified
  code_url: https://etherscan.io/address/0xa038d15d66d5a9ed941152553e76a06e1d1ebef3#code
  proxy_of: '0xa038d15d66d5a9ed941152553e76a06e1d1ebef3'
  copies: 2
  family: e87a1a0a5145be7de6c1be5f18a46481
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Ask holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: cname
  source: '0xa038d15d66d5a9ed941152553e76a06e1d1ebef3'
  file: contracts/ethereum/ZolTUpgradeableV2.sol
  line: 31
  has: contract ZolTUpgradeableV2 is
  says: the contract is ZolTUpgradeableV2
  for:
  - name
- id: slot
  storage: '0x16f877c44879be0a71d7caf804dfab4fecfb57ac'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a038d15d66d5a9ed941152553e76a06e1d1ebef3'
  says: the proxy holds the implementation address in its EIP-1967 slot
  for:
  - proxy_of
- id: permit
  source: '0xa038d15d66d5a9ed941152553e76a06e1d1ebef3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 49
  - 72
  has: function permit(
  says: the whole permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig
  source: '0xa038d15d66d5a9ed941152553e76a06e1d1ebef3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers with ECDSA
  for:
  - evidence-1
  - what
- id: apprp
  source: '0xa038d15d66d5a9ed941152553e76a06e1d1ebef3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: _approve(owner, spender, value);
  says: permit calls _approve for the owner
  for:
  - evidence-1
- id: approve
  source: '0xa038d15d66d5a9ed941152553e76a06e1d1ebef3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 155
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve header
  for:
  - action
  - evidence-2
  - justification
  - what
- id: appr
  source: '0xa038d15d66d5a9ed941152553e76a06e1d1ebef3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  line: 157
  has: _approve(owner, spender, value);
  says: approve calls _approve for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noerc
  bytecode: '0xa038d15d66d5a9ed941152553e76a06e1d1ebef3'
  has: 1626ba7e
  absent: true
  says: the implementation runtime code has no 1626ba7e byte sequence
  for:
  - justification
  - what
- id: supply
  call: '0x16f877c44879be0a71d7caf804dfab4fecfb57ac'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: cmp
  source: '0xa038d15d66d5a9ed941152553e76a06e1d1ebef3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 67
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer equals owner
  for:
  - evidence-1
  - what
- id: ecr
  source: '0xa038d15d66d5a9ed941152553e76a06e1d1ebef3'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the library's recover uses ecrecover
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
- who: r-0x16f877c4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers the owner with ECDSA and no ERC-1271 selector; the holder''s
    direct approve call remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol 49-72) uses ECDSA.recover->ecrecover, reverts unless signer==owner (line 67), no 1626ba7e; approve (line 155-157) is the direct twin; supply 0 read."
  claims: "bc4fc57d67ef4b0021ca6301c0acd791530385b118afc20f6d9f04199aee7014"
related: []
---

## What happens

permit recovers the signer with ECDSA and approves if it equals the owner argument. The holder's own approve call also approves. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0xa038d15d66d5a9ed941152553e76a06e1d1ebef3#code) compares the ECDSA result with the owner and then calls _approve.
- [approve](https://etherscan.io/address/0xa038d15d66d5a9ed941152553e76a06e1d1ebef3#code) calls _approve for the caller.

## Reviewer notes

### Mechanism

permit (check permit) recovers with ECDSA (sig) and the code has no 1626ba7e selector (noerc); approve (approve, appr) is the direct twin; the proxy runs the implementation (slot).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: the whole permit body (permit) has none and the selector is absent (noerc).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
