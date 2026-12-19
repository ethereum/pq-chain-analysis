---
id: contract-fc4ee415-rotate-signer-before-migrating
format: 2
title: Taoway Quote's signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Settlements stop only if the signer key moves to real code; the owner can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a'
  code: bytecode
  code_url: https://etherscan.io/address/0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6233982783e86e58033f1e55fe90a221d39b2e59'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Set a new signer with setSigner before the signer account takes real code; the owner, now the same account,
  can still call it after.
evidence_level: bytecode
checks:
- id: signer
  call: '0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a'
  fn: signer()(address)
  is: '0x6233982783e86e58033f1e55fe90a221d39b2e59'
  says: the stored signer is 0x6233…2e59
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a'
  fn: owner()(address)
  is: '0x6233982783e86e58033f1e55fe90a221d39b2e59'
  says: the owner is the same account
  for:
  - action
  - evidence-2
  - what
- id: relayer
  call: '0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a'
  fn: relayer()(address)
  is: '0x6233982783e86e58033f1e55fe90a221d39b2e59'
  says: the relayer is the same account
  for:
  - evidence-2
  - what
- id: paused
  call: '0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: eoa
  code: '0x6233982783e86e58033f1e55fe90a221d39b2e59'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-2
  - what
- id: nonce
  nonce: '0x6233982783e86e58033f1e55fe90a221d39b2e59'
  min: 32
  says: the signer account has sent transactions, so its key is live
  for:
  - notes
- id: ecrecover
  bytecode: '0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - what
- id: tx
  tx: '0xc5b3c1b714fdbb268adc90a707ca85c4d058dcc971f407aa38bf41ad72611b42'
  to: '0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a'
  ok: true
  says: a settlement sent by the relayer succeeded on 2026-10-27
  for:
  - evidence-1
- id: settle-ok
  call: '0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a'
  data: '0x696b2e57000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000002e0000000000000000000000000000000000000000000000000000000000005f3700000000000000000000000000000000000000000000000000000000000000360000000000000000000000000379d69aafc693f573652aa07887f8f4eee63bfb7000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000200d43f2e0bda7d451ee08ee2cd6b1760a92e3842a46a5625cee3d885a54dfec75e00000000000000000000000000000000000000000000000000000000000000c8000000000000000000000000000000000000000000000000000000000000138800000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000c3b081a2dde67c52bda291c11347cf51bf1fbecfb2b2d41d3cdc0834e4725d1e000000000000000000000000000000000000000000000000000000006ae111cf00000000000000000000000000000000000000000000000000000000000021050000000000000000000000000000000000000000000000000000000000000004736166750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000047361667500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c68747470733a2f2f74616f7761792e78797a2f6170692f6d6574612f3532333630656461333861343461343100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ac77aa817b57d676c553c82966e5b46b6d0847fe4a76486086fc8ca5013fac2954c0caf90ef8e2b3d80be70881e7baa9eaf2da6454f24c56dfb65921c6f37f011b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411e26e04ff307b55ca1f24ed722be673f118a2bbe0005c83e75bb4f658a75464755e4ca11a8a7c2f4022996182d50c3f7d994e06ab29b8d8a4dc19ff06e8b7ad61b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x6233982783e86e58033f1e55fe90a221d39b2e59'
  at: 26286473
  is: '0x000000000000000000000000a9bf4d385c4d3faec754fa1572d8eaf350ae1105'
  says: re-running that settlement just before its block succeeds
  for:
  - evidence-1
  - what
- id: settle-bad
  call: '0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a'
  data: '0x696b2e57000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000002e0000000000000000000000000000000000000000000000000000000000005f3700000000000000000000000000000000000000000000000000000000000000360000000000000000000000000379d69aafc693f573652aa07887f8f4eee63bfb7000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000200d43f2e0bda7d451ee08ee2cd6b1760a92e3842a46a5625cee3d885a54dfec75e00000000000000000000000000000000000000000000000000000000000000c8000000000000000000000000000000000000000000000000000000000000138800000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000c3b081a2dde67c52bda291c11347cf51bf1fbecfb2b2d41d3cdc0834e4725d1e000000000000000000000000000000000000000000000000000000006ae111cf00000000000000000000000000000000000000000000000000000000000021050000000000000000000000000000000000000000000000000000000000000004736166750000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000047361667500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c68747470733a2f2f74616f7761792e78797a2f6170692f6d6574612f3532333630656461333861343461343100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ac77aa817b57d676c553c82966e5b46b6d0847fe4a76486086fc8ca5013fac2954c0caf90ef8e2b3d80be70881e7baa9eaf2da6454f24c56dfb65921c6f37f011b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411e26e04ff307b55ca1f24ed722be673f118a2bbe0005c83e75bb4f658a75464755e4ca11a8a7c2f4022996182d50c3f7d994e06ab29b8d8a4dc19ff06e8b7ad61b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x6233982783e86e58033f1e55fe90a221d39b2e59'
  at: 26286473
  override:
    '0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000271000000000000000000000000000000000000000beef'
  reverts_with: '0x5cd5d233'
  says: with only the stored signer replaced, the same settlement reverts with BadSignature()
  for:
  - evidence-1
  - justification
  - what
