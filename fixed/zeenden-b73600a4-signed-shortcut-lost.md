---
id: zeenden-b73600a4-signed-shortcut-lost
format: 2
title: Permit and delegateBySig stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signed approvals and delegations stop for holders whose accounts take real code; their direct calls
  remain.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb73600a4205590b01c6e5173e6d8dd34fa0187f4'
  name: Zeenden
  code: verified
  code_url: https://etherscan.io/address/0x1bf9a14633f0f2ef3578351f57681ab250473bb3#code
  proxy_of: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbdead7a853fe38bd69d8eb14b57cfbf074f8df83'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to call approve and delegate themselves before moving their accounts to real code.
evidence_level: source
checks:
- id: name-src
  source: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  file: src/Zeenden.sol
  has: contract Zeenden is
  says: the implementation source declares contract Zeenden
  line: 15
  for:
  - name
- id: impl-slot
  storage: '0xb73600a4205590b01c6e5173e6d8dd34fa0187f4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000001bf9a14633f0f2ef3578351f57681ab250473bb3'
  says: the EIP-1967 implementation slot holds the implementation address
  for:
  - proxy_of
- id: permit-fn
  source: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: function permit(
  says: header of permit
  line: 47
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: ECDSA.recover(hash, v, r, s)
  says: permit recovers the signer with ECDSA
  lines:
  - 47
  - 70
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner
  line: 65
  for:
  - evidence-1
- id: permit-appr
  source: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  has: _approve(owner, spender, value);
  says: permit approves for the owner
  line: 69
  for:
  - evidence-1
- id: dbs-fn
  source: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  has: function delegateBySig(
  says: header of delegateBySig
  line: 166
  for:
  - evidence-2
  - what
- id: dbs-body
  source: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  has: ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA
  lines:
  - 166
  - 185
  for:
  - evidence-2
  - justification
  - what
- id: dbs-act
  source: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates for the recovered signer
  line: 184
  for:
  - evidence-2
- id: approve-fn
  source: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  has: function approve(address spender, uint256 value)
  says: header of the direct approve
  line: 143
  for:
  - what
- id: approve-act
  source: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  has: _approve(owner, spender, value);
  says: approve approves for the caller
  line: 145
  for:
  - action
  - justification
  - what
- id: deleg-fn
  source: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  has: function delegate(address delegatee)
  says: header of the direct delegate
  line: 158
  for:
  - what
- id: deleg-act
  source: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  has: _delegate(account, delegatee);
  says: delegate delegates for the caller
  line: 160
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no 1626ba7e byte sequence
  for:
  - what
- id: supply
  call: '0xb73600a4205590b01c6e5173e6d8dd34fa0187f4'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: owner
  call: '0xb73600a4205590b01c6e5173e6d8dd34fa0187f4'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: owner() reads the zero address
  for:
  - what
- id: name
  call: '0xb73600a4205590b01c6e5173e6d8dd34fa0187f4'
  fn: name()(string)
  is: Zeenden
  says: name() reads Zeenden
  for:
  - notes
- id: ecrec
  source: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the tryRecover overload that takes v, r and s calls the ecrecover precompile
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: rec-fn
  source: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 160
  has: function recover(bytes32 hash, uint8 v, bytes32 r, bytes32 s)
  says: header of the recover overload that permit and delegateBySig call
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: rec-body
  source: '0x1bf9a14633f0f2ef3578351f57681ab250473bb3'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 160
  - 164
  has: tryRecover(hash, v, r, s)
  says: that recover overload calls the tryRecover overload with v, r and s
  for:
  - evidence-1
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
- who: r-0xb73600a4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Signed approvals and delegations stop for holders whose accounts take real
    code; their direct calls remain.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:47-70) and delegateBySig (VotesUpgradeable.sol:166-185) recover via ECDSA to ecrecover; no 1626ba7e in implementation; direct approve/delegate act for caller; Zeenden overrides neither."
  claims: "d0f6626ef5d8481e359ffb04ef4b4f1f1c93fa908b71fd11d09b35b4cc4d0c22"
related: []
---

## What happens

Permit and delegateBySig recover the signer with ECDSA, with no ERC-1271 path. A holder whose account takes real code loses both; the holder's own approve and delegate calls do the same act. Total supply reads 0 and owner() reads the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x1bf9a14633f0f2ef3578351f57681ab250473bb3#code) recovers the signer with ECDSA, requires it to equal the owner and approves for the owner.
- [delegateBySig](https://etherscan.io/address/0x1bf9a14633f0f2ef3578351f57681ab250473bb3#code) recovers the signer with ECDSA and delegates for the recovered signer.

## Reviewer notes

### Mechanism

permit-body and dbs-body show ECDSA recovery; permit-cmp and permit-appr, dbs-act show the act for the recovered signer; approve-act and deleg-act show the direct calls act for the caller; no1271 shows the implementation code has no 1626ba7e sequence; impl-slot ties the address to the implementation. ecrec, rec-fn and rec-body show that ECDSA.recover with v, r and s reaches the ecrecover call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271: the implementation's runtime code has no 1626ba7e byte sequence.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
