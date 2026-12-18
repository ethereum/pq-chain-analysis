---
id: contract-f1a2779b-fixed-signer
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
  address: '0xf1a2779b4578f1a5963bd0dca4f7ebe468b4c257'
  code: bytecode
  code_url: https://etherscan.io/address/0xf1a2779b4578f1a5963bd0dca4f7ebe468b4c257#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use the owner's unsigned batch pull for transfers once the signer's account takes real code.
evidence_level: bytecode
checks:
- id: signer-const
  bytecode: '0xf1a2779b4578f1a5963bd0dca4f7ebe468b4c257'
  has: 73933e5a768e631ca3d8f61d2b52353d103a4e16266001600160a01b03821614
  says: the recovered address is compared with the constant 0x933e5a768e631ca3d8f61d2b52353d103a4e1626
  for:
  - evidence-1
  - justification
  - what
- id: v9
  bytecode: '0xf1a2779b4578f1a5963bd0dca4f7ebe468b4c257'
  has: '617639'
  says: the failing comparison reverts with "v9"
  for:
  - evidence-1
  - what
- id: signer-eoa
  code: '0x933e5a768e631ca3d8f61d2b52353d103a4e1626'
  is: empty
  says: the fixed signer's account has no code at the block
  for:
  - justification
  - what
- id: owner
  storage: '0xf1a2779b4578f1a5963bd0dca4f7ebe468b4c257'
  slot: '0x0'
  is: '0x00000000000000000000000037718dde0d4faeefd97300ed734febeaca26d8b1'
  says: the owner checked by both functions is 0x3771…d8b1
  for:
  - what
  - whose
- id: store-b
  storage: '0xf1a2779b4578f1a5963bd0dca4f7ebe468b4c257'
  slot: '0x1'
  is: '0x00000000000000000000000057357512d063af5106b32b73967cf04a4de1dd2b'
  says: the account tokens are pulled from is 0x5735…dd2b
  for:
  - what
- id: no-upgrade
  selector: '0xf1a2779b4578f1a5963bd0dca4f7ebe468b4c257'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: signed-pull
  bytecode: '0xf1a2779b4578f1a5963bd0dca4f7ebe468b4c257'
  has: 0154604080516323b872dd60e01b81526001600160a01b039283166004820152888316602482015260
  says: after the v9 compare, transferFrom is called with slot 1 as the from account
  for:
  - what
- id: direct-batch-pull
  bytecode: '0xf1a2779b4578f1a5963bd0dca4f7ebe468b4c257'
  has: 6001600160a01b03166323b872dd8888888581811061162a57fe5b9050602002013560
  says: a loop in 0x871c87f8 calls transferFrom with arguments taken from calldata, without any recovery
  for:
  - action
  - justification
  - what
- id: direct-dispatch
  bytecode: '0xf1a2779b4578f1a5963bd0dca4f7ebe468b4c257'
  has: 63871c87f8
  says: the unsigned batch pull 0x871c87f8 is dispatched
  for:
  - what
- id: no-1271
  bytecode: '0xf1a2779b4578f1a5963bd0dca4f7ebe468b4c257'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - notes
- id: owner-live
  nonce: '0x37718dde0d4faeefd97300ed734febeaca26d8b1'
  min: 1
  says: the owner in slot 0 is an account that has sent transactions
  for:
  - whose
- id: batch-entry
  bytecode: '0xf1a2779b4578f1a5963bd0dca4f7ebe468b4c257'
  has: 905061157c565b
  says: the 871c87f8 stub decodes its arguments and jumps to 0x157c, the batch routine
  for:
  - action
  - justification
  - what
- id: batch-owner-only
  bytecode: '0xf1a2779b4578f1a5963bd0dca4f7ebe468b4c257'
  has: 5b6000546001600160a01b031633146115bf57
  says: the batch routine at 0x157c requires the caller to be the owner in slot 0
  for:
  - action
  - justification
  - what
  - whose
- id: owner-eoa
  code: '0x37718dde0d4faeefd97300ed734febeaca26d8b1'
  is: empty
  says: the owner is an account without code
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-f1a2779b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/title: the owner already pulls from any approver, slot 1 included, with no signature via
    0x871c87f8 (and 0x1239ec8c), so the fixed key moving to code takes nothing away; the row should be removed as
    not affected; action: empty; at most it should point to the existing unsigned owner path (the card was edited
    after this answer)'
- who: reader-23, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified pull contract of the same family as 0x98917c21 (same fixed key 0x933e…1626): two owner-only
    pulls need a signature recovering to that constant; the owner-only batch 0x871c87f8 makes the same transferFrom
    with no signature. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice). The refuter proposed removal on
    that unsigned path; #591 counts an owner path only when the checked signature is the owner''s own, and it is
    not, so the card stays. The reader first moved it to PQ-19 and then back to PQ-17 by step 3 of patterns.md:
    the signer itself has no direct call. Refuter''s checks, the batch''s owner gate, whose and an action were added.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 19210419/f03ea4f5 compare the recovered signer with the only PUSH20 address constant 0x933e...1626 (revert v9); the owner's batch 871c87f8 uses no signature of the owner's own"
  claims: "5306fc88edb5d17c1be3c158b73c6c109e3efe2afa014328b235052be5d04787"
related: []
---

## What happens

The owner can pull tokens from a stored account with a signature that recovers to one address fixed in the code. If that signer's account takes real code, the signed pulls stop; the owner's batch pull needs no signature and keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0xf1a2779b4578f1a5963bd0dca4f7ebe468b4c257#code) compares the recovered signer with the constant 0x933e…1626 and reverts with "v9" otherwise.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler's output. Functions 0x19210419 and 0xf03ea4f5 first require msg.sender to equal the owner in slot 0, then hash the recipient address, recover a signer from (v, r, s) with ecrecover and require it to equal the constant 0x933e5a768e631ca3d8f61d2b52353d103a4e1626 (bytecode: PUSH20 of that address, AND, EQ; else revert "v9"). On success they call transferFrom on the given token, from the account stored in slot 1 to the recipient. The constant sits in non-upgradeable code (no proxy slot, no upgrade function), so nothing can replace the key. Under EIP-8151 the recovery returns nothing once that key's account has real code, and both functions always revert. Selector 0x871c87f8 jumps to 0x157c, which requires the caller to be the owner in slot 0 and calls transferFrom in a loop with the from account and recipients taken from calldata, with no recovery; the owner can so make the same pull from the slot-1 account without the signer. Reader, 2026-12-09: PQ-17, not PQ-19: step 3 of patterns.md asks whether the key holder itself keeps a direct call; the signer 0x933e…1626 has none (only the owner may call either path), so the owner's batch is noted, not the pattern.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a way to replace the key: it is a PUSH20 constant in the runtime code, the address is not a proxy and has no upgradeTo.
- Ruled out: an ERC-1271 path for a signer with code: the decompiled signed functions have none.
- Ruled out: funds locked: the decompiled code shows other owner-only functions (e.g. 0x871c87f8) that call transferFrom on any account without a signature, and the slot-1 account's own token withdraw functions need no signature; the contract holds no ETH or priced tokens at the block. Read from decompiled code only.

### Questions

- When were 0x19210419 or 0xf03ea4f5 last called successfully? The address has no transaction in the last 90 days and its logs were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
