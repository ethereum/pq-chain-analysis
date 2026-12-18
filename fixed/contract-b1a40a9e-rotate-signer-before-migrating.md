---
id: contract-b1a40a9e-rotate-signer-before-migrating
format: 2
title: Signed level-up trusts a stored signer that may take code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer takes code; the one token read is dormant (no setting); owner re-keys at once.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x09d373c4b269dbf64eb6e31cc34df3fe31e87547"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Set a new signer before replacing the signer account's code; the owner can do it at once.
evidence_level: bytecode
checks:
- id: signer-getter
  selector: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  fn: signer()
  says: the code has a stored signer beside the ECDSA invalid-signature errors
  for: [what]
- id: set-signer
  selector: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  fn: setSigner(address)
  says: the code has a function that replaces the signer
  for: [action]
- id: signer
  call: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  fn: signer()(address)
  is: "0x7974cda045fd708ebe4c5e5e1780c72cb568c151"
  says: the stored signer at the block
  for: [what, evidence-2]
- id: signer-code
  code: "0x7974cda045fd708ebe4c5e5e1780c72cb568c151"
  is: empty
  says: the signer's account is a plain key today, so it still signs
  for: [justification]
- id: level-up
  bytecode: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  has: 636c4f356a
  says: the code dispatches 0x6c4f356a(address,uint8,uint256,bytes), the only function that reaches the recovery
  for: [what, evidence-1]
- id: no-1271
  selector: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector, so a signer with code is never asked through it
  for: [what]
- id: guard
  call: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  data: "0x6c19e7830000000000000000000000001111111111111111111111111111111111111111"
  from: "0x09d373c4b269dbf64eb6e31cc34df3fe31e87547"
  is: "0x"
  says: a read-only setSigner by the owner succeeds
  for: [action, justification, evidence-2]
- id: guard-other
  call: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  data: "0x6c19e7830000000000000000000000001111111111111111111111111111111111111111"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "0x118cdaa7"
  says: the same call from a random account reverts with the owner-only error
  for: [action, evidence-2]
- id: owner-code
  code: "0x09d373c4b269dbf64eb6e31cc34df3fe31e87547"
  is: delegation
  says: the owner is an EIP-7702-delegated account at the block, which still calls directly
  for: [justification, notes]
- id: gate-closed
  call: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  data: "0x6c4f356a0000000000000000000000006912c89637a0acec4f168daa5dc76ddac0c8cb620000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000413d15b8292f8ba52777458fb44def3cc2654fd0e4ca39a31bcf09bdcab141e89875a62d61d3fddfb7fa877d29061e1f58e65c0a5d115a3e461845fc7bbfc1a37e1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  override:
    "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  reverts_with: "0x76c80a56"
  says: with a test key as signer, its valid signature for the one registered token still reverts
  for: [what, evidence-3, justification]
- id: gate-open
  call: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  data: "0x6c4f356a0000000000000000000000006912c89637a0acec4f168daa5dc76ddac0c8cb620000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000006b49d200000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000413d15b8292f8ba52777458fb44def3cc2654fd0e4ca39a31bcf09bdcab141e89875a62d61d3fddfb7fa877d29061e1f58e65c0a5d115a3e461845fc7bbfc1a37e1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  override:
    "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000003": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
        "0xa186f2bd89f15420e63102e33adcb1f52f1cc6fbc197ce45a87f327b7858b94f": "0x0000000000000000000000000000000000000000000000010000000000000000"
  is: "0x"
  says: with that token's setting byte also set, the same signature is accepted
  for: [what, evidence-3, notes]
- id: cfg-empty
  storage: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  slot: "0xa186f2bd89f15420e63102e33adcb1f52f1cc6fbc197ce45a87f327b7858b94f"
  is: 0
  says: the registered token's setting slot that the level-up reads is empty
  for: [what, evidence-3, notes]
- id: registered
  storage: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  slot: "0xd6e30781b31e831c5583cb71e4782e7c296edaff9c6d0c28333fc6daee362cb8"
  is: "0x000000000000000000000000000000000000000000000000000000006b108573"
  says: the once-only registration of that token is recorded
  for: [notes]
