---
id: customtoken-dc1c0534-signed-shortcut-lost
format: 2
title: Nuva HOME Coin permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder's signed permit stops working once the account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc1c0534109e2db74fe800c84096547541607859'
  name: CustomToken
  code: verified
  code_url: https://etherscan.io/address/0x288ccdb1ce6ee3f0d717a850a8d4854aa0aa5590#code
  proxy_of: '0x288ccdb1ce6ee3f0d717a850a8d4854aa0aa5590'
  copies: 1
  upgradeable: 'yes'
  admin: '0xdea75a312b2f99b5a7558c4636897b39c195e241'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders directly instead of signing permits before moving the account to real code.
evidence_level: onchain
checks:
- id: permitsrc
  source: '0x288ccdb1ce6ee3f0d717a850a8d4854aa0aa5590'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 64
  - 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and compares it with the owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x288ccdb1ce6ee3f0d717a850a8d4854aa0aa5590'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: name
  call: '0xdc1c0534109e2db74fe800c84096547541607859'
  fn: name()(string)
  is: Nuva HOME Coin
  says: the token's name
  for:
  - what
- id: supply
  call: '0xdc1c0534109e2db74fe800c84096547541607859'
  fn: totalSupply()(uint256)
  is: '10006664431805447580'
  says: the token has supply
  for:
  - what
- id: livepermit
  call: '0xdc1c0534109e2db74fe800c84096547541607859'
  says: a valid signature from the owner is accepted at the block
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001b602d82495b7d4a1d393558b65d4d6fda8f9346aace89a34c5a442eb22c8ceb3f6d1266147ad582fa6ff747cbe02f28c27bf9d0e9bf43268683db58bae9e5ec5d'
  is: 0x
  for:
  - what
- id: stubpermit
  call: '0xdc1c0534109e2db74fe800c84096547541607859'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x5555555555555555555555555555555555555555'
  - '0x1111111111111111111111111111111111111111'
  - 5
  - 4102444800
  - 27
  - '0x602d82495b7d4a1d393558b65d4d6fda8f9346aace89a34c5a442eb22c8ceb3f'
  - '0x6d1266147ad582fa6ff747cbe02f28c27bf9d0e9bf43268683db58bae9e5ec5d'
  reverts_with: '0x4b800e46'
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner with code that answers the ERC-1271 magic value is still refused (invalid signer)
  for:
  - justification
  - what
- id: stubapprove
  call: '0xdc1c0534109e2db74fe800c84096547541607859'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 5
  from: '0x5555555555555555555555555555555555555555'
  is: true
  override:
    '0x5555555555555555555555555555555555555555':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same account with code approves directly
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
- who: r-dc1c0534, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Token proxy whose permit recovers with ECDSA only (stub differential); approve works; supply
    above zero and a valid signature works: live. The EIP-3009 transferWithAuthorization path was not read: the
    card covers permit only. PQ-19, INFORMATIONAL (was LOW). No reader corrections; refuter agreed, no objections.'
- who: "reader-64"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA.recover/ecrecover and rejects an ERC-1271 owner (stubpermit reverts 0x4b800e46); livepermit passes at the block; approve still works from a code account."
  claims: "eaec2fc5a2548069e7f90f414af2ae81eb0bbd621dbfb4a37eeaf8c67ede4823"
related: []
---

## What happens

This token accepts a permit signature only if ECDSA recovery returns the holder; it does not ask the holder's account. The token has supply and a valid signature works today, so the path is live. A holder whose account takes real code can no longer permit, but still approves directly.

## Evidence

- [permit](https://etherscan.io/address/0x288ccdb1ce6ee3f0d717a850a8d4854aa0aa5590#code) recovers the signer with ECDSA and reverts unless it equals the owner.

## Reviewer notes

### Mechanism

permitsrc shows permit recovering the signer and comparing it with owner; ecrecover shows the recovery is the precompile call. stubpermit shows an owner with real code answering the ERC-1271 magic value is still refused; livepermit shows a valid signature passes at the block; stubapprove shows approve from such an account works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: livepermit: the path runs at the block (supply is non-zero, deadline and nonce are not blocking).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
