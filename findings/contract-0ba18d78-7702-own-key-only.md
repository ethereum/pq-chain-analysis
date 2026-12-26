---
id: contract-0ba18d78-7702-own-key-only
format: 2
title: Account's batch logic accepts only its own key, lost if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works while the account keeps its EIP-7702 delegation; it breaks only if the holder gives it real
  code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ba18d788769a9747996b6118ce11e2aaee98656'
  code: bytecode
  code_url: https://etherscan.io/address/0x0ba18d788769a9747996b6118ce11e2aaee98656#code
  copies: 5
  family: '0x0b1af97aa237c12e208b993c6462f4b92205a0a70b28a546f7f04129c66e7abd'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Keep the EIP-7702 delegation, or move out what the account holds, before giving this account real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x0ba18d788769a9747996b6118ce11e2aaee98656'
  is: delegation
  target: '0x89d1278ce5022f3b452a18d7f8b38e0e27dcefc3'
  says: the account holds an EIP-7702 delegation to the batch logic
  for:
  - action
  - justification
  - what
  - whose
- id: dispatch
  bytecode: '0x89d1278ce5022f3b452a18d7f8b38e0e27dcefc3'
  has: 8063affed0e014610036578063eaaf7bed14610076575f80fd
  says: the logic dispatches only nonce() and the batch entry, and reverts on any other selector
  for:
  - justification
  - what
- id: self
  bytecode: '0x89d1278ce5022f3b452a18d7f8b38e0e27dcefc3'
  has: 6001600160a01b0316146102025760405163
  says: the recovered address is compared with ADDRESS, the account itself
  for:
  - action
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x89d1278ce5022f3b452a18d7f8b38e0e27dcefc3'
  has: 61020257604051635cd5d23360e01b
  says: a mismatch reverts with BadSignature()
  for:
  - evidence-1
- id: recover
  bytecode: '0x89d1278ce5022f3b452a18d7f8b38e0e27dcefc3'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a STATICCALL to the ecrecover precompile forwarding all gas
  for:
  - evidence-1
  - what
- id: batchcall
  bytecode: '0x89d1278ce5022f3b452a18d7f8b38e0e27dcefc3'
  has: 5f6040518083038185875af1
  says: after the check the logic CALLs each target with value and data, forwarding all gas
  for:
  - what
- id: nonce
  call: '0x0ba18d788769a9747996b6118ce11e2aaee98656'
  data: '0xaffed0e0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: three signed batches have run through this account
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0ba18d788769a9747996b6118ce11e2aaee98656'
  is: 588838509000
  says: the account holds 588,838,509,000 wei of its own
  for:
  - action
  - whose
- id: usetx
  tx: '0xb6b4deea2a2cbc29edd940047bbebc3c49c62064f692d0c6be532abeec9a9c8d'
  to: '0x0ba18d788769a9747996b6118ce11e2aaee98656'
  ok: true
  says: a signed batch to this account succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0ba18d78, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An EIP-7702 account whose unverified batch logic (0x89d1278c) runs a batch only when the recovered
    signer is the account itself (BadSignature otherwise), no ERC-1271 or msg.sender path; nothing breaks while
    delegated: migration notice, INFORMATIONAL (PQ-20, funds-locked, it holds a little ETH), down from the study''s
    LOW. Bytecode evidence, a candidate; the refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegate 0x89d1278c pushes ADDRESS, recovers via precompile with all gas, EQ else BadSignature; no 1626ba7e in its code; account delegates to it and holds 588,838,509,000 wei"
  claims: "aa79b5fc28c1589d1a82e2d8f1db7a053bc9936c86f8b4539143b49e7f7724b8"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Dispatcher has only nonce() and a self-key batch entry (BadSignature); three batches ran, ETH balance matches; no 1271 path; no duplicate."
  claims: "e9830769dfe8eb6b3dc165d9b6f13e598a2a135ce2061ecd039f094293c90a6f"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (9 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "b81afca116b836c4979658d0b6b648279e67fda07a51a48aa8a1408a2615a646"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 5, the accounts on the delegate at block 26,438,999, each read on the node and in its list. Judgment unchanged."
  claims: "4ac78efcf2dea5b3c442909ed24432d1f8a320af5d17f7af9ba60f8f6c0bc4db"
related: []
---

## What happens

This account delegates to logic that runs a batch of calls when the account's own key signs it. The recovered signer must equal the account itself, and no other key or ERC-1271 path exists. If the account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [account's logic](https://etherscan.io/address/0x89d1278ce5022f3b452a18d7f8b38e0e27dcefc3#code) compares the recovered address with its own and reverts with BadSignature otherwise.
- A [signed batch](https://etherscan.io/tx/0xb6b4deea2a2cbc29edd940047bbebc3c49c62064f692d0c6be532abeec9a9c8d) to this account succeeded.

## Reviewer notes

### Mechanism

The account holds an EIP-7702 delegation to unverified code at 0x89d1278c. That code has two functions: nonce() (0xaffed0e0) and a batch entry 0xeaaf7bed taking calls, nonce, deadline and a signature. The entry checks the deadline and the stored nonce, builds an EIP-712 digest whose domain is chainid and address(this), recovers it with the ecrecover precompile forwarding all gas, and requires the result to equal ADDRESS, else BadSignature (0x5cd5d233). It then stores nonce+1 and CALLs each target with value and data. Nothing else in the dispatcher sets or checks a key. Under EIP-8151 a delegated account still recovers, so the batch path keeps working; if the account takes real code, recovery returns nothing for it and the batch path closes, and EIP-3607 stops its own transactions, so its ETH (588,838,509,000 wei) would be stuck.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 accounts delegate to this code.
- Ruled out: a second key or ERC-1271 path: the dispatcher has only the selectors 0xaffed0e0 and 0xeaaf7bed, and the signature check compares with ADDRESS only.
- Ruled out: a fixed gas amount on the recovery: the STATICCALL to address 1 forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: an unused address: nonce() reads 3 and a signed batch succeeded at block 26,167,782.
- Ruled out: other addresses with this code: the family has 6 addresses; this card covers this one only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 6 -> 5, every account on the delegate at block 26,438,999 (#3670).
