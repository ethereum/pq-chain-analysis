---
id: poolyearnvault-91c0d0ba-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code is affected, and approve still works for that
  holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91c0d0ba6afb448973c49c334f15cafbd4b530af'
  name: PoolYearnVault
  code: verified
  code_url: https://etherscan.io/address/0x91c0d0ba6afb448973c49c334f15cafbd4b530af#code
  copies: 2
  family: cda69d719cae2982874a360a21eedb46
  admin: '0x939df81633a09e4aca740a5964fa3b1149d98ca7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Holders approve directly instead of signing a permit before moving their account to real code.
evidence_level: source
checks:
- id: supply
  call: '0x91c0d0ba6afb448973c49c334f15cafbd4b530af'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: no-1271
  bytecode: '0x91c0d0ba6afb448973c49c334f15cafbd4b530af'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x91c0d0ba6afb448973c49c334f15cafbd4b530af'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-ok
  call: '0x91c0d0ba6afb448973c49c334f15cafbd4b530af'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 18446744073709551616
  - 27
  - '0x5dadde1539f0a371e0acecaea506f5253e428e5114f7be029063a6889297a839'
  - '0x49c4508563877e5c17fcfc303c8d995677c9790ab560b43bdb4104c6ea7d7916'
  is: []
  says: permit with the holder's own valid signature runs
  for:
  - what
- id: permit-bad
  call: '0x91c0d0ba6afb448973c49c334f15cafbd4b530af'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 18446744073709551616
  - 28
  - '0xe94aa6a5c20992c641108fd89567f2500b9e5c26317f289a68cc3ffc8d362237'
  - '0x2e39b469da4c829b3b42f1ed372b098d16bb22ae5da6d8292151d7a0018e0a52'
  reverts_with: 'ERC20Permit: invalid signature'
  says: permit with another key's signature reverts
  for:
  - what
- id: permit-bad-stub
  call: '0x91c0d0ba6afb448973c49c334f15cafbd4b530af'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x00000000000000000000000000000000000000aa'
  - 1
  - 18446744073709551616
  - 28
  - '0xe94aa6a5c20992c641108fd89567f2500b9e5c26317f289a68cc3ffc8d362237'
  - '0x2e39b469da4c829b3b42f1ed372b098d16bb22ae5da6d8292151d7a0018e0a52'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'with the same wrong signature, an owner that holds code answering the ERC-1271 magic value is still refused:
    permit does not ask the owner'
  for:
  - what
- id: approve
  call: '0x91c0d0ba6afb448973c49c334f15cafbd4b530af'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: true
  says: approve from the holder returns true
  for:
  - action
  - justification
  - what
- id: permit-src
  source: '0x91c0d0ba6afb448973c49c334f15cafbd4b530af'
  file: src/erc/ERC20Permit.sol
  lines:
  - 104
  - 108
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ecrecover and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cname
  source: '0x91c0d0ba6afb448973c49c334f15cafbd4b530af'
  file: src/PoolYearnVault.sol
  line: 34
  has: contract PoolYearnVault is Pool
  says: the contract is named PoolYearnVault
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x91c0d0ba, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-src (src/erc/ERC20Permit.sol:104-108) requires ecrecover signer == owner; permit-bad-stub shows owner code answering ERC-1271 is not asked; approve works; supply 0 read."
  claims: "8c760cb1d2d0d38cf49e330baf81abd51862d72adeb96888a5d85bc80c5b88a9"
related: []
---

## What happens

Permit accepts a holder's signature only when ecrecover returns that holder, and does not ask the holder's account. A holder whose account takes real code can no longer sign a permit; approve from the holder still works. Total supply is 0.

## Evidence

- [permit](https://etherscan.io/address/0x91c0d0ba6afb448973c49c334f15cafbd4b530af#code) recovers the signer with ecrecover and requires it to equal the owner.

## Reviewer notes

### Mechanism

permit-src: permit recovers the signer with ecrecover and requires it to be the owner. permit-ok shows a valid signature runs; permit-bad and permit-bad-stub show a wrong signature is refused with or without ERC-1271-answering code at the owner. approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no-1271, no-1271-legacy: no ERC-1271 selector in the code.
- Ruled out: permit-bad-stub: owner code that answers the magic value does not change the refusal.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
