---
id: contract-217ba70a-rotate-signer-before-migrating
format: 2
title: Hybrid smart account locks if its owner key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the owner key's account takes real code; the owner can be replaced first with rotateOwner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a'
  code: bytecode
  code_url: https://etherscan.io/address/0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a#code
  copies: 3
  family: 659168298ba5cb38d7f3f84064b42e80
  upgradeable: 'no'
  admin: '0x3a171eb0124597b802fa31e457d3b4559c4320c2'
value:
  usd: 8
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: no-vouch
action: Replace the owner with rotateOwner, in a user operation, before moving the owner key's account to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a'
  has: 60015afa
  says: the signature is recovered by a staticcall to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: owner-compare
  bytecode: '0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a'
  has: 5b5f549091506001600160a01b03166001600160a01b0390911614155f
  says: the recovered address is compared with the owner in storage slot 0
  for:
  - evidence-1
  - justification
  - what
- id: verifier-call
  bytecode: '0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a'
  has: 7f000000000000000000000000f8c296bc674ea7848409c719c7455af1047b3ffd5afa
  says: the second half of the signature goes to a fixed external verifier
  for:
  - what
- id: verifier
  call: '0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a'
  fn: verifier()(address)
  is: '0xf8c296bc674ea7848409c719c7455af1047b3ffd'
  says: the account names its post-quantum verifier
  for:
  - what
- id: entrypoint
  call: '0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a'
  fn: entryPoint()(address)
  is: '0x433709009b8330fda32311df1c2afa402ed8d009'
  says: the account's EntryPoint is the v0.8 EntryPoint
  for:
  - what
- id: no-1271
  bytecode: '0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a'
  has: 1626ba7e
  absent: true
  says: the code never asks an owner through ERC-1271
  for:
  - what
- id: owner
  call: '0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a'
  fn: owner()(address)
  is: '0x3a171eb0124597b802fa31e457d3b4559c4320c2'
  says: the owner key is set
  for:
  - evidence-1
  - what
  - whose
- id: owner-code
  code: '0x3a171eb0124597b802fa31e457d3b4559c4320c2'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: rotate-store
  bytecode: '0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a'
  has: 6bffffffffffffffffffffffff60a01b5f5416175f55
  says: rotateOwner writes the new owner into storage slot 0
  for:
  - action
  - evidence-2
  - justification
- id: rotate-ep
  call: '0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a'
  data: '0x3c037ee3000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x433709009b8330fda32311df1c2afa402ed8d009'
  is: 0x
  says: rotateOwner succeeds when the EntryPoint calls it
  for:
  - action
  - evidence-2
  - justification
- id: rotate-self
  call: '0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a'
  data: '0x3c037ee3000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a'
  is: 0x
  says: rotateOwner succeeds when the account calls itself
  for:
  - action
  - evidence-2
- id: rotate-owner-reverts
  call: '0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a'
  data: '0x3c037ee3000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3a171eb0124597b802fa31e457d3b4559c4320c2'
  reverts_with: '0xf2654006'
  says: rotateOwner reverts with NotSelfOrEntryPoint when the owner key calls it directly
  for:
  - evidence-2
- id: execute-guard
  call: '0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a'
  fn: execute(address,uint256,bytes)()
  args:
  - '0x3a171eb0124597b802fa31e457d3b4559c4320c2'
  - '1'
  - 0x
  from: '0x3a171eb0124597b802fa31e457d3b4559c4320c2'
  reverts_with: '0xd663742a'
  says: execute reverts unless the EntryPoint calls it, even for the owner key
  for:
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a'
  is: '4453019479640000'
  says: the account holds about 0.0045 ETH of its owner's
  for:
  - whose
