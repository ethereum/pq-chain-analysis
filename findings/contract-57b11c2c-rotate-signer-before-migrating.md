---
id: contract-57b11c2c-rotate-signer-before-migrating
format: 2
title: Trading Post trades stop if its signer account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner, the same account, can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57b11c2ced3c974aa5b4669644c4b4cde3326605'
  code: bytecode
  code_url: https://etherscan.io/address/0x57b11c2ced3c974aa5b4669644c4b4cde3326605#code
  copies: 1
  upgradeable: 'no'
  admin: '0x86bf8b324dc0ef5699510ee833344037626fd4b6'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 130
impact: liveness
action: Set a new signer with setSigner before moving the signer's account to real code.
evidence_level: executed
checks:
- id: signer
  call: '0x57b11c2ced3c974aa5b4669644c4b4cde3326605'
  fn: signer()(address)
  is: '0x86bf8b324dc0ef5699510ee833344037626fd4b6'
  says: the stored signer is 0x86bf...d4b6
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x57b11c2ced3c974aa5b4669644c4b4cde3326605'
  fn: owner()(address)
  is: '0x86bf8b324dc0ef5699510ee833344037626fd4b6'
  says: the owner is the same account as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signercode
  code: '0x86bf8b324dc0ef5699510ee833344037626fd4b6'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0x86bf8b324dc0ef5699510ee833344037626fd4b6'
  is: 64
  says: the signer account has sent 64 transactions, so it is live
  for:
  - notes
- id: setsignersel
  selector: '0x57b11c2ced3c974aa5b4669644c4b4cde3326605'
  fn: setSigner(address)
  says: the code has setSigner
  for:
  - notes
- id: setsignerowner
  call: '0x57b11c2ced3c974aa5b4669644c4b4cde3326605'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x86bf8b324dc0ef5699510ee833344037626fd4b6'
  is: ''
  says: the owner can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setsignerother
  call: '0x57b11c2ced3c974aa5b4669644c4b4cde3326605'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: anyone else calling setSigner is refused as an unauthorized account
  for:
  - action
  - evidence-2
  - what
- id: no1271
  selector: '0x57b11c2ced3c974aa5b4669644c4b4cde3326605'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - notes
- id: tradetx
  tx: '0x2f6a6787abf33ecc07e141b46d8d7293f9b2a8c7abb32e94442c2954b20398e3'
  to: '0x57b11c2ced3c974aa5b4669644c4b4cde3326605'
  ok: true
  says: 'a real trade: a user''s NFT goes to the vault and a POST token is minted to the user'
  for:
  - evidence-1
  - what
  - whose
- id: replay8151
  replay: '0x2f6a6787abf33ecc07e141b46d8d7293f9b2a8c7abb32e94442c2954b20398e3'
  run: eip8151
  ok: true
  says: the trade still succeeds under EIP-8151 with the signer unchanged
  for:
  - evidence-1
  - justification
  - what
- id: replaycode
  replay: '0x2f6a6787abf33ecc07e141b46d8d7293f9b2a8c7abb32e94442c2954b20398e3'
  run: eip8151_signer_code
  ok: false
  says: the trade reverts under EIP-8151 when the signer account holds real code
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-57b11c2c-r, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The Trading Post (unverified): trades need the stored signer''s ECDSA signature; the owner, the same
    live account, replaces it with setSigner; INFORMATIONAL PQ-17, candidate with a question on why the 7702-delegation
    replay also reverts. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stored signer has no code and is the owner; setSigner succeeds from the owner and reverts for others; no ERC-1271; the study's replay reverts with code at the signer"
  claims: "60e216a6d91e86fc4ac35a394f0a2f13d6e8d8e49477ab39ab88a17d4ae58e46"
related: []
---

## What happens

The Trading Post takes a user's NFT and mints one of its own tokens only with a signature from its stored signer. If the signer's account takes real code, trades revert until the owner, the same account, sets a new signer.

## Evidence

- A [real trade](https://etherscan.io/tx/0x2f6a6787abf33ecc07e141b46d8d7293f9b2a8c7abb32e94442c2954b20398e3) succeeds under the change but reverts when the signer's account holds real code.
- [setSigner](https://etherscan.io/address/0x57b11c2ced3c974aa5b4669644c4b4cde3326605#code) replaces the signer; only the [owner](https://etherscan.io/address/0x86bf8b324dc0ef5699510ee833344037626fd4b6), the signer itself, can call it.

## Reviewer notes

### Mechanism

Unverified code. Selector 0x7ab996e6 (the trade) takes a token id in 1001-3333, the caller's NFT and a 65-byte signature; in real trades the user's NFT moves to the vault 0xdf4c...3913 and a POST token is minted to the caller. The recovery returns 0x86bf...d4b6 in all 69 traced trades, which is the value of signer() (slot 12). setSigner (0x6c19e783) writes slot 12 and is guarded by the owner (OwnableUnauthorizedAccount for anyone else). owner() is the same EOA 0x86bf...d4b6 (no code, nonce 64), with a two-step transferOwnership. Replay of trade 0x2f6a...98e3: succeeds today and under EIP-8151, reverts with real code at the signer. The owner check is by msg.sender, so an owner that has moved to real code can still call setSigner and appoint a fresh key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the runtime code has no isValidSignature(bytes32,bytes) selector (0x1626ba7e).
- Ruled out: a key that is unset or already a contract: signer() is 0x86bf...d4b6, an account with no code and nonce 64.
- Ruled out: a dead setter: an eth_call of setSigner from the owner succeeds, from another address it reverts with 0x118cdaa7.
- Ruled out: breaks by itself: replay 0xfcbafbbf...98c3 (block 26,422,061) runs out of gas under EIP-8151 at its sender's gas limit (314,910 used against a limit of 314,910). That is a sender-gas-limits issue of this address, a separate row, not folded into this notice.

### Questions

- The study's replay of trade 0x2f6a...98e3 with an EIP-7702 delegation at the signer also reverts (eip8151_signer_delegated, 70,431 gas), although EIP-8151 still recovers a delegated account and the code has no ERC-1271 selector. Does a delegation at the signer break trades here, or is that run's result an artifact of the replay? The card does not say a delegation keeps working until this is settled.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
