---
id: contract-c7b7df03-rotate-signer-before-migrating
format: 2
title: Signed calls stop if this contract's signer account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer account moves to real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc7b7df036b34fb562e625b00417bdd16155ae186'
  code: bytecode
  code_url: https://etherscan.io/address/0xc7b7df036b34fb562e625b00417bdd16155ae186#code
  copies: 1
  admin: '0x039a8df29012d218396695830fe2875ee8a09647'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Set a new signer key with the owner-only setter before moving the signer's account to real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0xc7b7df036b34fb562e625b00417bdd16155ae186'
  has: 5b5f546001600160a01b0390811691161462000c7857604051638baa579f
  says: the recovered address is compared with the address in storage slot 0, and the call reverts with InvalidSignature
    when they differ
  for:
  - evidence-1
  - justification
  - what
- id: handler
  bytecode: '0xc7b7df036b34fb562e625b00417bdd16155ae186'
  has: 5b5f80620007516200074160208901896200143d565b8860200135896040013562000c1b565b6200075a575f80fd
  says: the signed function passes the calldata signature to the check and reverts if it fails
  for:
  - evidence-1
  - what
- id: seldeploy
  bytecode: '0xc7b7df036b34fb562e625b00417bdd16155ae186'
  has: 634c913b4c1462
  says: the dispatcher matches selector 0x4c913b4c, the signed function
  for:
  - what
- id: signer
  storage: '0xc7b7df036b34fb562e625b00417bdd16155ae186'
  slot: '0x0'
  is: '0x000000000000000000000000039a8df29012d218396695830fe2875ee8a09647'
  says: the stored signer is 0x039a8df2...
  for:
  - what
- id: signercall
  call: '0xc7b7df036b34fb562e625b00417bdd16155ae186'
  data: '0x64039dc1'
  is: '0x000000000000000000000000039a8df29012d218396695830fe2875ee8a09647'
  says: the signer getter returns the same address
  for:
  - what
- id: owner
  call: '0xc7b7df036b34fb562e625b00417bdd16155ae186'
  fn: owner()(address)
  is: '0x039a8df29012d218396695830fe2875ee8a09647'
  says: the owner is the same account as the signer
  for:
  - action
  - justification
  - what
- id: eoa
  code: '0x039a8df29012d218396695830fe2875ee8a09647'
  is: empty
  says: the signer account has no code at the block
  for:
  - justification
  - what
- id: setter
  bytecode: '0xc7b7df036b34fb562e625b00417bdd16155ae186'
  has: 5b62000b8d62000d6a565b6001600160a01b03811662000bb55760405163d92e233d60e01b815260040160405180910390fd5b5f80546001600160a01b038381166001600160a01b0319831681178455
  says: the setter runs the owner check, rejects the zero address and writes the new signer to slot 0
  for:
  - action
  - evidence-1
  - justification
  - what
- id: onlyowner
  bytecode: '0xc7b7df036b34fb562e625b00417bdd16155ae186'
  has: 5b638b78c6d81954331462000c19576382b429005f526004601cfd
  says: the owner check compares the caller with the owner slot and reverts Unauthorized otherwise
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selset
  bytecode: '0xc7b7df036b34fb562e625b00417bdd16155ae186'
  has: 636ef6fc5c1462
  says: the dispatcher matches selector 0x6ef6fc5c, the signer setter
  for:
  - action
  - what
- id: no1271
  bytecode: '0xc7b7df036b34fb562e625b00417bdd16155ae186'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector does not occur in the code
  for:
  - notes
- id: gas
  bytecode: '0xc7b7df036b34fb562e625b00417bdd16155ae186'
  has: 604051602081039080840390855afa
  says: the recovery forwards all remaining gas
  for:
  - notes
- id: tx
  tx: '0xed50b705bd3766721b252f02352fdadd93786346ab40f8e3d15e01038b759c81'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: a transaction to the ERC-4337 entry point succeeded
  for:
  - evidence-2