- id: validate-sel
  bytecode: '0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a'
  has: '19822f7c'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-217ba70a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ERC-4337 account in use (EntryPoint nonce 1), read from bytecode and calls: a user
    operation runs only if ecrecover returns the owner in slot 0 and a fixed post-quantum verifier also accepts;
    no ERC-1271. rotateOwner replaces the owner only from the EntryPoint or the account itself, and execute runs
    only for the EntryPoint, so the owner must be rotated by a user operation before its account takes real code;
    unprepared, the account''s ETH and deposit stay stuck (impact funds-locked). It breaks only if the owner moves
    that account to real code: migration notice, LOW to INFORMATIONAL, same pattern. Refuter agreed; no corrections.
    Candidate: bytecode evidence. Two other addresses run this code.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Validation fails unless ecrecover equals the slot-0 owner (ecrecover, owner-compare); rotateOwner works only from self or EntryPoint, and execute and rotateOwner revert for the owner key directly"
  claims: "b9a2df9342dfebdae890229670ebe4d28d2c51c52c55f09f0ddcde43a23cf5b3"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "c9e3660f605a88ec1133ef2d1624b50ede52fee667965fce76809ec61b706c14"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block. validateUserOp recovers the ECDSA half of the hybrid signature and compares it with the stored owner, then asks the fixed verifier; no ERC-1271 path, execute and rotateOwner take only the EntryPoint or the account itself (the owner key's direct calls revert), so the owner's key is never recovered where its code could have run first and no vouch can be set: unfixed no-vouch holds."
  claims: "18e7f9180b4e61fd96f3a116e7de5cdf2629eb98f6863cfb411244544e651c36"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "18e7f9180b4e61fd96f3a116e7de5cdf2629eb98f6863cfb411244544e651c36"
related: []
---

## What happens

This account runs a user operation only with an ECDSA signature from its stored owner and a verifier signature. If the owner's account takes real code, the ECDSA check fails and the account is stuck; validateUserOp runs where the owner's code cannot run first, so no vouch can be set.

## Evidence

- The [bytecode](https://etherscan.io/address/0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a#code) recovers the signer with ecrecover and fails validation unless it equals the owner in storage.
- [rotateOwner](https://etherscan.io/address/0x217ba70a5d3f4ec60e54a23cabdea6f1edc8de9a#code) replaces the owner when the account or its EntryPoint calls it; a call from the owner key itself reverts.

## Reviewer notes

### Mechanism

Unverified ERC-4337 account (EntryPoint 0x4337...d009 as an immutable). validateUserOp (0x19822f7c) splits the signature with a self staticcall to decodeHybridSignature (0xdc609fea), recovers the ECDSA part with a staticcall to precompile 0x01 that forwards all gas (bytecode 0xbde: PUSH1 1 GAS STATICCALL), and returns 1 (signature failure) unless the recovered address is non-zero and equals slot 0 (owner, bytecode 0xaa3). It then staticcalls the immutable verifier 0xf8c2...3ffd (selector 0x2bf6eda8) with pkSeed (slot 1), pkRoot (slot 2), the hash and the post-quantum part, and returns 0 only if that answers 1. execute and executeBatch revert unless the caller is the EntryPoint (error 0xd663742a). rotateOwner (0x3c037ee3) and rotateKeys (0x83995c7d) require the caller to be the account itself or the EntryPoint (error NotSelfOrEntryPoint 0xf2654006), so the owner is replaced by a user operation that still carries a valid owner signature. Under EIP-8151 an owner with real code recovers nothing, so every user operation fails validation and the ETH held here and the deposit at the EntryPoint (about 0.00035 ETH) stay put.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the code holds no 0x1626ba7e selector and makes no call to the owner.
- Ruled out: a direct path for the owner key: execute and rotateOwner revert when the owner key calls them (calls at the block).
- Ruled out: a gas fault: the recovery forwards all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: the key unset or already a contract: owner() is 0x3a17...20c2, which has no code at the block.
- Ruled out: an unused address: the EntryPoint nonce of this account is 1, so one user operation has run; two other addresses run the same code and are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: re-read under R3/R4, the owner, 2026-12-25: only the holder loses; stays INFORMATIONAL.

