---
id: contract-14755e36-7702-own-key-only
format: 2
title: Account's signature check stops working if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the account takes this logic as real code; its EIP-7702 delegation keeps signatures
  valid.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14755e36e7188e946c5e65a17447336ecad5b065'
  code: bytecode
  code_url: https://etherscan.io/address/0x14755e36e7188e946c5e65a17447336ecad5b065#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic that accepts another key, before giving this account real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x14755e36e7188e946c5e65a17447336ecad5b065'
  is: delegation
  target: '0x30593c42c8e931dd2b51d933ff5db341fa3b47ad'
  says: the account holds an EIP-7702 delegation to 0x30593c42
  for:
  - action
  - evidence-2
  - justification
  - what
- id: own
  bytecode: '0x30593c42c8e931dd2b51d933ff5db341fa3b47ad'
  has: 5f306102cf858585610640565b6001600160a01b0316146102eb576001600160e01b03196102f4565b630b135d3f60e11b
  says: isValidSignature compares the recovered address with ADDRESS and returns 0x1626ba7e only on a match, else
    0xffffffff
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0x30593c42c8e931dd2b51d933ff5db341fa3b47ad'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery routine calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: batch
  bytecode: '0x30593c42c8e931dd2b51d933ff5db341fa3b47ad'
  has: 336001600160a01b037f000000000000000000000000b911d04eb917ebbea6501ef855c4509525a14919
  says: the mint and sweep functions require the caller to be the fixed batcher address
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x14755e36e7188e946c5e65a17447336ecad5b065'
  is: 0
  says: the account holds no ETH at the block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-14755e36, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated LOW to INFORMATIONAL (PQ-20), candidate (bytecode only): the account is an EIP-7702
    delegation to 0x30593c42, whose ERC-1271 check accepts a signature only when it recovers to the account itself;
    only real code at the account would break it. Mint and sweep run for a fixed batcher without a signature. Holds
    0 ETH; whose open. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: the account is an EIP-7702 delegation, and the delegated ERC-1271 check accepts only a signature recovering to the account itself. It breaks only if the account takes this logic as real code: a PQ-20 notice at INFORMATIONAL, candidate on bytecode evidence."
  claims: "f3269cb894fe22ef6e33ee3a1bd1a03df70dcb2be52ee47a9ab0f571dd9c3cc1"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-run ok: 1271 magic only when recovery equals ADDRESS; batcher mint/sweep paths signature-free and stated to survive; no ETH; no duplicate."
  claims: "a18dbffe8f249e3794f88243455411f23e1fdb6d8703a5f69390eb484221466e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "6385a9c3c5ce55dbe788372a8cb3a3ee1272c7606d9a6bcfb218cf3b19cd8b81"
related: []
---

## What happens

This account delegates to logic whose signature check (ERC-1271) accepts a signature only when it recovers to the account itself. If the account takes this logic as real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- The [delegated code](https://etherscan.io/address/0x30593c42c8e931dd2b51d933ff5db341fa3b47ad#code) returns the ERC-1271 magic value only when the recovered address is the account's own.
- The [account](https://etherscan.io/address/0x14755e36e7188e946c5e65a17447336ecad5b065) delegates to that code and holds no ETH.
- Its [sweep and mint functions](https://etherscan.io/address/0x30593c42c8e931dd2b51d933ff5db341fa3b47ad#code) run only for one fixed batcher address and check no signature.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to 0x30593c42. There, isValidSignature (0x1626ba7e, entry 0x2c3) calls a recovery routine (0x640) that reads a 65- or 64-byte signature, rejects high s and bad v, and calls the ecrecover precompile with all remaining gas (STATICCALL at 0x7c1). The result is compared with ADDRESS; on a match it returns 0x1626ba7e, otherwise 0xffffffff. No stored key and no other signer is consulted. The mint function (0x31bd9347, check at 0x2ff) and the NFT sweep (0x62caf2b9, check at 0x4e0) require CALLER to equal the immutable batcher 0xb911d04eb917ebbea6501ef855c4509525a14919; the sweep calls transferFrom(this, 0x51e17f97eadb777ff5114819303d1bbe8f9e23f4, id) on a given token. Neither checks a signature, so they keep working if the account takes this logic as real code; only the account's own signatures stop validating.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: a fixed gas amount: the recovery STATICCALL gets GAS (0x7c0), so nothing breaks at activation with nobody migrating.
- Ruled out: a second signer or ERC-1271 fallback: the only comparison is with ADDRESS (0x2c4-0x2d9); the code has no SLOAD-based key.
- Ruled out: funds locked by migrating: the account holds no ETH at the block, and the batcher's sweep moves NFTs out without a signature, so impact is liveness; other tokens it may hold were not read.
- Ruled out: the two latest transactions in the dossier went to 0x4bad0a8345e3cae8e6fe3ff317757b5510e1e4bc, not to this account; they are not cited.
- Ruled out: the 52 other addresses that run this code were not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: copies 53 -> 1, every account on the delegate at block 26,438,999 (#3670); 50 left out, in another delegate's list.