- id: slot7
  call: '0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a'
  fn: signer()(address)
  override:
    '0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000007': '0x000000000000000000271000000000000000000000000000000000000000beef'
  is: '0x000000000000000000000000000000000000bEEF'
  says: the replaced storage word is the one signer() returns
  for:
  - evidence-1
- id: set-owner
  call: '0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x6233982783e86e58033f1e55fe90a221d39b2e59'
  override:
    '0x6233982783e86e58033f1e55fe90a221d39b2e59':
      code: '0x00'
  is: 0x
  says: the owner can call setSigner even when its account has code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-other
  call: '0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a'
  data: '0x6c19e783000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: any other caller of setSigner is refused
  for:
  - evidence-2
- id: no1271
  selector: '0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 check
  for:
  - notes
- id: no1271old
  selector: '0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 check
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fc4ee415, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Taoway Quote settlement contract: each quote must be signed by one stored signer key,
    recovered by ECDSA with no ERC-1271 path; one account without code is signer, owner and sole relayer, so no
    other party holds a signature to enforce later (not PQ-15). Re-rated LOW to INFORMATIONAL PQ-17; the owner rotates
    the key with setSigner before migrating. Candidate on bytecode evidence, with an open question on escrowed tokens.
    Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-running the real settlement succeeds and reverts with BadSignature when only slot 7 (signer) changes; signer, owner and relayer are one account without code that can call setSigner even with code; no ERC-1271 selector. Candidate with an open escrow question; INFORMATIONAL PQ-17 fits."
  claims: "430faec80d22f78fc7a2476a579939f61c578ee7a465a7e40c18c307933a5514"
related: []
---

## What happens

This contract settles a quote when its relayer submits it with a signature from the stored signer key. If the signer's account takes real code, settlements fail until the owner, today the same account, sets a new signer. An EIP-7702 delegation keeps working.

## Evidence

- [A real settlement](https://etherscan.io/tx/0xc5b3c1b714fdbb268adc90a707ca85c4d058dcc971f407aa38bf41ad72611b42) succeeds when re-run as sent, and reverts with BadSignature when only the stored signer is changed.
- The [contract's](https://etherscan.io/address/0xfc4ee415ef7fcfd62ed82cfb94a24413204be85a#code) signer, owner and relayer are one account without code; its owner can call setSigner.

## Reviewer notes

### Mechanism

Unverified code. The settle function (selector 0x696b2e57) requires the relayer as caller and recovers signatures through the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL). Re-running the real settlement at block 26,286,473 from the relayer succeeds; the same call with only the signer field of slot 7 replaced reverts with BadSignature(), so the recovered address is compared with the stored signer. Slot 7 holds signer() (an override of it changes what signer() returns). setSigner(address) is owner-only (OwnableUnauthorizedAccount for others) and checks the caller only, so it still works when the owner's account has code. At the block the signer, owner, relayer and treasury are one EOA, 0x6233982783e86e58033f1e55fe90a221d39b2e59, with nonce 32; the contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature(bytes32,bytes) nor isValidSignature(bytes,bytes) is in the code.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas.
- Ruled out: an upgrade path: the tool reads no proxy and upgradeable no.
- Ruled out: a dormant contract: paused() is false and the settle function ran in October 2026.
- Ruled out: the settlement also recovers a second, per-quote address (the quote's creator in the traced transactions); what it is compared with was not read, and it is a separate lead, not part of this card.

### Questions

- Which tokens does the contract hold in escrow at block 26,438,999, and whose are they? It holds none of the six tokens in allTokens, but deposits can take other tokens, and listing them needs transfer logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
