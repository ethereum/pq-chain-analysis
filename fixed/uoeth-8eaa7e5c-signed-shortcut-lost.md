---
id: uoeth-8eaa7e5c-signed-shortcut-lost
format: 2
title: Permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8eaa7e5cff481fca14bc8355fc22cd6168474ae0'
  name: UoEth
  code: verified
  code_url: https://etherscan.io/address/0x8eaa7e5cff481fca14bc8355fc22cd6168474ae0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3aaf155528f4bb417f2fe2ff22728a3f542c6998'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Tell holders to use approve instead of permit before moving their accounts to real code.
evidence_level: source
checks:
- id: name
  source: '0x8eaa7e5cff481fca14bc8355fc22cd6168474ae0'
  file: contracts/UoEth.sol
  line: 13
  has: contract UoEth is UOERC20 {
  says: the contract is named UoEth
  for:
  - name
- id: recover
  source: '0x8eaa7e5cff481fca14bc8355fc22cd6168474ae0'
  file: solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x8eaa7e5cff481fca14bc8355fc22cd6168474ae0'
  file: solmate/src/tokens/ERC20.sol
  line: 154
  has: recoveredAddress != address(0) && recoveredAddress == owner
  says: the recovered address must equal the owner, with no other path
  for:
  - evidence-1
  - what
- id: permitplain
  says: permit with an invalid signature is refused when the owner has no code
  call: '0x8eaa7e5cff481fca14bc8355fc22cd6168474ae0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000a11ce'
  - '0x00000000000000000000000000000000000b0b00'
  - 1
  - 18446744073709551616
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNER
  for:
  - justification
  - what
- id: permitstub
  says: the same call is refused the same way when the owner has code that answers the ERC-1271 magic value
  call: '0x8eaa7e5cff481fca14bc8355fc22cd6168474ae0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000a11ce'
  - '0x00000000000000000000000000000000000b0b00'
  - 1
  - 18446744073709551616
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: INVALID_SIGNER
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x631626ba7e60e01b60005260206000f3'
  for:
  - what
- id: approve
  call: '0x8eaa7e5cff481fca14bc8355fc22cd6168474ae0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000b0b00'
  - 1
  from: '0x00000000000000000000000000000000000a11ce'
  is: true
  says: a holder's direct approve call succeeds
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x8eaa7e5cff481fca14bc8355fc22cd6168474ae0'
  fn: totalSupply()(uint256)
  args: []
  is: 0
  says: total supply is 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x8eaa7e5c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit or signed route is ECDSA-only (no ERC-1271 branch: a same-call
    differential with and without code at the owner) while the direct call (approve, delegate or vote) still works;
    the card states its live or dormant state from the guards read; unverified code stays a candidate at bytecode
    level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires recovered == owner (solmate ERC20.sol:130,154); ERC-1271 stub changes nothing; approve works; supply 0 states dormant."
  claims: "a7ae2259329c0643df8c30e928817ae0cab5ec8011a2ad081be1be4e761c9c86"
related: []
---

## What happens

The contract recovers a permit signer with ecrecover and compares it with the owner. It never asks the owner's account through ERC-1271, so an owner whose account takes real code cannot sign a permit. A holder can still call approve directly. Total supply is 0, so no holder exists yet.

## Evidence

- [permit](https://etherscan.io/address/0x8eaa7e5cff481fca14bc8355fc22cd6168474ae0#code) recovers the signer with ecrecover and requires it to equal the owner.

## Reviewer notes

### Mechanism

recover and compare show the signer is recovered with ecrecover and compared with the owner. permitplain and permitstub are the same call and both give INVALID_SIGNER, so code that answers the ERC-1271 magic value at the owner changes nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: permitstub gives the same refusal as permitplain with ERC-1271-answering code at the owner.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