- id: registration-event
  logs: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  topic: "0xd09339b879c3c3a22c08efecb0d34c76806ddfc63e9cd1f02f42a974d14c7147"
  from: 26544900
  to: 26545000
  count: 1
  says: a token registration is logged at block 26,544,955, topic 1 the token read here
  for: [what, evidence-3, notes]
  has: "0000000000000000000000006912c89637a0acec4f168daa5dc76ddac0c8cb62"
- id: registrar-code
  code: "0xe34ccb1898037b1de23999469530c5bd03f57bde"
  is: contract
  says: the one account allowed to register a token has code
  for: [notes]
- id: registrar-only
  call: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  data: "0xcdfecd4c00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000cc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x00000000000000000000000000000000000000aa"
  reverts_with: "0x0c6d42ae"
  says: registering a token from a random account reverts
  for: [what, notes]
- id: registrar-only-owner
  call: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  data: "0xcdfecd4c00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000cc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x09d373c4b269dbf64eb6e31cc34df3fe31e87547"
  reverts_with: "0x0c6d42ae"
  says: the signer's owner cannot register a token either
  for: [what, notes]
- id: registrar-ok
  call: "0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875"
  data: "0xcdfecd4c00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000cc000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xe34ccb1898037b1de23999469530c5bd03f57bde"
  is: "0x"
  says: the same call from the account with code is accepted
  for: [notes]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L440
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signer() is a plain key (signer-code), only the owner can setSigner (guard, guard-other), no ERC-1271, and the card states the path dormant from the setting slot read (cfg-empty, gate-closed/open)."
  claims: "bcaf190b0a21e826c7c487c0b3487e38ec8c1aaf5ce2ff1cf04c4a7feadb5ce1"
related: []
---

## What happens

An unverified contract accepts a signed per-token level-up from its stored signer, today a plain key. If that account takes code, the call stops until the owner re-keys. The one registered token read has no setting, so its level-up is refused: dormant.

## Evidence

- The [code](https://etherscan.io/address/0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875#code) has `signer()`, `setSigner(address)` and a signed level-up, 0x6c4f356a(address,uint8,uint256,bytes).
- `signer()` reads 0x7974cda0…c151, a plain key; only the owner can change it, at block 26,590,000 ([the account](https://etherscan.io/address/0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875)).
- One token is registered ([events](https://etherscan.io/address/0xb1a40a9efc6f9ffc8f2c2840dea1229f2453e875#events)); its setting slot is empty, so a valid signature for it is refused.

## Reviewer notes

### Mechanism

Decoded from bytecode: 0x6c4f356a(token, level, deadline, signature) requires the deadline not passed, a nonzero setting byte for the token (the byte at bit 64 of the second slot of its entry in the mapping at slot 4), then recovers a personal-message signature over (chain id, this contract, token, caller, level, deadline) and requires it to equal the stored signer (slot 3). gate-open shows that digest is the one checked. The code has no ERC-1271 selector (no-1271). Tokens are registered by 0xcdfecd4c, whose first test is the caller against a constant account with code (registrar-only, registrar-only-owner, registrar-ok); setSigner is owner-only (guard, guard-other).

### Checks

- registration-event and cfg-empty: the registration of the token read is logged at block 26,544,955 and its setting slot is empty (registered: its registration time is recorded).
- gate-closed and gate-open: a test key as signer; the same valid signature reverts with the setting empty and passes with the byte set. The path is dormant for that token only; a later registration or another writer of the byte could open it (see Questions).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-11: second reading on #1553: the signed function decoded (0x6c4f356a, a level-up); it stays a candidate until the token setting is read.
- 2026-12-12: #1996: read the setting: the registered token read has none, so the path is dormant; checks added (gate-closed, gate-open, cfg-empty, registration-event, registrar-*); questions below remain.
- 2026-12-12: #1996: reworded to what the checks read: the one registered token has no setting, so its signed level-up is refused; dropped the unbacked "level 1 to 20 above the current one" and the claim about other tokens (open as questions). Title, justification and What happens no longer say "Ticket game" or "a player's level", which no check reads.

### Questions

- Was any other token registered between the contract's first block (26,544,843) and the pinned block? One scan of that range, in 2,000-block windows, found only this registration; no check re-runs it under the agent gateway's window.
- Can any function other than the registration write a token's setting byte? Its writer routine has one call site, but every other storage write was not traced.
- Can the registering account (a token launcher: a replay of the registering transaction on a local fork shows it creating the token and registering it with an all-zero configuration) register a later token with the setting enabled? Not read; no check can show it without a second registration.
