---
id: stabletokenv2-dc97ddc5-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit stops for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc97ddc5f8cfc934f49a339b737438b04e2b86c4'
  name: StableTokenV2
  code: verified
  code_url: https://etherscan.io/address/0x880b6efc6ff706d5a6cd96de39aa97092d9dfc97#code
  proxy_of: '0x880b6efc6ff706d5a6cd96de39aa97092d9dfc97'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfcaaf4888edda5c2c6fc081fdbe5719042cba079'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve spenders directly with approve before moving the account to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: supply
  call: '0xdc97ddc5f8cfc934f49a339b737438b04e2b86c4'
  fn: totalSupply()(uint256)
  is: '1000000000000000'
  says: total supply reads 1000000000000000
  for:
  - what
- id: paused
  call: '0xdc97ddc5f8cfc934f49a339b737438b04e2b86c4'
  fn: paused()(bool)
  is: false
  says: the paused flag reads false
  for:
  - what
- id: recover
  source: '0x880b6efc6ff706d5a6cd96de39aa97092d9dfc97'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.7.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x880b6efc6ff706d5a6cd96de39aa97092d9dfc97'
  file: dependencies/@openzeppelin-contracts-upgradeable-5.7.0/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 67
  has: if (signer != owner)
  says: permit reverts unless the recovered address is the owner
  for:
  - evidence-1
  - what
- id: ctr
  source: '0x880b6efc6ff706d5a6cd96de39aa97092d9dfc97'
  file: src/StableTokenV2.sol
  line: 41
  has: contract StableTokenV2 is
  says: the contract is named StableTokenV2
  for:
  - name
- id: live-ok
  call: '0xdc97ddc5f8cfc934f49a339b737438b04e2b86c4'
  says: a permit signed by the owner's key succeeds (no stub)
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001baa377bfa5923a58dc84984d8a900c9f8083d4778ec05544d42b0ba3415364d1a46d9611f9a2ffd54a699c36c3f404c49bb69085685a9d664d603902d00ab54d9'
  is: 0x
  for:
  - what
- id: live-stub-ok
  call: '0xdc97ddc5f8cfc934f49a339b737438b04e2b86c4'
  says: the same valid permit also succeeds when the owner has code that answers the ERC-1271 magic value
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001baa377bfa5923a58dc84984d8a900c9f8083d4778ec05544d42b0ba3415364d1a46d9611f9a2ffd54a699c36c3f404c49bb69085685a9d664d603902d00ab54d9'
  is: 0x
  for:
  - notes
- id: bad-nostub
  call: '0xdc97ddc5f8cfc934f49a339b737438b04e2b86c4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '99999999999'
  - 27
  - '0xe97f59ea7de1165144a5a589a0c23ecd4993856de633f2aff671dc98ecae5c44'
  - '0x794c3968e038dc1b48de79c3fe4d9c71b3a7bf60d5def02348b305a2597aa3fc'
  says: a permit signed by another key reverts with the invalid-signer error
  reverts_with: '0x4b800e46'
  for:
  - notes
- id: bad-stub
  call: '0xdc97ddc5f8cfc934f49a339b737438b04e2b86c4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  - '99999999999'
  - 27
  - '0xe97f59ea7de1165144a5a589a0c23ecd4993856de633f2aff671dc98ecae5c44'
  - '0x794c3968e038dc1b48de79c3fe4d9c71b3a7bf60d5def02348b305a2597aa3fc'
  says: 'the same bad permit reverts alike when the owner has ERC-1271 code: no ERC-1271 ask'
  reverts_with: '0x4b800e46'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: approve
  call: '0xdc97ddc5f8cfc934f49a339b737438b04e2b86c4'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '5'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: the direct approve from an owner whose account has that code succeeds
  for:
  - action
  - justification
  - what
- id: impl
  storage: '0xdc97ddc5f8cfc934f49a339b737438b04e2b86c4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000880b6efc6ff706d5a6cd96de39aa97092d9dfc97'
  says: the proxy's EIP-1967 implementation slot names the implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xdc97ddc5, the row's refuter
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
    holder''s direct call still works (permit only; the implementation''s EIP-3009 functions ask ERC-1271); refuter
    agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and reverts unless signer is owner (ERC20PermitUpgradeable.sol:64-67); bad-stub reverts like bad-nostub, live-ok succeeds, approve works with code."
  claims: "d201b8cf318b502a4a067a11e859e43da3b0c49aefcedc746d4989599462e8cb"
related: []
---

## What happens

Permit accepts a holder's signature only if ECDSA recovers the holder; no ERC-1271 check runs. Total supply reads 1000000000000000 and paused reads false. A holder whose account takes real code can no longer permit; approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x880b6efc6ff706d5a6cd96de39aa97092d9dfc97#code) recovers the signer with ECDSA and reverts unless it is the owner.

## Reviewer notes

### Mechanism

recover and compare show permit takes only the ECDSA-recovered address. bad-stub vs bad-nostub differ only in the owner's code and revert alike; live-ok and live-stub-ok succeed; approve works from an owner with that code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for owners with code in permit: bad-stub reverts like bad-nostub.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
