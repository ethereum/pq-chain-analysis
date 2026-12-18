---
id: contract-2a2094af-fixed-signer
format: 2
title: NFT mint trusts one signer key that no function can replace
status: candidate
severity: INFORMATIONAL
justification: Mints work until the signer's account takes real code; no function replaces the stored signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a2094af9498a6fb00baec139877bde87075e5de'
  code: bytecode
  code_url: https://etherscan.io/address/0x2a2094af9498a6fb00baec139877bde87075e5de#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb431226827e6aa6dd115d4fbb3540f0d1f5f57ba'
value:
  usd: 107
  basis: held
activity:
  txs_90d: 2
impact: liveness
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x2a2094af9498a6fb00baec139877bde87075e5de'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls precompile 1 (ecrecover) forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signerslot
  bytecode: '0x2a2094af9498a6fb00baec139877bde87075e5de'
  has: 600d54
  says: the code reads the stored signer from slot 13
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x2a2094af9498a6fb00baec139877bde87075e5de'
  has: 496e76616c6964204d696e74205369676e6174757265
  says: the code carries the revert 'Invalid Mint Signature'
  for:
  - evidence-1
  - what
- id: nosetter
  bytecode: '0x2a2094af9498a6fb00baec139877bde87075e5de'
  has: 600d55
  absent: true
  says: the code has no direct store to slot 13
  for:
  - justification
  - what
- id: signer
  storage: '0x2a2094af9498a6fb00baec139877bde87075e5de'
  slot: '0xd'
  is: '0x000000000000000000000000daa503bb46582a30cbbb8fa9ac2288744781cf1d'
  says: the stored mint signer is 0xdaa503bb...cf1d
  for:
  - justification
  - what
- id: signereoa
  code: '0xdaa503bb46582a30cbbb8fa9ac2288744781cf1d'
  is: empty
  says: the signer is a plain account today
  for:
  - what
- id: notupgradeable
  storage: '0x2a2094af9498a6fb00baec139877bde87075e5de'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'no EIP-1967 implementation slot: the contract is not a proxy'
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a2094af-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified code, read from bytecode and a decompile. The mint path loads the signer from storage
    slot 13 (PUSH1 0x0d SLOAD at 0x1839), hashes a message that includes CALLER, recovers it with a STATICCALL to
    precompile 1 forwarding all gas (0x2b9e GAS, 0x2b9f STATICCALL) and reverts with ''Invalid Mint Signature''
    when they differ. Slot 13 holds 0xdaa503bb...cf1d, a plain account with nonce 0. INFORMATIONAL PQ-17 under fixed-signer
    (was LOW); a candidate on bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by checks that re-ran true; an independent scan of all 32 SSTOREs resolves each slot to a literal other than 13 or a mapping, so no function replaces the signer. PQ-17 INFORMATIONAL with impact liveness fits a stored signer that only stops working if its holder moves to real code; open questions properly keep it a candidate with an empty action."
  claims: "0d3f7b0ead9448edb8cdbbb1cd7e0a2c7b36b5dbb807ab0d39126b35324303f7"
related: []
---

## What happens

This NFT contract mints only when a stored signer key signed the mint for the caller, checked with ECDSA. If that signer's account moves to real code, mints are refused; an EIP-7702 delegation keeps working. No function replaces the signer.

## Evidence

- [Bytecode](https://etherscan.io/address/0x2a2094af9498a6fb00baec139877bde87075e5de#code) recovers the mint signer with ecrecover and reverts with Invalid Mint Signature on a mismatch.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompile. The mint path loads the signer from storage slot 13 (PUSH1 0x0d SLOAD at 0x1839), hashes a message that includes CALLER, recovers it with a STATICCALL to precompile 1 forwarding all gas (0x2b9e GAS, 0x2b9f STATICCALL) and reverts with 'Invalid Mint Signature' when they differ. Slot 13 holds 0xdaa503bb...cf1d, a plain account with nonce 0. The code reads slot 13 at two places only (0x10a0, a config getter, and 0x1839) and none of its 32 SSTOREs writes slot 13; the owner's setters write the sale root (slot 12), fee address, reveal time, royalty and limits. The contract is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the mint compares the recovered address with the stored signer only.
- Ruled out: a fixed gas amount: the STATICCALL forwards GAS.
- Ruled out: a setter for the signer: no SSTORE in the code writes slot 13; updateSaleConfigRoot writes slot 12, the sale root.

### Questions

- Is any sale still open under the stored sale root, or have mints ended? The owner can set a new root, so the path is not closed for good.
- Who holds the signer key 0xdaa503bb...cf1d (the platform or the collection's team)? The action is left empty until that is known.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
