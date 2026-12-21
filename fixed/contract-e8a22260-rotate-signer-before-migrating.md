---
id: contract-e8a22260-rotate-signer-before-migrating
format: 2
title: Paid quotes stop if the quote signer's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the quoter's account takes real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8a2226099144b51be766222939d89c2a7a6d7de'
  code: bytecode
  code_url: https://etherscan.io/address/0xe8a2226099144b51be766222939d89c2a7a6d7de#code
  copies: 1
  upgradeable: 'no'
  admin: '0x81777f2a9da9280a8180b4f8a5bb3627f40c3020'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the quoter key with setQuoter before that account moves to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xe8a2226099144b51be766222939d89c2a7a6d7de'
  has: 60019060a0016020604051602081039080840390855afa
  says: a staticcall to the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xe8a2226099144b51be766222939d89c2a7a6d7de'
  has: 5b6001600160a01b031614610ced57604051635cd5d233
  says: the recovered address is compared with the loaded quoter and the call reverts with 0x5cd5d233 if they differ
  for:
  - evidence-1
  - justification
  - what
- id: slot6
  storage: '0xe8a2226099144b51be766222939d89c2a7a6d7de'
  slot: '0x6'
  is: '0x000000000000000000000000e937411fe529561680c94954af3871409a3b2930'
  says: storage slot 6, which the signature check loads, holds the quoter
  for:
  - evidence-1
  - what
- id: quoter
  call: '0xe8a2226099144b51be766222939d89c2a7a6d7de'
  fn: quoter()(address)
  is: '0xe937411fe529561680c94954af3871409a3b2930'
  says: the stored quoter key
  for:
  - evidence-2
  - what
- id: setq
  bytecode: '0xe8a2226099144b51be766222939d89c2a7a6d7de'
  has: 5b61109e611113565b6001600160a01b0381166110c55760405163d92e233d60e01b815260040160405180910390fd5b600680546001600160a01b0319166001600160a01b0383169081179091556040519081527fd49e613df4
  says: setQuoter runs the owner check, refuses the zero address, writes slot 6 and emits QuoterSet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0xe8a2226099144b51be766222939d89c2a7a6d7de'
  has: 5b6002546001600160a01b031633146107895760405163118cdaa760e0
  says: the owner check compares the caller with slot 2 and reverts with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slot2
  storage: '0xe8a2226099144b51be766222939d89c2a7a6d7de'
  slot: '0x2'
  is: '0x00000000000000000000000081777f2a9da9280a8180b4f8a5bb3627f40c3020'
  says: slot 2 holds the owner
  for:
  - evidence-2
- id: owner
  call: '0xe8a2226099144b51be766222939d89c2a7a6d7de'
  fn: owner()(address)
  is: '0x81777f2a9da9280a8180b4f8a5bb3627f40c3020'
  says: the owner that can call setQuoter
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x81777f2a9da9280a8180b4f8a5bb3627f40c3020'
  is: 28
  says: the owner has sent 28 transactions, so it is a live key
  for:
  - evidence-2
- id: qnonce
  nonce: '0xe937411fe529561680c94954af3871409a3b2930'
  is: 0
  says: the quoter has never sent a transaction
  for:
  - evidence-2
- id: qcode
  code: '0xe937411fe529561680c94954af3871409a3b2930'
  is: empty
  says: the quoter has no code at the block, so its signatures recover today
  for:
  - evidence-2
- id: no1271
  bytecode: '0xe8a2226099144b51be766222939d89c2a7a6d7de'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: tok-eth
  call: '0xe8a2226099144b51be766222939d89c2a7a6d7de'
  fn: acceptedToken(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: true
  says: ETH is accepted
  for:
  - what
- id: tok-usdt
  call: '0xe8a2226099144b51be766222939d89c2a7a6d7de'
  fn: acceptedToken(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: USDT is accepted
  for:
  - what
- id: tok-usdc
  call: '0xe8a2226099144b51be766222939d89c2a7a6d7de'
  fn: acceptedToken(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: true
  says: USDC is accepted
  for:
  - what
- id: tok-qorpo
  call: '0xe8a2226099144b51be766222939d89c2a7a6d7de'
  fn: acceptedToken(address)(bool)
  args:
  - '0x22514ffb0d7232a56f0c24090e7b68f179faa940'
  is: true
  says: QORPO is accepted
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e8a22260, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified quote payments: ECDSA must recover the quoter in slot 6, no ERC-1271; the live owner
    can setQuoter first. Judged from bytecode. Key-rotation notice: INFORMATIONAL (PQ-17), from LOW. Refuter agreed.
    Candidate: whose open.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; bytecode shows ECDSA against the quoter in slot 6, owner-only setQuoter. A migration notice at INFORMATIONAL."
  claims: "b8ffae59effceb815daa373e85b6f0df4eb7742d747ef5f5a9bff9f339aa9cb9"
related: []
---

## What happens

This contract accepts a payment in ETH, USDT, USDC or QORPO only with a quote signed by one stored quoter key, checked with ECDSA. If the quoter's account moves to real code, every quote fails until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0xe8a2226099144b51be766222939d89c2a7a6d7de#code) recovers the quote signer with ECDSA, compares it with the stored quoter and asks no ERC-1271 check.
- The [owner](https://etherscan.io/address/0x81777f2a9da9280a8180b4f8a5bb3627f40c3020) can replace the [quoter](https://etherscan.io/address/0xe937411fe529561680c94954af3871409a3b2930) with setQuoter; the quoter has never sent a transaction.

## Reviewer notes

### Mechanism

Unverified code (judged from the disassembly). The payable function 0xe38abcae builds an EIP-712 digest (domain AneeMatePay, version 1), recovers the signer with OpenZeppelin ECDSA.recover (staticcall to precompile 1 with all gas at 0x19d5), loads storage slot 6 (the quoter, read by quoter()) at 0xc76 and compares it at 0xcd0, reverting with 0x5cd5d233 on mismatch. There is no isValidSignature call (0x1626ba7e absent). setQuoter (0xf912c64b) writes slot 6 after the onlyOwner check at 0x1113, which compares caller with slot 2 (owner). The owner is an EOA with an EIP-7702 delegation and nonce 28; the quoter has no code and nonce 0. Not paused at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a quoter with code: the selector 0x1626ba7e does not appear in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to precompile 1 forwards GAS.
- Ruled out: a dead owner: owner() is a live EOA with nonce 28 and an EIP-7702 delegation, so setQuoter can be called.
- Ruled out: the row's earlier note that the trusted key is the owner: the recovered address is compared with slot 6 (quoter), not slot 2 (owner).

### Questions

- Whose money is at stake: the contract holds no ETH, USDT, USDC or QORPO at the block; does a quoted payment move the buyer's funds straight to the studio and buyback addresses (unverified code, not traced here)?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
