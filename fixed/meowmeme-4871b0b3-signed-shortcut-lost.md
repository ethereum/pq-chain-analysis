---
id: meowmeme-4871b0b3-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers the owner with ecrecover and has no ERC-1271 selector; the holder's direct approve
  call remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4871b0b3db133de4da63c861b48b27797f461715'
  name: MeowMeme
  code: verified
  code_url: https://etherscan.io/address/0x2b6c0e9c25098fc81f996027272be55ef04fdbda#code
  proxy_of: '0x2b6c0e9c25098fc81f996027272be55ef04fdbda'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcf967a708ffa3e0b4d285f29e1ba8852f7ed8382'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Ask holders whose accounts will take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: cname
  source: '0x2b6c0e9c25098fc81f996027272be55ef04fdbda'
  file: src/token/MeowMeme.sol
  has: contract MeowMeme is
  says: the contract is MeowMeme
  line: 11
  for:
  - name
- id: permith
  source: '0x2b6c0e9c25098fc81f996027272be55ef04fdbda'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: function permit(
  says: permit header
  line: 49
  for:
  - action
  - evidence-1
  - justification
- id: permit
  source: '0x2b6c0e9c25098fc81f996027272be55ef04fdbda'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: function permit(
  says: the whole permit function
  lines:
  - 49
  - 72
  for:
  - what
- id: ecr
  source: '0x2b6c0e9c25098fc81f996027272be55ef04fdbda'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery library recovers with ecrecover
  line: 142
  for:
  - justification
  - what
- id: rec
  source: '0x2b6c0e9c25098fc81f996027272be55ef04fdbda'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit calls the ECDSA recovery
  line: 66
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x2b6c0e9c25098fc81f996027272be55ef04fdbda'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: if (signer != owner) {
  says: permit refuses when the recovered address differs from the owner argument
  line: 67
  for:
  - evidence-1
  - justification
  - what
- id: apprp
  source: '0x2b6c0e9c25098fc81f996027272be55ef04fdbda'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: _approve(owner, spender, value);
  says: permit calls _approve for the owner
  line: 71
  for:
  - evidence-1
- id: approve
  source: '0x2b6c0e9c25098fc81f996027272be55ef04fdbda'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve header
  line: 155
  for:
  - action
  - evidence-2
  - justification
  - what
- id: own
  source: '0x2b6c0e9c25098fc81f996027272be55ef04fdbda'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  has: address owner = _msgSender();
  says: approve takes the caller as owner
  line: 156
  for:
  - evidence-2
  - what
- id: appr
  source: '0x2b6c0e9c25098fc81f996027272be55ef04fdbda'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  has: _approve(owner, spender, value);
  says: approve calls _approve for the caller
  line: 157
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noerc
  bytecode: '0x2b6c0e9c25098fc81f996027272be55ef04fdbda'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no 1626ba7e byte sequence
  for:
  - justification
  - what
- id: slot
  storage: '0x4871b0b3db133de4da63c861b48b27797f461715'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002b6c0e9c25098fc81f996027272be55ef04fdbda'
  says: the proxy's implementation slot holds the implementation address
  for:
  - notes
- id: supply
  call: '0x4871b0b3db133de4da63c861b48b27797f461715'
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
- who: r-0x4871b0b3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers the owner with ecrecover and has no ERC-1271 selector; the
    holder''s direct approve call remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover/ecrecover (ERC20PermitUpgradeable.sol:66, ECDSA.sol:142), compares with owner (:67), no 1626ba7e; direct approve (ERC20Upgradeable.sol:155-157) is not overridden."
  claims: "891d17a0bb0b567ed2e7f0b98960ab8f56f836fcad8a3d4da4df377996a53b22"
related: []
---

## What happens

permit recovers the signer with ecrecover and refuses unless it equals the owner argument. The holder's own approve call also approves. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x2b6c0e9c25098fc81f996027272be55ef04fdbda#code) compares the ecrecover result with the owner and then calls _approve.
- [approve](https://etherscan.io/address/0x2b6c0e9c25098fc81f996027272be55ef04fdbda#code) calls _approve for the caller.

## Reviewer notes

### Mechanism

permit (permith, permit) calls the ECDSA recovery (rec), which uses ecrecover (ecr), and refuses unless the result equals the owner argument (cmp); the implementation code has no 1626ba7e sequence (noerc); the proxy holds the implementation address in its slot (slot); approve (approve, own, appr) is the direct twin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: the whole permit body (permit) has none and the selector is absent (noerc).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
