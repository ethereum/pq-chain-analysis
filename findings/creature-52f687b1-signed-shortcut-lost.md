---
id: creature-52f687b1-signed-shortcut-lost
format: 2
title: Relayed calls stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder who moves to real code loses the relayed path; the direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52f687b1c6aacc92b47da5209cf25d987c876628'
  name: Creature
  code: verified
  code_url: https://etherscan.io/address/0x52f687b1c6aacc92b47da5209cf25d987c876628#code
  copies: 1
  upgradeable: 'no'
  admin: '0x32f4b63a46c1d12ad82cabc778d75abf9889821a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to make their own calls, not relayed ones, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x52f687b1c6aacc92b47da5209cf25d987c876628'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  line: 99
  has: ecrecover(
  says: the user named in the call is compared with the address ecrecover returns
  for:
  - evidence-1
  - justification
  - what
- id: verify
  source: '0x52f687b1c6aacc92b47da5209cf25d987c876628'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: '"Signer and signature do not match"'
  says: the call is refused unless that comparison holds
  for:
  - evidence-1
  - justification
  - what
- id: relay
  source: '0x52f687b1c6aacc92b47da5209cf25d987c876628'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: address(this).call(
  says: after the check the contract calls itself with the signer's address appended to the call data
  for:
  - what
- id: sender
  source: '0x52f687b1c6aacc92b47da5209cf25d987c876628'
  file: contracts/common/meta-transactions/ContentMixin.sol
  line: 11
  has: if (msg.sender == address(this))
  says: a call from the contract to itself takes its sender from the appended address
  for:
  - notes
- id: direct
  source: '0x52f687b1c6aacc92b47da5209cf25d987c876628'
  file: openzeppelin-solidity/contracts/token/ERC721/ERC721.sol
  line: 134
  has: function setApprovalForAll(address operator, bool approved)
  says: the token has a direct approval function for all of an owner's tokens
  for:
  - justification
  - what
- id: supply
  call: '0x52f687b1c6aacc92b47da5209cf25d987c876628'
  fn: totalSupply()(uint256)
  says: total supply is 1000
  is: 1000
  for:
  - what
- id: signed
  call: '0x52f687b1c6aacc92b47da5209cf25d987c876628'
  data: '0x0c53c51c00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a00000000000000000000000000000000000000000000000000000000000000a0515aceceea3f74bba2b84ead560df9cb33b87cbed05dc74d46a21cb3c65088ae599a561d01a9e5c5ff10f683f6a77fef040e4b7fe07bbcc67232749c000ed88e000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb465000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a relayed call with a valid signature by a throwaway key for its own address succeeds
  for:
  - what
- id: direct-call
  call: '0x52f687b1c6aacc92b47da5209cf25d987c876628'
  data: '0xa22cb465000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 0x
  says: the same approval made by that address directly succeeds
  for:
  - action
  - what
- id: nocode
  call: '0x52f687b1c6aacc92b47da5209cf25d987c876628'
  data: '0x0c53c51c00000000000000000000000000000000000000000000000000000000000a11ce00000000000000000000000000000000000000000000000000000000000000a0515aceceea3f74bba2b84ead560df9cb33b87cbed05dc74d46a21cb3c65088ae599a561d01a9e5c5ff10f683f6a77fef040e4b7fe07bbcc67232749c000ed88e000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb465000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer and signature do not match
  says: a call naming an address with no code and a signature that does not recover to it is refused
  for:
  - what
- id: stubcode
  call: '0x52f687b1c6aacc92b47da5209cf25d987c876628'
  data: '0x0c53c51c00000000000000000000000000000000000000000000000000000000000a11ce00000000000000000000000000000000000000000000000000000000000000a0515aceceea3f74bba2b84ead560df9cb33b87cbed05dc74d46a21cb3c65088ae599a561d01a9e5c5ff10f683f6a77fef040e4b7fe07bbcc67232749c000ed88e000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb465000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Signer and signature do not match
  says: the same call is refused the same way when that address has code that answers the ERC-1271 magic value
  for:
  - action
  - what
- id: stubmagic
  call: '0x00000000000000000000000000000000000a11ce'
  data: '0x1626ba7e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: that code returns the ERC-1271 magic value
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x52f687b1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: a relayed call accepted on ecrecover only, the holder''s direct approval
    works; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol:46-49) requires the ecrecover match; nocode/stubcode refuse alike with an ERC-1271 stub; signed shows the path live; direct setApprovalForAll stays open"
  claims: "f58f61cd569349658e19093fe3ffab16ac3afb9cb8437209e085fd8bd424ce13"
related: []
---

## What happens

Users act through a relayed call with their ECDSA signature, or by calling the token directly. The signature is compared only with the ecrecover result; an account with real code is not asked through ERC-1271. Total supply is 1000; a valid signature is accepted.

## Evidence

- [the check](https://etherscan.io/address/0x52f687b1c6aacc92b47da5209cf25d987c876628#code) compares the named user with the ecrecover result and reverts otherwise.

## Reviewer notes

### Mechanism

recover and verify: the named user must equal the ecrecover result or the call reverts. relay and sender: then the contract calls itself and the appended address becomes the sender. direct: the same acts have a direct function. nocode and stubcode: the refusal is identical with and without code at the named address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: stubcode refuses the same as nocode, while stubmagic shows the code answers the magic value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
