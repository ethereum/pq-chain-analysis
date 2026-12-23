---
id: contract-f57760c0-rotate-signer-before-migrating
format: 2
title: Fungo Puzzle mints stop if its signer key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  code: bytecode
  code_url: https://etherscan.io/address/0xf57760c0f36cd701d46baea3c4319a69a7c16df7#code
  copies: 1
  admin: '0xe0d0ec6b4ae25bc16849eacebbf7cb99ffd5f9f7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 595
impact: liveness
action: Replace the signer key with setSigner before the signer's account moves to real code.
evidence_level: executed
checks:
- id: name
  call: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  fn: name()(string)
  args: []
  is: Fungo Puzzle
  says: the token's name is Fungo Puzzle
  for:
  - what
- id: signer
  call: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  fn: signer()(address)
  args: []
  is: '0xf6c03082a485f52093abc297fc59c63e0adaefdc'
  says: the stored signer key at the block
  for:
  - evidence-1
  - justification
  - what
- id: signer-slot
  storage: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  slot: '0xc'
  is: '0x000000000000000000000000f6c03082a485f52093abc297fc59c63e0adaefdc'
  says: the signer is kept in storage slot 12
  for:
  - what
- id: set-signer-owner
  call: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0xe0d0ec6b4ae25bc16849eacebbf7cb99ffd5f9f7'
  is: []
  says: the owner can call setSigner at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-signer-other
  call: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  fn: setSigner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x412b39c9fb62ebbc74cfc044c04cdbbb1077b6ce'
  reverts_with: '0x118cdaa7000000000000000000000000412b39c9fb62ebbc74cfc044c04cdbbb1077b6ce'
  says: anyone else calling setSigner is refused as an unauthorized account
  for:
  - action
  - evidence-1
- id: owner
  call: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  fn: owner()(address)
  args: []
  is: '0xe0d0ec6b4ae25bc16849eacebbf7cb99ffd5f9f7'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - what
- id: owner-eoa
  code: '0xe0d0ec6b4ae25bc16849eacebbf7cb99ffd5f9f7'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-1
  - justification
- id: owner-live
  nonce: '0xe0d0ec6b4ae25bc16849eacebbf7cb99ffd5f9f7'
  min: 5
  says: the owner has sent transactions
  for:
  - notes
- id: paused
  call: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  fn: paused()(bool)
  args: []
  is: false
  says: minting is not paused at the block
  for:
  - what
- id: no-1271
  selector: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: no-1271-legacy
  selector: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 selector
  for:
  - what
- id: mint-tx
  tx: '0x63d229be5150b8312f22ae9ed0a584ff05db5252b533db4107ecf293d6378a7b'
  to: '0xf57760c0f36cd701d46baea3c4319a69a7c16df7'
  ok: true
  says: a buyer's mint call to this contract succeeded
  for:
  - evidence-2
  - what
- id: replay-today
  replay: '0x63d229be5150b8312f22ae9ed0a584ff05db5252b533db4107ecf293d6378a7b'
  run: today
  ok: true
  says: the mint replays as it ran
  for:
  - evidence-2
  - what
- id: replay-code
  replay: '0x63d229be5150b8312f22ae9ed0a584ff05db5252b533db4107ecf293d6378a7b'
  run: eip8151_signer_code
  ok: false
  says: with real code at the signer under EIP-8151, the mint reverts
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f57760c0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: justification: mints with tight sender gas limits already fail under EIP-8151 with nobody migrating
    (both dossier replays run out of gas at the sender''s limit); the card should not say mints work until the signer
    migrates.; breaks-by-itself: a rated PQ-18 finding (sender''s gas limit, LOW) on this contract is missing beside
    this notice.; what-1 wording: the cited mint paid no ETH; ''buyers'' should be ''minters'', and the card does
    not say whose money is at stake. (the card was edited after this answer)'
- who: reader-61, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Fungo Puzzle mints only on a signature from one stored signer; the live owner can replace it
    with setSigner: INFORMATIONAL under PQ-17. Corrections after the refuter: the justification no longer says mints
    work until the signer migrates (EIP-8151 alone breaks them at the sender''s gas limit, which the address''s
    sender-gas-limits row carries), and ''buyers'' became ''minters''; resubmitted and accepted.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer() and slot 12 hold one key, runtime code recovers via precompile 0x01 with no 1271 call; owner EOA (nonce 5) can call setSigner, others revert 0x118cdaa7; paused() false"
  claims: "a750682b5435469f6abe142cb7877e2eeb03b8e59f7343b86c316e8d45a6c869"
related: []
---

## What happens

Fungo Puzzle mints its NFTs to minters who bring a signature from one signer key that the contract stores. If that key's account takes real code, the signature no longer counts and mints revert. Minting is not paused, and the owner can install a new signer key.

## Evidence

- [The contract](https://etherscan.io/address/0xf57760c0f36cd701d46baea3c4319a69a7c16df7#code) stores one signer key; its owner, an account without code, can replace it with setSigner.
- [A real mint](https://etherscan.io/tx/0x63d229be5150b8312f22ae9ed0a584ff05db5252b533db4107ecf293d6378a7b) succeeds today; replayed with real code at the signer under EIP-8151, it reverts.

## Reviewer notes

### Mechanism

The code is unverified; this reading comes from the decompiled code and the chain. The mint entry (selector 0x9de6e558, arguments: two words, the recipient, a uint64 deadline and a signature) requires that the contract is not paused, that the recipient is the caller and that the deadline has not passed, then hashes the request (EIP-712, domain 'PuzzlePictures') and recovers the signer; the recovered address must be the stored signer (slot 12, signer()), which the traced recoveries (476 of 478 return this signer) and the replay with code at the signer (revert) bear out. setSigner (0x6c19e783) is owner-only (OpenZeppelin Ownable2Step: OwnableUnauthorizedAccount for anyone else) and writes slot 12. The owner is an account without code with nonce 5; pendingOwner is unset. The signer has never sent a transaction (nonce 0) and has no code; it recovered in 476 transactions of the two-week trace window, matching minted() = 476.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b is in the runtime code, and the replay with code at the signer reverts.
- Ruled out: a dead or renounced owner: owner() is an account without code that has sent 5 transactions, and an eth_call of setSigner from it succeeds at the block.
- Ruled out: a closed path: paused() is false at the block and the last traced mint is at block 26,438,997.
- Ruled out: a direct mint without the signature: no other mint function appears in the decompiled code (a lead from decompiled code only).
- Ruled out: a separate rated issue: the same mint replayed under EIP-8151 alone runs out of gas at its sender's gas limit (163,685; 161,238 used today). That is the sender-gas-limits row of this address, not this notice; the reader links the two.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
