---
id: dreamofferingproduct-0b7366b0-signed-shortcut-lost
format: 2
title: Signed relayed calls stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed path is lost; the user's own direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0b7366b0833c539edf71703912b97a8b2e43aaa6'
  name: DreamOfferingProduct
  code: verified
  code_url: https://etherscan.io/address/0x0b7366b0833c539edf71703912b97a8b2e43aaa6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6a58acf22dfcf85170e8004fb67b48d71bfaf99c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: ecrec
  source: '0x0b7366b0833c539edf71703912b97a8b2e43aaa6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 97
  - 104
  has: ecrecover(
  says: executeMetaTransaction's check recovers the signer with ecrecover and compares it with the named user
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x0b7366b0833c539edf71703912b97a8b2e43aaa6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 46
  - 49
  has: Signer and signature do not match
  says: the call is refused unless that comparison holds
  for:
  - evidence-1
  - what
- id: run
  source: '0x0b7366b0833c539edf71703912b97a8b2e43aaa6'
  file: contracts/common/meta-transactions/NativeMetaTransaction.sol
  lines:
  - 61
  - 63
  has: address(this).call(
  says: after the check the contract calls itself with the signed function and the user's address appended
  for:
  - what
- id: good
  call: '0x0b7366b0833c539edf71703912b97a8b2e43aaa6'
  data: '0x0c53c51c0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000a04e5a6708e7e70318af3da869e8196f45f935ef5c8193d38e8138449a51fda9c365aa39a0ee2f6a867e82e269c29aba1ecd8a2bde1654bbce63ac4fd4631ffd8c000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000044a22cb46500000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a signature by a throwaway key's owner is accepted today and the signed approval-for-all call runs
  for:
  - what
- id: bad
  call: '0x0b7366b0833c539edf71703912b97a8b2e43aaa6'
  data: '0x0c53c51c0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000a0038caccc970180e962353920b891d3c4d95768acaf9c88007b9fab18ecd07f1814fec9ae74c013550393ec7b6a5a08076ff1116dd53bbfeb74f55e10b2970639000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb46500000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer and signature do not match
  says: a signature by another key is refused
  for:
  - notes
- id: badstub
  call: '0x0b7366b0833c539edf71703912b97a8b2e43aaa6'
  data: '0x0c53c51c0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000a0038caccc970180e962353920b891d3c4d95768acaf9c88007b9fab18ecd07f1814fec9ae74c013550393ec7b6a5a08076ff1116dd53bbfeb74f55e10b2970639000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb46500000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Signer and signature do not match
  says: 'With ERC-1271-answering code at the user, another key''s signature is still refused: the code is never
    asked'
  for:
  - what
- id: direct
  call: '0x0b7366b0833c539edf71703912b97a8b2e43aaa6'
  fn: setApprovalForAll(address,bool)()
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 'true'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: ''
  says: the same approval by a call from the user's own account works, also with code at that account
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x0b7366b0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: executeMetaTransaction recovers the signer with ecrecover only, the user''s
    own direct call still works; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (NativeMetaTransaction.sol:97-104) returns signer == ecrecover(...), gated at 46-49; the stub-code badstub and the direct setApprovalForAll check back every sentence"
  claims: "c5dbb12de545604aae95703e3d8e93bae7ba396706cdc64a7aebf97f3c45ac24"
related: []
---

## What happens

executeMetaTransaction runs a signed call only if ecrecover returns the named user. It never asks an account with code through ERC-1271, so a user whose account takes real code loses it. The user's own direct call still works.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x0b7366b0833c539edf71703912b97a8b2e43aaa6#code) compares the ecrecover result with the named user.

## Reviewer notes

### Mechanism

ecrec and gate: the signature must recover to the named user. run: the call then executes as that user. badstub shows no ERC-1271 branch; direct shows the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch for users with code: badstub shows the same refusal with and without ERC-1271-answering code at the user.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
