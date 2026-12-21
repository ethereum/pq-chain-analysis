---
id: contract-b1d39657-signed-shortcut-lost
format: 2
title: CoW order key 0xcfe5… loses its signature path once its account has code
status: candidate
severity: INFORMATIONAL
justification: Its order signature stops once the key has real code; the key can still pre-sign the same order by
  a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb1d39657ca16fd08883c5fbb03e1488457a285e3'
  code: decompiled
  code_url: code/0x9ef552ad510c855c8aa448e6b83b056431abe873339560e41ff712089b18c35e.sol
  copies: 161
  family: ebf836d3bd23273c3fe8565057a69d08
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Have key 0xcfe5… call setPreSignature on its orders before moving its account to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xb1d39657ca16fd08883c5fbb03e1488457a285e3'
  has: 9360809260ff5f9560405194855216868401526040830152606082015282805260015afa
  says: isValidSignature lays out hash, v, r, s in memory and calls the ecrecover precompile (address 1) with STATICCALL
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xb1d39657ca16fd08883c5fbb03e1488457a285e3'
  has: 5b6001600160a01b038181167f000000000000000000000000cfe5660d6c55906ec8c488a466bd4f77f77eec88909116146107cc56
  says: the recovered address is compared with the constant 0xcfe5660d… and the mismatch path jumps to the revert
    helper at 0x7cc
  for:
  - evidence-1
  - justification
  - what
- id: presign
  bytecode: '0xb1d39657ca16fd08883c5fbb03e1488457a285e3'
  has: 337f000000000000000000000000cfe5660d6c55906ec8c488a466bd4f77f77eec886001600160a01b031681146107cc565b7f0000000000000000000000009008d19f58aabd9ed0d60971565aa8510560ab416001600160a01b0316803b15610146575f928361075e936040519687958694859363ec6cb13f60e0
  says: setPreSignature checks CALLER == 0xcfe5660d…, then calls the CoW settlement with selector setPreSignature,
    no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: revert
  bytecode: '0xb1d39657ca16fd08883c5fbb03e1488457a285e3'
  has: 5b156107d45750565b63472511eb
  says: the shared compare helper reverts with selector 0x472511eb when the two addresses do not match
  for:
  - evidence-1
  - evidence-2
- id: keyeoa
  code: '0xcfe5660d6c55906ec8c488a466bd4f77f77eec88'
  is: empty
  says: the fixed key holds no code (an EOA) at the block
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b1d39657, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified CoW-order ERC-1271 wrapper: it recovers an order signature against a constant key; once
    that key has real code the signed order fails, but the key can pre-sign the same order by calling setPreSignature
    directly, so nothing locks. Moved to signed-shortcut-lost, PQ-19, INFORMATIONAL (160 other copies not covered).
    Refuter agreed with no objection.'
related: []
---

## What happens

This contract answers ERC-1271 for CoW orders, recovering the signature and accepting only key 0xcfe5…, fixed in its code. Once that key has real code the signed order fails, but the same key can still pre-sign the order with a direct call.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xb1d39657ca16fd08883c5fbb03e1488457a285e3#code) recovers the signer with ecrecover and reverts unless it is 0xcfe5…, a constant in the bytecode.
- [setPreSignature](https://etherscan.io/address/0xb1d39657ca16fd08883c5fbb03e1488457a285e3#code) forwards to the CoW settlement contract when the caller is 0xcfe5…, with no signature.

## Reviewer notes

### Mechanism

Disassembled runtime, no verified source. isValidSignature (selector 0x1626ba7e, entry 0x307) rebuilds the order hash from the order data passed in the signature bytes, recovers the trailing 65-byte ECDSA signature with the ecrecover precompile (STATICCALL to address 1 at offset 0xb9f), and at offset 0x427 compares the recovered address with the constant 0xcfe5660d6c55906ec8c488a466bd4f77f77eec88; the shared helper at 0x7cc reverts (selector 0x472511eb) unless they match. setPreSignature (selector 0xec6cb13f, entry 0x68c) checks CALLER == 0xcfe5660d… at 0x6d0 through the same 0x7cc helper, with no signature, then calls setPreSignature on the CoW settlement contract 0x9008d19f58aabd9ed0d60971565aa8510560ab41 at 0x744. callApprove, callTransfer and callVaultRepay move tokens when CALLER is 0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b (a contract) or 0xcfe5660d… (0xc7-0x146), again by direct call. Key 0xcfe5… is an account with no code and nonce 207 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 161 addresses run this code.
- Ruled out: a lock: the contract holds no ETH or priced tokens at the block, and every path (pre-signing, token moves) needs only a direct call from 0xcfe5… or 0xa18c…, never a signature.
- Ruled out: a replaceable or stored key: 0xcfe5… is a PUSH32 constant at every comparison; no SSTORE in the bytecode writes a signer.
- Ruled out: the 160 other copies of this code (family ebf836d3…): each runs its own constants and state; this card is this address alone.
- Ruled out: the replay listed in the dossier (0x3f52d63d…): it is a CoW settlement transaction that can bundle other signed steps, so it is not cited; the card rests on the source reading alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
