---
id: contract-98917c21-fixed-signer
format: 2
title: Signed token pull needs a fixed signer; the owner's unsigned batch pull stays
status: candidate
severity: INFORMATIONAL
justification: 'A migration notice: the fixed signer has no direct call of its own; the owner still pulls by its
  unsigned batch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98917c210cd8e751846446f25b8618753cfd3f75'
  code: bytecode
  code_url: https://etherscan.io/address/0x98917c210cd8e751846446f25b8618753cfd3f75#code
  copies: 3
  family: 7584071b6abe3822dd2403c95b1076f0
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Use the owner's unsigned batch pull for transfers once the signer's account takes real code.
evidence_level: bytecode
checks:
- id: signed-entry
  bytecode: '0x98917c210cd8e751846446f25b8618753cfd3f75'
  has: a00135611a8b565b34
  says: the f03ea4f5 stub decodes its arguments and jumps to 0x1a8b, the routine that recovers and compares with
    the constant signer
  for:
  - what
- id: signer-const
  bytecode: '0x98917c210cd8e751846446f25b8618753cfd3f75'
  has: 73933e5a768e631ca3d8f61d2b52353d103a4e16266001600160a01b0382161461
  says: the recovered address is compared with a constant signer fixed in the code
  for:
  - evidence-1
  - justification
  - what
- id: signer-state
  code: '0x933e5a768e631ca3d8f61d2b52353d103a4e1626'
  is: empty
  says: the signer has no code at the block
  for:
  - justification
  - what
- id: owner
  storage: '0x98917c210cd8e751846446f25b8618753cfd3f75'
  slot: '0x0'
  is: '0x00000000000000000000000037718dde0d4faeefd97300ed734febeaca26d8b1'
  says: the owner is 0x37718dde...d8b1
  for:
  - what
  - whose
- id: owner-eoa
  code: '0x37718dde0d4faeefd97300ed734febeaca26d8b1'
  is: empty
  says: the owner is an account without code
  for:
  - whose
- id: pull
  storage: '0x98917c210cd8e751846446f25b8618753cfd3f75'
  slot: '0x1'
  is: '0x0000000000000000000000006d257862798d4e73d0b3b6b39a2713539ffe1294'
  says: the wallet tokens are pulled from is 0x6d257862...1294
  for:
  - what
- id: batch-entry
  bytecode: '0x98917c210cd8e751846446f25b8618753cfd3f75'
  has: 610c17565b
  says: the 1239ec8c stub jumps to 0x0c17, the batch routine
  for:
  - action
  - justification
  - what
- id: batch-owner-only
  bytecode: '0x98917c210cd8e751846446f25b8618753cfd3f75'
  has: 6000546001600160a01b03163314610c5a
  says: the batch routine requires the caller to be the owner in slot 0
  for:
  - action
  - justification
  - what
  - whose
- id: batch-pull
  bytecode: '0x98917c210cd8e751846446f25b8618753cfd3f75'
  has: 6001600160a01b03166323b872dd868684818110610cf057fe5b6001546001600160a01b0360209092029390930135
  says: the batch routine calls transferFrom from the slot-1 wallet for each recipient, with no recovery on the
    way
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
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-98917c21, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified contract: the owner-only signed pull 0xf03ea4f5 needs a signature recovering to a
    constant key 0x933e…1626 (all gas) before transferFrom from a stored wallet; the owner-only batch 0x1239ec8c
    does the same pull with no signature. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice). The second
    author and refuter had PQ-19; the verifier rejected that and the reader agrees: patterns.md step 3 asks whether
    the key holder itself keeps a direct call, and the signer has none (only the owner calls either path), so the
    batch is noted, not the pattern. Earlier: the first card cited a setter selector and missed the batch, sent
    back with feedback.md. The reader filled severity and impact, left empty by the second author.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: f03ea4f5 recovers and compares with the only PUSH20 address constant 0x933e...1626, which nothing writes; the owner's batch pull uses no signature of the owner's own"
  claims: "72c61a27457c9ccd0b512b3bcdae4b6c0adbc2f3cb7c416806ebb8d96c5920ca"
related: []
---

## What happens

The owner can pull tokens from a stored wallet with a signature that recovers to one address fixed in the code. If that signer's account takes real code, this signed pull stops; the owner's batch pull from the same wallet needs no signature and keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x98917c210cd8e751846446f25b8618753cfd3f75#code) compares the recovered address with the constant 0x933e5a768e631ca3d8f61d2b52353d103a4e1626.

## Reviewer notes

### Mechanism

Selector 0xf03ea4f5 (token, to, amount, v, r, s) jumps to the routine at 0x1a8b, which requires the caller to be the owner in slot 0, recovers a signer with the ecrecover precompile and requires it to equal the constant 0x933e...1626, then calls token.transferFrom(slot-1 wallet, to, amount). Selector 0x1239ec8c (token, address[], uint256[]) jumps to 0x0c17, which requires the caller to be the owner in slot 0 and calls token.transferFrom(slot-1 wallet, to[i], amount[i]) in a loop, with no recovery. The constant appears once in the code and no function writes it, so the signer cannot be replaced; selector 0xf0c47fa8 only writes slot 3. Reader, 2026-12-09: PQ-17, not PQ-19: step 3 of patterns.md asks whether the key holder itself keeps a direct call; the signer 0x933e…1626 has none (only the owner may call either path), so the owner's batch is noted, not the pattern.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: ERC-1271: the code has no isValidSignature selector.
- Ruled out: a signer that already has code: the signer account has no code at the block.
- Ruled out: funds locked: the tokens stay in the slot-1 wallet, an account without code, and the owner's unsigned batch pull reaches them; this contract holds no ETH.
- Ruled out: a replaceable signer: 0xf0c47fa8 is an owner-only setter of slot 3, not of the signer.

### Questions

- Is the signed pull still used? The dossier lists no calls in the last 90 days, and logs were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
