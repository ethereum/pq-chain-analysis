---
id: contract-d9d3a894-rotate-signer-before-migrating
format: 2
title: Sale listings with a signed extra stop if the signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the stored signer's account moves to real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd9d3a894e2926d6d3da9a26608be4a075d7c4071'
  code: bytecode
  code_url: https://etherscan.io/address/0xd9d3a894e2926d6d3da9a26608be4a075d7c4071#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb7784f0b98d049bb73435044c5879cc78365f168'
value:
  usd: 755
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer key with function 0x046dc166 before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: listsel
  says: the listing function that checks the signature is in the runtime code
  bytecode: '0xd9d3a894e2926d6d3da9a26608be4a075d7c4071'
  has: 63b10c440c
  for:
  - what
- id: setsel
  says: the owner-only function that writes the signer slot is in the runtime code
  bytecode: '0xd9d3a894e2926d6d3da9a26608be4a075d7c4071'
  has: 63046dc166
  for:
  - action
  - justification
- id: sload6
  bytecode: '0xd9d3a894e2926d6d3da9a26608be4a075d7c4071'
  has: 611999565b600654
  says: after hashing the listing message the code loads storage slot 6, the signer it compares with
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0xd9d3a894e2926d6d3da9a26608be4a075d7c4071'
  slot: '0x6'
  is: '0x0000000000000000000000003e3673232d6099ea92cbe285d71cd86402bff1db'
  says: the stored signer is 0x3e36...f1db
  for:
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0x3e3673232d6099ea92cbe285d71cd86402bff1db'
  is: empty
  says: the signer's account has no code yet
  for:
  - evidence-1
- id: owner
  storage: '0xd9d3a894e2926d6d3da9a26608be4a075d7c4071'
  slot: '0x0'
  is: '0x000000000000000000000000b7784f0b98d049bb73435044c5879cc78365f168'
  says: the owner, who may set the signer, is 0xb778...f168
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0xb7784f0b98d049bb73435044c5879cc78365f168'
  min: 2719
  says: the owner is a live account that has sent transactions
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d9d3a894, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified listing contract (read from bytecode and a decompile): a sale listing whose fourth
    argument is non-zero needs an Ethereum-Signed-Message ECDSA signature recovering the key in slot 6 (0x3e36…f1db,
    a key account), no ERC-1271; plain listings need none. The owner, a live key account, overwrites slot 6 with
    0x046dc166. Re-rated from LOW to INFORMATIONAL PQ-17; a candidate on unverified code. The refuter agrees and
    confirmed the slot comparison in the bytecode.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks hold at the block and the bytecode confirms the setter of slot 6 is gated on caller == slot 0 and the signed listing compares with slot 6 after hashing; a replaceable stored signer whose holder rotates before migrating is PQ-17, INFORMATIONAL, liveness, with a correct action."
  claims: "f82e6fbc4574a9ba98d6cf44e0fe695cf459368351adc9e5803a19633a4b322b"
related: []
---

## What happens

This unverified sale contract lets a token owner list a token; a listing with a non-zero fourth argument also needs a signature from one key kept in storage. If that key's account moves to real code, those listings fail; an EIP-7702 delegation keeps working.

## Evidence

- The [runtime code](https://etherscan.io/address/0xd9d3a894e2926d6d3da9a26608be4a075d7c4071#code) compares the recovered signer with storage slot 6, which holds 0x3e3673232d6099ea92cbe285d71cd86402bff1db.

## Reviewer notes

### Mechanism

Decompiled reading (heimdall). Function 0xb10c440c(uint256,uint256,uint256,uint256,bytes) checks the caller owns the token (ownerOf on the token contract), bounds the price, records the sale and transfers the token in. When its fourth argument is non-zero it requires a 65-byte signature, recovers it with ecrecover and requires the result to equal the address in storage slot 6 (PUSH1 06 SLOAD after the message hash). Function 0x046dc166(address) writes slot 6 and is gated on msg.sender == slot 0, the owner, an account with 2,719 transactions. The signer at the block is 0x3e36...f1db, with no code and nonce 0; it is a signing key, not a sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the decompiled listing function compares the recovered address only (no isValidSignature selector call).
- Ruled out: fixed gas: the scan finds no constant gas on the recovery.
- Ruled out: listings with a zero fourth argument need no signature, so plain listings keep working; only the signed variant breaks.

### Questions

- What the fourth argument of the listing function selects (the decompiled code does not show its meaning), and whether anyone still lists: the last recovery in the public table is at block 15,639,646 and nobody called the contract in the 90 days to the block.
- Whose the 0.418 ETH held is: the withdrawer (slot 5, the owner) can take it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
