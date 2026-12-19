---
id: contract-00000000f5f7-rotate-signer-before-migrating
format: 2
title: Swap router's signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key moves to real code; the owner can replace it first with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000f5f768104927654ea7e6bd18dae7db58'
  code: bytecode
  code_url: https://etherscan.io/address/0x00000000f5f768104927654ea7e6bd18dae7db58#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0000337fc3dbc479b02907f97c1638de5c9cd537'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the signer key's account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x00000000f5f768104927654ea7e6bd18dae7db58'
  has: 60015afa
  says: the code calls the ECDSA recovery precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x00000000f5f768104927654ea7e6bd18dae7db58'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 isValidSignature function
  for:
  - notes
- id: setsigner
  selector: '0x00000000f5f768104927654ea7e6bd18dae7db58'
  fn: setSigner(address)
  says: setSigner(address) is in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-get
  call: '0x00000000f5f768104927654ea7e6bd18dae7db58'
  fn: signer()(address)
  is: '0x00000000FB97182623365605DbaBf13f416DdD1d'
  says: the stored signer
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x00000000f5f768104927654ea7e6bd18dae7db58'
  slot: '0x3'
  is: '0x00000000000000000000000000000000fb97182623365605dbabf13f416ddd1d'
  says: the signer is kept in storage slot 3
  for:
  - what
- id: signer-eoa
  code: '0x00000000fb97182623365605dbabf13f416ddd1d'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: owner
  call: '0x00000000f5f768104927654ea7e6bd18dae7db58'
  fn: owner()(address)
  is: '0x0000337fc3dbc479b02907f97c1638de5c9cd537'
  says: the owner is set at the block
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-dae7db58-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read by decompiling. swapAndSell and swapAndBridge take a deadline and v, r,
    s; the code recovers the signer through the precompile (PUSH1 1, GAS, STATICCALL, so all gas is forwarded) with
    a zero-address check, in the shape of a common ECDSA library. signer() returns storage slot 3, an externally
    owned key at the block. setSigner(address) writes slot 3 and is restricted to the owner (slot 0), an externally
    owned account. swapAndBridge also needs a token messenger, unset at the block (slot 2 zero), which the owner
    can set. INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode evidence, as the author found and the refuter
    agrees.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check holds at the block: an ECDSA recovery that forwards all gas, a stored signer key with no code, and setSigner restricted to a live owner account (a call from the owner succeeds and one from another address reverts with OwnableUnauthorizedAccount). The PQ-17 INFORMATIONAL notice, the action and the open questions that keep it a candidate fit the rules."
  claims: "eeaabfd420cb08b2c2a3b796817be0e5b564fae74349885682991b4e64e79a7f"
related: []
---

## What happens

This unverified swap router recovers an ECDSA signer and keeps one signer address in storage. The signer is a plain key today; if it moves to real code its signatures stop recovering. An EIP-7702 delegation keeps working. The owner can replace the signer.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x00000000f5f768104927654ea7e6bd18dae7db58#code) calls the ECDSA recovery with all remaining gas and has setSigner and signer functions.

## Reviewer notes

### Mechanism

Unverified code, read by decompiling. swapAndSell and swapAndBridge take a deadline and v, r, s; the code recovers the signer through the precompile (PUSH1 1, GAS, STATICCALL, so all gas is forwarded) with a zero-address check, in the shape of a common ECDSA library. signer() returns storage slot 3, an externally owned key at the block. setSigner(address) writes slot 3 and is restricted to the owner (slot 0), an externally owned account. swapAndBridge also needs a token messenger, unset at the block (slot 2 zero), which the owner can set.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the recovery forwards all remaining gas (GAS before STATICCALL), so the new price does not break it.
- Ruled out: ERC-1271: no isValidSignature selector (0x1626ba7e) in the code.
- Ruled out: unset key: slot 3 holds a non-zero externally owned signer.

### Questions

- Which signed message the signature covers and that the recovered address is compared with slot 3 is read from decompiled code only; a verified source or a replay would confirm it.
- Who holds the signer key (the owner's service or another party) is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
