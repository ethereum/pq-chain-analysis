---
id: whitelistentergate-22a6e2ae-signed-shortcut-lost
format: 2
title: Whitelist gate loses signed approvals if a whitelister takes real code
status: confirmed
severity: INFORMATIONAL
justification: A whitelister that moves to real code loses only the signed route; the direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22a6e2ae2dd12af7cc19333e70c4ba86675160bd'
  name: WhitelistEnterGate
  code: verified
  code_url: https://etherscan.io/address/0x22a6e2ae2dd12af7cc19333e70c4ba86675160bd#code
  copies: 2
  family: 8c03a067e4c839e2d7d074fe4d19afdf
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Whitelisters that move their account to real code approve accounts by calling setIsWhitelisted themselves,
  not by signature.
evidence_level: source
checks:
- id: sig
  source: '0x22a6e2ae2dd12af7cc19333e70c4ba86675160bd'
  file: lib/midnight/src/periphery/whitelist-enter-gate/WhitelistEnterGate.sol
  lines:
  - 73
  - 74
  has: address whitelister = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover and must be a whitelister
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: direct
  source: '0x22a6e2ae2dd12af7cc19333e70c4ba86675160bd'
  file: lib/midnight/src/periphery/whitelist-enter-gate/WhitelistEnterGate.sol
  lines:
  - 51
  - 52
  has: function setIsWhitelisted(
  says: a whitelister can set the whitelist by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: closed-c
  call: '0x22a6e2ae2dd12af7cc19333e70c4ba86675160bd'
  fn: CREDIT_OPEN()(bool)
  args: []
  is: false
  says: the credit side is not open
  for:
  - what
- id: closed-d
  call: '0x22a6e2ae2dd12af7cc19333e70c4ba86675160bd'
  fn: DEBT_OPEN()(bool)
  args: []
  is: false
  says: the debt side is not open
  for:
  - what
- id: rs-credit
  call: '0x22a6e2ae2dd12af7cc19333e70c4ba86675160bd'
  fn: roleSetter(bool)(address)
  args:
  - true
  is: '0xc2A7712B1AeDDb9Cb07E28AFfb5e0feaE92f1e17'
  says: the credit role setter
  for:
  - what
- id: wl-credit
  call: '0x22a6e2ae2dd12af7cc19333e70c4ba86675160bd'
  fn: isWhitelister(bool,address)(bool)
  args:
  - true
  - '0xc2A7712B1AeDDb9Cb07E28AFfb5e0feaE92f1e17'
  is: true
  says: that address is a credit whitelister
  for:
  - what
- id: wl-debt
  call: '0x22a6e2ae2dd12af7cc19333e70c4ba86675160bd'
  fn: isWhitelister(bool,address)(bool)
  args:
  - false
  - '0xc2A7712B1AeDDb9Cb07E28AFfb5e0feaE92f1e17'
  is: true
  says: that address is a debt whitelister
  for:
  - what
- id: rs-code
  code: '0xc2a7712b1aeddb9cb07e28affb5e0feae92f1e17'
  is: empty
  says: that address has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-22a6e2ae, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Whitelist gate: setIsWhitelistedWithSig recovers a whitelister with ECDSA (no ERC-1271 fallback)
    beside the direct setIsWhitelisted: PQ-19 INFORMATIONAL, signed-shortcut-lost rather than the study''s rotate-signer
    row. Both sides closed (one account with no code is role setter and whitelister). Refuter agreed, reviewer accepted;
    no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: setIsWhitelistedWithSig ecrecovers a whitelister (lines 73-74); setIsWhitelisted (51-55) writes the same entry directly; no ERC-1271; role setter has no code and is whitelister on both sides."
  claims: "cf98a878c9cec904982667b010ff95d96906957dafce6a917206a6f86490b1a9"
related: []
---

## What happens

The gate lets a whitelister approve an account to enter a market by signature. A whitelister whose account takes real code stops counting there; an EIP-7702 delegation keeps working. It can still call setIsWhitelisted itself. One address without code is whitelister on both sides.

## Evidence

- [setIsWhitelistedWithSig](https://etherscan.io/address/0x22a6e2ae2dd12af7cc19333e70c4ba86675160bd#code) recovers the signer with ecrecover and requires it to be a whitelister.
- [setIsWhitelisted](https://etherscan.io/address/0x22a6e2ae2dd12af7cc19333e70c4ba86675160bd#code) lets a whitelister make the same change by a direct call.

## Reviewer notes

### Mechanism

setIsWhitelistedWithSig (lines 58-86) recovers the signer of an EIP-712 message with ecrecover and requires isWhitelister[creditSide][signer]. setIsWhitelisted (lines 51-55) writes the same isWhitelisted entry when msg.sender is a whitelister. Under EIP-8151 a whitelister whose account has real code stops recovering and keeps the direct call. The role setter sets whitelisters (lines 45-49).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Other whitelisters: who else holds the role needs event logs, which are not read here; the same holds for them.
- Ruled out: Funds: the gate has no function that holds or moves assets.
- Ruled out: A second address runs the same code; its state is its own and is not reviewed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
