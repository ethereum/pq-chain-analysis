---
id: smartix-4508ef23-fixed-signer
format: 2
title: Smartix promo codes and presales stop if an option owner moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an option's owner moves its account to real code; that owner is the account that created
  the option.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b'
  name: Smartix
  code: bytecode
  code_url: https://etherscan.io/address/0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa215495db3a2923c74bf570f5253e5bc05247635'
value:
  usd: 699
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Keep each option owner's account free of real code (an EIP-7702 delegation keeps working) while its promo
  codes and presale run.
evidence_level: bytecode
checks:
- id: promo
  bytecode: '0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b'
  has: 5b60608301805160408051808201825260098082526870726f6d6f636f646560b81b602080840191909152945160009081529452922060040154612d169285929185906001600160a01b03166131d0565b
  says: promo code creation loads the option's owner (field 4 of mapping slot 9) and passes it to the signature
    check, tagged "promocode"
  for:
  - evidence-1
  - what
- id: sigcheck
  bytecode: '0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b'
  has: 613c90565b9050816001600160a01b0316816001600160a01b0316146132be5760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e617475726560781b
  says: the signature check requires the recovered address to equal the owner it was given, else reverts "Invalid
    signature"
  for:
  - evidence-1
  - what
- id: presale
  bytecode: '0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b'
  has: 613c90565b6000838152600960205260409020600401549091506001600160a01b038083169116146135525760405162461bcd60e51b8152602060048201526011602482015270496e76616c6964207369676e617475726560781b
  says: the presale mint requires the recovered address to equal the option's owner (field 4 of mapping slot 9),
    else reverts "Invalid signature"
  for:
  - evidence-1
  - what
- id: creator
  bytecode: '0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b'
  has: 60a0810189905260c08101336001600160a01b03908116825260
  says: option creation puts CALLER in the new option's record
  for:
  - justification
  - what
- id: creator-store
  bytecode: '0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b'
  has: 948601516004830180546001600160a01b031916919095161790935560
  says: option creation writes an address into field 4 of the option's record
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b'
  has: 20c13b0b
  absent: true
  says: nor through the legacy ERC-1271 selector
  for:
  - what
- id: count-before
  call: '0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b'
  fn: numberOfOptions()(uint256)
  is: '31'
  at: 26292411
  says: 31 options existed before block 26,292,412
  for:
  - evidence-2
  - justification
  - what
- id: count-after
  call: '0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b'
  fn: numberOfOptions()(uint256)
  is: '32'
  at: 26292412
  says: option 32 was created in block 26,292,412
  for:
  - evidence-2
  - justification
  - what
- id: create-tx
  tx: '0x33b64a782c6ab90d6e2bd82c38eccc368a6798599868dc88e871921d17035c96'
  to: '0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b'
  ok: true
  says: 0xef93147d's option creation in block 26,292,412 succeeded
  for:
  - evidence-2
  - justification
  - what
- id: owner32
  storage: '0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b'
  slot: '0x0be59b18168b57ec65c0c8e445cffd739914e4617bf4e1f6b492b57dcd4f78da'
  is: '0x000000000000000000000000ef93147dfa4b25f1a45e70ac275364af348e6346'
  says: option 32's owner (field 4 of options[32]) is 0xef93147d, the account that created it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner32-code
  code: '0xef93147dfa4b25f1a45e70ac275364af348e6346'
  is: empty
  says: option 32's owner has no code today
  for:
  - action
- id: owner1
  storage: '0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b'
  slot: '0x92e85d02570a8092d09a6e3a57665bc3815a2699a4074001bf1ccabf660f5a3a'
  is: '0x000000000000000000000000e1b58450171a80340dc8aebf70aeb7fc4fc18fff'
  says: option 1's owner is 0xe1b58450
  for:
  - action
- id: owner1-code
  code: '0xe1b58450171a80340dc8aebf70aeb7fc4fc18fff'
  is: empty
  says: option 1's owner has no code today
  for:
  - action
- id: promo-tx
  tx: '0x9e0be934fa838ce7a809515b6982fdbf8f1ffddbc4c9a7d39d635fbfb63405cd'
  to: '0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b'
  ok: true
  says: a signed promo code was added in block 26,292,413
  for:
  - evidence-2
- id: name
  call: '0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b'
  fn: name()(string)
  is: Smartix
  says: the token is named Smartix
  for:
  - name
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4508ef23, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to the root issue fixed-signer: Smartix (unverified code, read from the bytecode) sells tickets
    in options, each owned by the account that created it; new promo codes and presale passes need that owner''s
    ECDSA signature (the signed hash binds the caller), and no function or transfer ever changes an option''s stored
    owner, so nothing can rotate it. An owner that takes real code stops its option''s promo codes and presales:
    a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, impact liveness. In use: 9 transactions
    in 90 days. A candidate: unverified code; whose stays empty. The refuter agreed, and checked that no direct
    call does the same act. Read by the reader; no correction.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the promo-code and presale signer with options[id] field 4, written only at creation from CALLER; no ERC-1271; option 32 owner set by its creator"
  claims: "70e315f6f68cc4b7a6162ff0dff1d748667648c31a9adf9203660d58f6881122"
related: []
---

## What happens

Smartix sells tickets in options, each owned by the account that created it; new promo codes and presale mints for an option need that owner's ECDSA signature. If an owner's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x4508ef23c856c7e00d4bd1bcb3108bf30dd34d4b#code) compares the signer of a promo code or presale pass with the option's stored owner, else reverts "Invalid signature".
- 0xef93147d [created option 32](https://etherscan.io/tx/0x33b64a782c6ab90d6e2bd82c38eccc368a6798599868dc88e871921d17035c96) and [added a signed promo code](https://etherscan.io/tx/0x9e0be934fa838ce7a809515b6982fdbf8f1ffddbc4c9a7d39d635fbfb63405cd) for it.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode and one eth_call per path on a local fork of block 26,438,999. Option creation (selector 0xd5ed0e8e) stores CALLER as the option's owner, field 4 of options[id] (mapping slot 9). Promo code creation (0xec00422c) hashes the code's fields with the tag "promocode" and CALLER, refuses a signature already used, recovers it with the precompile and requires the result to equal options[id].owner (offsets 0x2cc6 to 0x32be). Mint (0x768219fb, also reached from 0xac4a0784 and two batch functions) requires, for a presale, a signature recovered to options[id].owner (offsets 0x34ea to 0x3551). Two batch functions (0x27aa67c9, 0x7817ac7c) also accept a "parent" signature recovered to the owner of a parent record (mapping slot 8, field 2), which is the parent's creator (0x46e58301). Among the 70 storage writes in the code, options[id].owner and the parent's owner are written only at creation: no function replaces them, and the contract owner (0xa215495d) cannot either. Option owners at the block: 0xe1b58450 for options 1 to 27 (and parents 1 and 2), 0xef93147d for options 28 to 32; both are plain accounts.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct way to add promo codes: the promo code counter (slot 0x15) is written only by 0xec00422c, which needs the owner's signature even when the owner sends it (the 2026-10-28 transaction was sent and signed by 0xef93147d).
- Ruled out: the old note's claim that the signer is the contract owner: slot 6 holds 0xa215495d, but every recovery is compared with an option's or a parent's stored owner.
- Ruled out: a fixed gas amount: the recovery call passes GAS (offset 0x42f5), so nothing breaks with nobody migrating.
- Ruled out: a replaceable signer: no write to an option's or a parent's owner field outside creation, so a migrating owner can only create a new option from another key.
- Ruled out: copies or proxies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