- id: txlog
  logs: '0xc7b7df036b34fb562e625b00417bdd16155ae186'
  topic: '0xd7b4770d872cf541c7302a5671e3ceb80df26b15aacab2ba0f395c3056b9ad5f'
  from: 26405441
  to: 26405441
  count: 1
  says: this contract emitted its event in that transaction's block
  for:
  - evidence-2
- id: replay
  replay: '0x82e315896c593439d9cc73dd63401e9ef0c1cf94ee1e5632f187dd4efaadb8d9'
  run: eip8151
  ok: true
  says: a real signed call still succeeds under the change when nobody migrates
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c7b7df03, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract (bytecode evidence, candidate): its signed deploy function accepts a signature
    only if it recovers the signer in slot 0, which is also the owner (an account with no code, nonce 18). The owner-only
    setter 0x6ef6fc5c writes a new signer. There is no ERC-1271 call and no fixed gas. Migration notice under PQ-17,
    INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on every part. Its only note, that the code
    has no upgrade function, leaves the card''s empty upgradeable field correct as unestablished, since the scaffold
    read nothing; no corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp/handler/setter/onlyowner bytecode present; slot 0 signer = owner 0x039a8df2, an EOA; owner-only setter 0x6ef6fc5c replaces it; no 1626ba7e or 0b135d3f in code"
  claims: "2bb2d2621e6855852f4594a6c592541c5e827417cb5e6967e1c605b755244b59"
related: []
---

## What happens

This unverified contract runs its signed functions only when the signature recovers to the signer key it stores, which is also its owner. If that account moves to real code, those calls are refused; an EIP-7702 delegation keeps working. The owner can set a new signer.

## Evidence

- The [code](https://etherscan.io/address/0xc7b7df036b34fb562e625b00417bdd16155ae186#code) compares the recovered address with the stored signer and reverts otherwise; an owner-only function replaces that signer.
- A [transaction](https://etherscan.io/tx/0xed50b705bd3766721b252f02352fdadd93786346ab40f8e3d15e01038b759c81) through an ERC-4337 entry point reached this contract and succeeded.

## Reviewer notes

### Mechanism

Unverified bytecode. Selector 0x4c913b4c dispatches to 0x72c, which calls the internal check at 0xc1b with (v, r, s) from calldata and reverts if it fails. 0xc1b reads the caller's nonce from mapping slot 1, hashes it (EIP-712, DOMAIN_SEPARATOR 0x3644e515), recovers with the ecrecover precompile (STATICCALL with all gas at 0xf44, OpenZeppelin ECDSA errors), compares the result with the address in slot 0 and reverts InvalidSignature (0x8baa579f) when they differ, then increments the caller's nonce. Selector 0x8c28b269 runs the same check alone; 0xd318976c is a view of the same comparison. Slot 0, also returned by 0x64039dc1, holds 0x039a8df2..., an account with no code at the block (nonce 18). Selector 0x6ef6fc5c (0xb83) first runs the Solady onlyOwner check (0xd6a: owner slot ~0x8b78c6d8 equals CALLER, else Unauthorized), rejects the zero address, stores the new signer in slot 0 and emits an event. The owner is the same 0x039a8df2... account; the owner check uses CALLER, so the owner can still replace the signer after its own account takes real code. In the cited transaction a 7702-delegated account 0x5c8adcbc... calls 0x4c913b4c through EntryPoint 0x4337084d...; the contract emits its event in that block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: the selector 0x1626ba7e is absent from the code, and no EXTCODESIZE occurs before the embedded child code (first one at 0x2613).
- Ruled out: Fixed gas: the recovery STATICCALL forwards GAS (0xf43), so the gas increase alone breaks nothing; the replay under EIP-8151 alone succeeds.
- Ruled out: The contracts this one creates embed their own signer slot (ERC-7201 slot 0x2486bcfc...) and checks; they are other addresses and not this card.
- Ruled out: Replay with code at the signer: the bundle still succeeds but uses 138,715 gas instead of 3,083,336, consistent with the inner signed call failing; it is not cited because a replay check records only success of the bundle.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
