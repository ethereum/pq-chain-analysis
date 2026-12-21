---
id: usdfr-bf5014bf-signed-shortcut-lost
format: 2
title: Forest Road Dollar permit fails for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit is ECDSA-only, but approve still works for the holder, so only the signed shortcut is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbf5014bfaeda2c3a33e4bf8abb8263f31bb36bbf'
  name: USDfr
  code: verified
  code_url: https://etherscan.io/address/0x1d65dea437ddd871b22f62b35e48f284d830bf8e#code
  proxy_of: '0x1d65dea437ddd871b22f62b35e48f284d830bf8e'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve spenders with approve instead of permit before moving an account to real code.
evidence_level: source
checks:
- id: name
  call: '0xbf5014bfaeda2c3a33e4bf8abb8263f31bb36bbf'
  fn: name()(string)
  args: []
  is: Forest Road Dollar
  says: the token is named Forest Road Dollar
  for:
  - what
  - whose
- id: supply
  call: '0xbf5014bfaeda2c3a33e4bf8abb8263f31bb36bbf'
  fn: totalSupply()(uint256)
  args: []
  is: '212000000000000000000'
  says: supply is non-zero
  for:
  - whose
- id: paused
  call: '0xbf5014bfaeda2c3a33e4bf8abb8263f31bb36bbf'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the token is not paused
  for:
  - what
- id: permit-src
  source: '0x1d65dea437ddd871b22f62b35e48f284d830bf8e'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with plain ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0xbf5014bfaeda2c3a33e4bf8abb8263f31bb36bbf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xe38Bd8c3e78a4D3658B3Bf7fa337B66F44E16468'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0x59eb6ee41a82dfabfe526d5e38d23c2809983af183073e0f0ca3d98f38b2fca8'
  - '0x38a9609b650f68b8498ae5e4cc0835421b317e3db16a62e3e68663463e0f5be1'
  says: a permit signed by the owner's key executes
  is: ''
  for:
  - what
- id: stub
  call: '0xbf5014bfaeda2c3a33e4bf8abb8263f31bb36bbf'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0x59eb6ee41a82dfabfe526d5e38d23c2809983af183073e0f0ca3d98f38b2fca8'
  - '0x38a9609b650f68b8498ae5e4cc0835421b317e3db16a62e3e68663463e0f5be1'
  override:
    '0x000000000000000000000000000000000000dead':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46000000000000000000000000cd6ff34079f471148dfd5040555a04316a84d75e000000000000000000000000000000000000000000000000000000000000dead'
  says: 'an owner with code answering the ERC-1271 magic value is still refused: no ERC-1271 branch'
  for:
  - justification
  - what
- id: approve
  call: '0xbf5014bfaeda2c3a33e4bf8abb8263f31bb36bbf'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xe38Bd8c3e78a4D3658B3Bf7fa337B66F44E16468'
  is: 'true'
  says: the holder's own approve works
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-bf5014bf, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): the proxy''s permit is ECDSA-only (a stub owner is
    refused); live as read (unpaused, supply); a direct approve works.'
- who: "reader-84"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:64-67) uses ECDSA.recover and reverts unless signer == owner; stub shows no ERC-1271 branch; permit is live (unpaused, no guard); holder approve works."
  claims: "0e6994818f07014e1e28c86a53e5b0abfdbf218500646311ad53b3dd2af89411"
related: []
---

## What happens

Forest Road Dollar lets a holder approve a spender by signed permit; it is not paused. Permit accepts only an ECDSA signature and never asks the holder's account. A holder whose account takes real code loses permit; approve from the holder still works.

## Evidence

- [permit](https://etherscan.io/address/0x1d65dea437ddd871b22f62b35e48f284d830bf8e#code) recovers the signer with ECDSA and reverts unless it equals the owner.

## Reviewer notes

### Mechanism

permit (permit-src) recovers the signer with ECDSA and compares it to the owner argument; there is no ERC-1271 branch (stub: an owner stub answering the ERC-1271 magic value is still refused for a signature by another key). permit-ok: a signature by the owner's key passes. approve: the holder's own call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for owners with real code: stub shows permit reverts with the invalid-signer error even when the owner has code answering the magic value.
- Ruled out: Dormancy: supply is non-zero (supply) and the token is not paused (paused).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
