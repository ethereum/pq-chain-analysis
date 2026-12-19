---
id: contract-3da1aef3-signed-shortcut-lost
format: 2
title: Signed prices here are dormant; a future price signer must stay without code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a price signer the owner sets takes real code; none is set at the block.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3da1aef3f5ac3e48e79f044407c45b60a735b830"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7de903cc9a20b4cd79e83ac5b0e60c1b0d6c7503#code
  proxy_of:
  copies: 1
  family: "0x197ac394910a64713220df059b49901c3cd57ab7395861e0889d2e9a78fa7ef8"
  upgradeable:
  admin: "0x7b00d28b3a3507e93aebcfaf155ed252aa7ede91"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: When setting a price signer with setPriceSigner, pick a key that stays without code, or set another before it migrates.
evidence_level: bytecode
checks:
- id: own-dispatch
  selector: "0x3da1aef3f5ac3e48e79f044407c45b60a735b830"
  fn: "setPriceSigner(address)"
  says: the address runs its own dispatcher (setPriceSigner), so it is no proxy; it only delegatecalls a helper
  for: [proxy_of, notes]
- id: post-sel
  selector: "0x3da1aef3f5ac3e48e79f044407c45b60a735b830"
  fn: "postSignedPrices(bytes[])"
  says: postSignedPrices is in the runtime
  for: [what, evidence-1]
- id: post-call
  bytecode: "0x3da1aef3f5ac3e48e79f044407c45b60a735b830"
  has: "6016549192916001600160a01b031690737de903cc9a20b4cd79e83ac5b0e60c1b0d6c7503"
  says: postSignedPrices reads slot 0x16 and delegatecalls the helper 0x7de903cc with it
  for: [what, evidence-1]
- id: lib-ecrecover
  bytecode: "0x7de903cc9a20b4cd79e83ac5b0e60c1b0d6c7503"
  has: "60015afa"
  says: the helper calls the ecrecover precompile
  for: [what, evidence-1]
- id: set-slot
  bytecode: "0x3da1aef3f5ac3e48e79f044407c45b60a735b830"
  has: "601680546001600160a01b0319166001600160a01b03929092169182179055"
  says: setPriceSigner writes its argument into slot 0x16
  for: [justification, action, evidence-3]
- id: set-gate
  bytecode: "0x3da1aef3f5ac3e48e79f044407c45b60a735b830"
  has: "61195c6136a5565b6016805460"
  says: setPriceSigner first requires CALLER to be slot 0, the owner
  for: [justification, action, evidence-3]
- id: slot-16
  storage: "0x3da1aef3f5ac3e48e79f044407c45b60a735b830"
  slot: "0x16"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: slot 0x16, the price signer, is unset at the block
  for: [what, evidence-2]
- id: slot-0
  storage: "0x3da1aef3f5ac3e48e79f044407c45b60a735b830"
  slot: "0x0"
  is: "0x0000000000000000000000007b00d28b3a3507e93aebcfaf155ed252aa7ede91"
  says: slot 0, the owner, is 0x7b00...de91
  for: [evidence-3]
- id: owner-code
  code: "0x7b00d28b3a3507e93aebcfaf155ed252aa7ede91"
  is: contract
  says: the owner is a contract
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-19
reviews:
- who: "casparschwa:T-01a261f3-1b6f-7282-a4be-f9fc8308d10e, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: postSignedPrices passes slot 0x16 to 0x7de903cc's ecrecover compare; slot 0x16 is zero on the node, so the path is dormant as stated"
  claims: "a9fc0316d89052fc90c36ea2b6dd2245f1eb5923169f5dc14e4065c66a0d7e2a"
related: []
---

## What happens

This price router accepts signed prices posted by anyone (postSignedPrices) only from the signer stored in slot 0x16, recovered with ecrecover. No signer is set at the block, so the path is dormant; once the owner sets one, signed prices stop if that key takes real code, until it is replaced.

## Evidence

- [postSignedPrices](https://etherscan.io/address/0x3da1aef3f5ac3e48e79f044407c45b60a735b830#code) passes slot 0x16 to the helper [0x7de903cc](https://etherscan.io/address/0x7de903cc9a20b4cd79e83ac5b0e60c1b0d6c7503#code), which recovers each price signature and compares it with that address.
- [Slot 0x16](https://etherscan.io/address/0x3da1aef3f5ac3e48e79f044407c45b60a735b830#readContract) is zero at the block: no price signer is set, so no signed price can pass today.
- setPriceSigner, open only to the owner [0x7b00...de91](https://etherscan.io/address/0x7b00d28b3a3507e93aebcfaf155ed252aa7ede91) in slot 0, writes slot 0x16.

## Reviewer notes

### Mechanism

The address is no proxy: it runs its own dispatcher and delegatecalls the helper 0x7de903cc for verification. postSignedPrices has no caller check; it delegatecalls 0x7de903cc.0x701233d1 with SLOAD(0x16) as the third argument, and the helper recovers each signature (ecrecover at pc 0xd54) and compares the result with that argument (EQ at pc 0xa40). setPriceSigner requires CALLER == SLOAD(0) (pc 0x36a5) and writes slot 0x16 (pc 0x195d). With slot 0x16 zero no recovered address matches, so the path is dormant; the owner reopens it by setting a signer. Under EIP-8151 a signer with real code would recover nothing.

### Checks

- Header facts: the family counts 1 addresses at block 26,590,000; this one is the first row in file order and holds nothing.
- The proxy runtime embeds the implementation address as a constant (PUSH20, GAS, DELEGATECALL): no implementation slot, no upgrade path.
- Second reading at block 26,590,000: runtimes read from the node and matched; slots 0 and 0x16 read.
- Corrected: proxy_of was the helper 0x7de903cc; the pattern was PQ-19, but the signer is a stored key, not the poster.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: proxy_of read from the proxy runtime's embedded implementation constant; upgradeable set from the same read. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-10: read the signed entry's hashing and revert at the block; the compare target is a stored attestation record. parithosh:01a25b36-9d47 (Zhipu (GLM)).
- 2026-12-11: second reading (#1386): compare target (slot 0x16, unset) and the owner's setter read; moved to PQ-17, dormant; confirmed.
- 2026-12-11: rebased on #1563's reading; this reading keeps its own dispatcher and the unset slot-0x16 signer over the embedded-implementation reading.
