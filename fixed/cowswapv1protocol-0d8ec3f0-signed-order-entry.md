---
id: cowswapv1protocol-0d8ec3f0-signed-order-entry
format: 2
title: Vault order owners lose signed order placement if their account takes code
status: confirmed
severity: INFORMATIONAL
justification: Orders are only signed; a 65-byte signature from an account with code stops recovering.
category: migration-notice
pattern: PQ-21
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0d8ec3f0a4c29b89ccb266ffa480a44bb7545464"
  name: "CoWSwapV1Protocol"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0d8ec3f0a4c29b89ccb266ffa480a44bb7545464#code
  proxy_of: "0x338852f54c10f487ee44f6f6169d3a4377c12c71"
  copies: 1
  family: "0x05e2a6db140bef9cfcef0d48fe90727856faca710470f8bd66d95fdeb5cf4165"
  upgradeable: "yes"
  admin: "0xf11f7b03971329963a8d6588d04db182febc7cfa"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Place orders through the ERC-1271 wrapped encoding once the signer's account takes code.
evidence_level: source
checks:
- id: signer-src
  source: "0x338852f54c10f487ee44f6f6169d3a4377c12c71"
  file: src/protocols/cowswap/CoWSwapV1Protocol.sol
  lines: [365, 374]
  has: "(signer, err,) = ECDSA.tryRecover(digest, signerSig);"
  says: a 65-byte order signature recovers with ecrecover; the wrapped branch is ERC-1271 only
  for: [what, evidence-1, justification, action]
- id: entry-src
  source: "0x338852f54c10f487ee44f6f6169d3a4377c12c71"
  file: src/protocols/cowswap/CoWSwapV1Protocol.sol
  line: 33
  has: "wallet has no single key to recover — a Safe's signature is its owners' signatures"
  says: orders are the protocol's entries, signed off-chain and asserted on settlement
  for: [what, justification]
sources:
- who: "skylenet:T-01a25b90-97ea-7272-b943-a895a55a9cab"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  pattern: PQ-21
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: 65-byte order signatures recover with ecrecover and the wrapped branch is ERC-1271 only (signer-src), so a migrated signer keeps the wrapped encoding"
  claims: "a1ab3456b7c614a1ce86a9190d8526fc1b8b5b52e95b554440f67051061379e9"
related: []
---

## What happens

This Bitty VaultOrder instance accepts orders only as signatures: a 65-byte signature recovers with ecrecover; the wrapped branch asks ERC-1271. A signer whose account takes real code loses the 65-byte path; the wrapped encoding still works if the new code answers ERC-1271.

## Evidence

- [_signerOf](https://etherscan.io/address/0x338852f54c10f487ee44f6f6169d3a4377c12c71#code) recovers 65-byte signatures with ecrecover and validates wrapped ones through ERC-1271 only.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (with an owner that can upgrade) of CoWSwapV1Protocol 0x338852f54c10f487ee44f6f6169d3a4377c12c71, a CoW-order wrapper. _signerOf (lines 365-374) recovers a 65-byte signature with ECDSA.tryRecover; any other encoding decodes to (signer, inner) and asks the signer's contract through ERC-1271. The comment at lines 355-363 states the wrapped branch is ERC-1271 only, never ECDSA. An order signer whose account takes real code cannot recover on the 65-byte path under EIP-8151; the act stays open only through the wrapped encoding, if their new code answers ERC-1271. Nothing the account holds is affected.

### Checks

- Header facts: this address alone, at block 26,590,000; it holds nothing.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
