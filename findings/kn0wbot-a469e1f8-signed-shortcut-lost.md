---
id: kn0wbot-a469e1f8-signed-shortcut-lost
format: 2
title: Relayed signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder whose account takes real code loses the signed path; the holder's own direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa469e1f86822830efb4fb765686ed99902567b4e'
  name: Kn0wbot
  code: verified
  code_url: https://etherscan.io/address/0xa469e1f86822830efb4fb765686ed99902567b4e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0e7bb1bbfb39cea4d5d2c9d78d52639c06ee369c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to use the direct call, not the relayed signature, once their accounts take real code.
evidence_level: onchain
checks:
- id: decl
  source: '0xa469e1f86822830efb4fb765686ed99902567b4e'
  file: Kn0wbot.sol
  line: 17
  has: contract Kn0wbot is
  says: the contract is declared as Kn0wbot
  for:
  - name
- id: name
  call: '0xa469e1f86822830efb4fb765686ed99902567b4e'
  fn: name()(string)
  is: Kn0wbot
  says: name() returns Kn0wbot
  for:
  - what
- id: recover
  source: '0xa469e1f86822830efb4fb765686ed99902567b4e'
  file: contracts/opensea/NativeMetaTransaction.sol
  lines:
  - 97
  - 105
  has: signer == ecrecover(
  says: the signer is compared with the ecrecover result and nothing else
  for:
  - evidence-1
  - what
- id: good
  call: '0xa469e1f86822830efb4fb765686ed99902567b4e'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xc7eBaeC45121d4F3FE50d3A65C32e7b6023fdD31'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0xfe3ef384aebdd5b13061ffac768ad63eca6698842774d01058080269f66ddc91'
  - '0x7f026d67ab760cbe609dd9ce973952da7514f4461afbd28570f96e0d3b2d9ba0'
  - 27
  says: a valid signature of an account without code is accepted today
  is: 0x
  for:
  - justification
  - what
- id: badstub
  call: '0xa469e1f86822830efb4fb765686ed99902567b4e'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xc7eBaeC45121d4F3FE50d3A65C32e7b6023fdD31'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0aacce6d6c30fcdacaf3a7bc72e1bfdffff9f4d29e5e7b424f189f725aead191'
  - '0x41805473ea5b5c0fc74324d79db0ff1b8fcb46a3e7042b521714fc32bb066780'
  - 27
  says: a bad signature is refused although the account has code that answers the ERC-1271 magic value
  reverts_with: Signer and signature do not match
  override:
    '0xc7ebaec45121d4f3fe50d3a65c32e7b6023fdd31':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - justification
  - what
- id: badplain
  call: '0xa469e1f86822830efb4fb765686ed99902567b4e'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)(bytes)
  args:
  - '0xc7eBaeC45121d4F3FE50d3A65C32e7b6023fdD31'
  - '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0aacce6d6c30fcdacaf3a7bc72e1bfdffff9f4d29e5e7b424f189f725aead191'
  - '0x41805473ea5b5c0fc74324d79db0ff1b8fcb46a3e7042b521714fc32bb066780'
  - 27
  says: the same bad signature is refused with no code at the account
  reverts_with: Signer and signature do not match
  for:
  - what
- id: direct
  call: '0xa469e1f86822830efb4fb765686ed99902567b4e'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - true
  from: '0xc7eBaeC45121d4F3FE50d3A65C32e7b6023fdD31'
  override:
    '0xc7ebaec45121d4f3fe50d3a65c32e7b6023fdd31':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: ''
  says: the holder whose account has the stub code calls setApprovalForAll directly and it succeeds
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xa469e1f8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeMetaTransaction accepts a valid signature today (good), refuses a bad one with an ERC-1271 stub (badstub) and without (badplain); direct setApprovalForAll works (direct)."
  claims: "14d60ba6fc0d7f234e66afdfbb57b924e7f2cf01cbae2fbe5c605dbf2c189c87"
related: []
---

## What happens

Kn0wbot lets a holder act through a relayed ECDSA signature or by a direct call. A valid signature is accepted today; a bad one is refused even where the signer has an ERC-1271 stub. A holder whose account takes real code loses the signed path; the direct call still works.

## Evidence

- [verify](https://etherscan.io/address/0xa469e1f86822830efb4fb765686ed99902567b4e#code) compares the signer with the ecrecover result and has no ERC-1271 branch.

## Reviewer notes

### Mechanism

recover shows the signed path recovers with ecrecover and compares the result with the named account. good shows a valid signature for an account without code is accepted; badstub and badplain show a bad signature is refused alike with or without an ERC-1271 stub at the account, so the stub is not asked. direct shows the account with the stub calls setApprovalForAll itself.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: badstub and badplain give the same refusal with and without the stub that answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
