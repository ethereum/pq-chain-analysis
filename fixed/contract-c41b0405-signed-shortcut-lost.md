---
id: contract-c41b0405-signed-shortcut-lost
format: 2
title: Roark Network token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc41b04051f281ca34387f784b7e3ced822154960'
  code: bytecode
  code_url: https://etherscan.io/address/0xc41b04051f281ca34387f784b7e3ced822154960#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb9e54377a00c79c5a64c901355423224af361079'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xc41b04051f281ca34387f784b7e3ced822154960'
  fn: name()(string)
  is: Roark Network
  says: the token's name on chain is Roark Network
  for:
  - what
- id: permitsel
  selector: '0xc41b04051f281ca34387f784b7e3ced822154960'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - what
- id: permitok
  call: '0xc41b04051f281ca34387f784b7e3ced822154960'
  data: '0xd505accf0000000000000000000000006184e0f1759b6882d2693c279becc58594f8f8f0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cb00db13c70055f50a88deccde8fb2bb8a0519df6a791f207d44a354aca1fa4526b91d97961c19fb47e9354eae5889914e01e73540a445daf27d6bccef8067d33'
  is: 0x
  says: 'a permit signed with ECDSA by a test key whose account has no code succeeds at the block: the signed path
    is live'
  for:
  - what
- id: no1271
  bytecode: '0xc41b04051f281ca34387f784b7e3ced822154960'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: refused
  call: '0xc41b04051f281ca34387f784b7e3ced822154960'
  data: '0xd505accf0000000000000000000000006184e0f1759b6882d2693c279becc58594f8f8f0000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e800000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bab0f2cf1187335267db01fbcc633534845af93f1426cfeea5ca46ada6b4631b05cd55aa84ba8b9b876ee1a9f9549eb6e9534881c6f249073ef3cf75f13ae556b'
  override:
    '0x6184e0f1759b6882d2693c279becc58594f8f8f0':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'an owner whose code answers ERC-1271 yes is still refused when another key signs: permit never asks the
    owner''s code'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ownercode
  code: '0x6184e0f1759b6882d2693c279becc58594f8f8f0'
  is: empty
  says: the test owner has no code at the block
  for:
  - what
- id: approve
  call: '0xc41b04051f281ca34387f784b7e3ced822154960'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1000
  from: '0x6184e0f1759b6882d2693c279becc58594f8f8f0'
  is: true
  says: a holder can set an allowance by calling approve directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fullgas
  bytecode: '0xc41b04051f281ca34387f784b7e3ced822154960'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery calls precompile 1 with all remaining gas (GAS before STATICCALL), not a fixed amount
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c41b0405, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path, no owner function touches permit, direct approve remains;
    PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permitok shows permit live at the block; no1271 and refused show ECDSA only, refusing an ERC-1271 owner; approve shows the direct call stays open; no other card for this address"
  claims: "e5006b6914ba09e8809e0d58663ca3f720c7d90df6850cc6610361174e10bdae"
related: []
---

## What happens

The Roark Network token lets a holder approve a spender by signed permit or by calling approve. A test permit succeeds at the block, so the signed path is live. Permit checks only ECDSA, so a holder whose account takes real code loses it; approve still works, as does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0xc41b04051f281ca34387f784b7e3ced822154960#code) compares the ECDSA-recovered address with the owner and never asks the owner's code: a contract owner that would approve is still refused.
- [approve](https://etherscan.io/address/0xc41b04051f281ca34387f784b7e3ced822154960#code) sets an allowance by a direct call from the holder, without a signature.

## Reviewer notes

### Mechanism

The code is unverified; this reading rests on the bytecode and on calls at the block. permit (selector in the code) recovers the signer with precompile 1, forwarding all remaining gas, and reverts with 'ERC20Permit: invalid signature' unless the recovered address is the owner argument. A permit signed by a test key for an account with no code succeeds at the block. With code at the owner that answers the ERC-1271 magic value, a permit signed by another key is still refused, and the runtime code holds no ERC-1271 selector, so a contract owner is never asked. approve called directly by the holder returns true.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector is absent from the code, and an owner with ERC-1271 code is still refused (checks no1271, refused).
- Ruled out: a fixed gas amount for the recovery: the call forwards all remaining gas (check fullgas), so nothing breaks with nobody migrating.

### Questions

- The code is unverified: can any owner function stop or reopen permit? The bytecode was read only along permit and approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
