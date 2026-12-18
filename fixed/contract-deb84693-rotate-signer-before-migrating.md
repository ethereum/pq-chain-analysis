---
id: contract-deb84693-rotate-signer-before-migrating
format: 2
title: Shop's signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Purchases stop if the signer's account takes real code; the COO can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdeb846935bca44c8a098cb87c5108c21b255a609'
  code: bytecode
  code_url: https://etherscan.io/address/0xdeb846935bca44c8a098cb87c5108c21b255a609#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 104
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with the COO-only setter before the current signer's account moves to real code.
evidence_level: bytecode
checks:
- id: msg
  bytecode: '0xdeb846935bca44c8a098cb87c5108c21b255a609'
  has: 43727970746f6e53686f7070696e675374726565743a207369676e617475726520696e76616c6964
  says: the code carries the 'signature invalid' revert of the signed purchase
  for:
  - evidence-1
  - justification
  - what
- id: nofallback
  bytecode: '0xdeb846935bca44c8a098cb87c5108c21b255a609'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: signer
  storage: '0xdeb846935bca44c8a098cb87c5108c21b255a609'
  slot: '0x2'
  is: '0x000000000000000000000000fe660b0b810e3dbdebd4e88f31a77742be0038eb'
  says: the stored signer is set
  for:
  - evidence-1
  - justification
  - what
- id: signereoa
  code: '0xfe660b0b810e3dbdebd4e88f31a77742be0038eb'
  is: empty
  says: the signer's account has no code yet
  for:
  - notes
- id: setsel
  bytecode: '0xdeb846935bca44c8a098cb87c5108c21b255a609'
  has: 6c19e783
  says: the signer setter selector is in the code
  for:
  - action
  - justification
  - what
- id: access
  storage: '0xdeb846935bca44c8a098cb87c5108c21b255a609'
  slot: '0x0'
  is: '0x0000000000000000000000001a94fce7ef36bc90959e206ba569a12afbc91ca1'
  says: the access contract that names the COO
  for:
  - action
- id: coo
  call: '0x1a94fce7ef36bc90959e206ba569a12afbc91ca1'
  fn: cooAddress()(address)
  is: '0xa61934Faf9E176Ad7E6B4dCA15039B9ee3870144'
  says: a COO is set
  for:
  - action
  - justification
  - what
- id: coolive
  nonce: '0xa61934faf9e176ad7e6b4dca15039b9ee3870144'
  min: 2772
  says: the COO account has sent transactions
  for:
  - notes
- id: tx
  tx: '0x200546c3c4c5a88a378b9ba8e644417ccc9c8d312a1848b9b0269dfc3aba85a2'
  to: '0xdeb846935bca44c8a098cb87c5108c21b255a609'
  ok: true
  says: a signed purchase succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-deb84693-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Decompiled: function 0x95b568eb(storeId, deadline, price, signature) recovers the signer with
    OpenZeppelin ECDSA (all gas forwarded to the precompile), requires it to equal the address in slot 2 (''CryptonShoppingStreet:
    signature invalid''), then checks the deadline, that the store exists and the ETH paid. Function 0x6c19e783
    writes slot 2 when msg.sender equals cooAddress() of the access contract in slot 0. Slot 2 holds 0xfe660b0b810e3dbdebd4e88f31a77742be0038eb,
    an account with no code and nonce 0; the COO 0xa61934faf9e176ad7e6b4dca15039b9ee3870144 has sent 2,772 transactions.
    INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Each claim matches its checks at the block: the stored signer and its no-code account, the signature-invalid revert, the COO-gated signer setter (a call from the COO succeeds and a call from any other address reverts) and the signed purchase; PQ-17, INFORMATIONAL and liveness follow the rules."
  claims: "9f77aa221760c6f141a93eca458c09cd63b627df1def822b48991edad10431b0"
related: []
---

## What happens

This shop contract accepts a paid purchase only with an ECDSA signature from one stored signer key. If that signer's account takes real code, purchases are refused until the COO sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0xdeb846935bca44c8a098cb87c5108c21b255a609#code) rejects a purchase whose recovered signer differs from the stored one.
- A [signed purchase](https://etherscan.io/tx/0x200546c3c4c5a88a378b9ba8e644417ccc9c8d312a1848b9b0269dfc3aba85a2) went through this path.

## Reviewer notes

### Mechanism

Decompiled: function 0x95b568eb(storeId, deadline, price, signature) recovers the signer with OpenZeppelin ECDSA (all gas forwarded to the precompile), requires it to equal the address in slot 2 ('CryptonShoppingStreet: signature invalid'), then checks the deadline, that the store exists and the ETH paid. Function 0x6c19e783 writes slot 2 when msg.sender equals cooAddress() of the access contract in slot 0. Slot 2 holds 0xfe660b0b810e3dbdebd4e88f31a77742be0038eb, an account with no code and nonce 0; the COO 0xa61934faf9e176ad7e6b4dca15039b9ee3870144 has sent 2,772 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a fixed gas for the recovery: the decompiled recovery forwards all gas, and the scanner found no constant.
- Ruled out: an unset signer: slot 2 is non-zero.

### Questions

- Which store ids still exist at the block (only creation and deletion logs show it); if none, no purchase can succeed until the COO creates one.
- Whose money the received ETH is (it is withdrawn by the CFO), and who holds the signer key.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
