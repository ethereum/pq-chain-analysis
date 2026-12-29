---
id: contract-e88fc588-fixed-signer
format: 2
title: Quotes stop settling if the fixed quote signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the quote signer takes real code, takers lose the quote and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe88fc588ea54cc568d263b2fb6934a20138346f3'
  code: bytecode
  code_url: https://etherscan.io/address/0xe88fc588ea54cc568d263b2fb6934a20138346f3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0ba6fdcd222c85bc45bbb0443f6c82780a47b9dc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the quote signer's account free of real code, or deploy a new contract with a new signer before it
  moves.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xe88fc588ea54cc568d263b2fb6934a20138346f3'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xe88fc588ea54cc568d263b2fb6934a20138346f3'
  has: 000000000000000000000000d1a8eac394f34d54a5f368ab6d78cbf0ec893f5b6001600160a01b03908116911614155f
  says: the recovered address is compared (EQ) with the code constant 0xd1a8…3f5b
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xe88fc588ea54cc568d263b2fb6934a20138346f3'
  data: '0xf413bdb3'
  is: '0x000000000000000000000000d1a8eac394f34d54a5f368ab6d78cbf0ec893f5b'
  says: the contract reports 0xd1a8…3f5b as its quote signer
  for:
  - action
  - justification
  - what
- id: eoa
  code: '0xd1a8eac394f34d54a5f368ab6d78cbf0ec893f5b'
  is: empty
  says: the signer's account has no code at the block, so its signatures still recover today
  for:
  - what
- id: paused
  call: '0xe88fc588ea54cc568d263b2fb6934a20138346f3'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - what
- id: "who-sends"
  tx: "0xaafe168410ee66d5e0211d01bd05c0c1e428806758705d2d812bcf7b972f43cb"
  to: "0xe88fc588ea54cc568d263b2fb6934a20138346f3"
  ok: true
  says: "an account other than the key sent a signed quote, and it succeeded"
  for:
  - what
  - justification
  - notes
- id: pays-owner
  logs: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 26480267
  to: 26480267
  topics: ["0x000000000000000000000000bf2986970c77924cbdbd8699432ccbd55a307d68", "0x0000000000000000000000000ba6fdcd222c85bc45bbb0443f6c82780a47b9dc"]
  count: 1
  says: "the taker's USDC went straight to the owner's Safe in the signed call"
  for: [notes]
- id: holds-none
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe88fc588ea54cc568d263b2fb6934a20138346f3"]
  is: 0
  says: "the contract holds no USDC"
  for: [notes]
- id: signer-nonce
  nonce: "0xd1a8eac394f34d54a5f368ab6d78cbf0ec893f5b"
  is: 0
  says: "the quote signer has sent no transaction at the block"
  for: [notes]
- id: owner
  call: "0xe88fc588ea54cc568d263b2fb6934a20138346f3"
  fn: "owner()(address)"
  is: "0x0ba6fdcd222c85bc45bbb0443f6c82780a47b9dc"
  says: "the owner is 0x0ba6...b9dc"
  for: [notes]
- id: owner-safe
  call: "0x0ba6fdcd222c85bc45bbb0443f6c82780a47b9dc"
  fn: "VERSION()(string)"
  is: "1.5.0"
  says: "the owner answers as a Safe, version 1.5.0"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-e88fc588, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified sale contract: both buy paths take a signed quote only when ECDSA recovers 0xd1a8…3f5b,
    a constant in the code (no code at the block), and reject others with InvalidQuote(); no setter, no upgrade,
    no ERC-1271. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration notice: the quote signer must move its account
    to code). Not paused, not ended, holds no ETH. Candidate on bytecode evidence. Refuter agreed; no correction
    by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the quote signer is the code constant 0xd1a8\u20263f5b compared at 0x13ef after ecrecover; it is the only key constant (the other is the owner Safe), and the signer has no code"
  claims: "ac31f778341f277391e7962010088aa98ecc3f9d8f2dee90d896e7a0a62cb50e"
- who: "skylenet:T-01a2c045-47c7-7583-9904-0aa30d3e30e9, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode EQ-compares the ecrecover result with the PUSH32 constant 0xd1a8..3f5b that 0xf413bdb3 returns; not paused; a settled quote's trace shows the taker sending it"
  claims: "02f86c4e40fbe6f3486c736ad980541a315e7f49e768a9830950790ce9eddd3c"
related: []
---

## What happens

This contract accepts a signed quote only when ECDSA recovers one signer written into its code. If that signer's account moves to real code, no quote is accepted again and takers can't make it vouch; an EIP-7702 delegation keeps working. The contract is not paused at the block.

## Evidence

- [Bytecode](https://etherscan.io/address/0xe88fc588ea54cc568d263b2fb6934a20138346f3#code) compares the recovered address with the constant 0xd1a8eac394f34d54a5f368ab6d78cbf0ec893f5b.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. The quote path hashes the quote, applies the 'Ethereum Signed Message:\n32' prefix (PUSH32 at 0x0ec5), splits a 65-byte signature (0x1861) and calls precompile 1 with all gas (PUSH1 1 GAS STATICCALL at 0x195c). At 0x13f0 the recovered address is compared with PUSH32 0xd1a8eac394f34d54a5f368ab6d78cbf0ec893f5b and the call goes on only when they are equal. The constant is an immutable: it sits in the runtime code (also returned by selector 0xf413bdb3), so no storage write changes it, and the code has no proxy slots or DELEGATECALL (facts). The signer has no code and nonce 0 at the block. Owner is 0x0ba6fdcd222c85bc45bbb0443f6c82780a47b9dc (a Safe proxy); paused() is false. The taker sends the quote. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). 

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: the address is a code constant (immutable), returned by 0xf413bdb3; no storage slot holds it.
- Ruled out: an ERC-1271 path: the only comparison of the recovered address found is the EQ with the constant at 0x141e; no isValidSignature selector (0x1626ba7e) appears in the selector list.
- Ruled out: a fixed gas amount to the precompile: the call passes GAS (all remaining gas).
- Whose money: a signed quote moves the taker's own USDC straight to the owner's Safe in the taker's call (transaction 0x166cec9b…71de), and the contract keeps nothing. So a refused quote takes no payment and locks none.
- Whether an owner-only function can settle a sale without a quote is not read. It would not change this finding, where a refusal costs only the quote.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: someone other than the signer loses and can't make it vouch (#6011).
- 2026-12-28: the open questions are answered from a settled quote (#6055).
- 2026-12-29: confirmed; the signer's nonce and the owner Safe read at the block (#6335).
