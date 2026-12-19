---
id: contract-ccdea297-rotate-signer-before-migrating
format: 2
title: Admin signer must rotate its key before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Deposit approvals work until the signer's account takes real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xccdea2974cf7648e9cb96a22c5e6d0ea7323646e'
  code: bytecode
  code_url: https://etherscan.io/address/0xccdea2974cf7648e9cb96a22c5e6d0ea7323646e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5eb94b6feab81b824731a3d77d6b1efe7adc1a6a'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the admin signer with setAdminSigner before that account takes real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xccdea2974cf7648e9cb96a22c5e6d0ea7323646e'
  fn: adminSigner()(address)
  is: '0x5eb94b6feab81b824731a3d77d6b1efe7adc1a6a'
  says: the stored admin signer is this account
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xccdea2974cf7648e9cb96a22c5e6d0ea7323646e'
  fn: owner()(address)
  is: '0x5eb94b6feab81b824731a3d77d6b1efe7adc1a6a'
  says: the owner is the same account
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eoa
  code: '0x5eb94b6feab81b824731a3d77d6b1efe7adc1a6a'
  is: empty
  says: the admin signer and owner account has no code
  for:
  - evidence-2
  - what
- id: setter
  selector: '0xccdea2974cf7648e9cb96a22c5e6d0ea7323646e'
  fn: setAdminSigner(address)
  says: the contract has setAdminSigner
  for:
  - action
  - justification
  - what
- id: gate
  bytecode: '0xccdea2974cf7648e9cb96a22c5e6d0ea7323646e'
  has: 6123b26128dd56
  says: setAdminSigner calls the owner check before it writes
  for:
  - action
  - justification
  - what
- id: ownchk
  bytecode: '0xccdea2974cf7648e9cb96a22c5e6d0ea7323646e'
  has: 5b6001600160a01b036000541633036128f15756
  says: that check reverts unless the caller is the owner in slot 0
  for:
  - action
  - justification
  - what
- id: recover
  bytecode: '0xccdea2974cf7648e9cb96a22c5e6d0ea7323646e'
  has: 60015afa
  says: the contract calls the ecrecover precompile with all gas
  for:
  - justification
  - what
- id: cmp
  bytecode: '0xccdea2974cf7648e9cb96a22c5e6d0ea7323646e'
  has: 60025460081c16911603610ec557
  says: a recovered address is compared with the admin signer bits of slot 2 and a mismatch jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: mismatch
  call: '0xccdea2974cf7648e9cb96a22c5e6d0ea7323646e'
  data: '0x3ea3c9590101010101010101010101010101010101010101010101010101010101010101000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000001000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041e5ddc160e4c8f92de507c7db9b982d4f9b7197bfa421864aeadc586bc96b09ae0ba0c5b131650ae4994cff1839341d00f3735ef5abc62ac8fe2cf50f65208e2a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: '0x8baa579f'
  says: deposit with a signature from another key reverts with the signer-mismatch error
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xccdea2974cf7648e9cb96a22c5e6d0ea7323646e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 call selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ccdea297, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: card never states the contract looks dormant (0 calls in 90 days, about 0.96 USD held); a dormant
    contract a live owner could restart must say so'
- who: reader-3, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified deposit contract (15,127 bytes, no proxy; owner and adminSigner are the same plain account
    with nonce 51; holds about 0.96 USD of USDC): deposit 0x3ea3c959 recovers a signature (ecrecover, all gas forwarded)
    and requires it to equal the stored adminSigner (a garbage signature reverts with 0x8baa579f, read by eth_call);
    only the owner''s setAdminSigner replaces it; no ERC-1271 selector: INFORMATIONAL PQ-17 notice, candidate (unverified).
    Refuter disagreed on one point only: the card does not say the contract is dormant. Its header shows 0 transactions
    in 90 days (the study''s activity field, which no check can re-run); I did not add a sentence for it. Owner:
    if you want a dormancy sentence on every dormant notice, say so; refuters raised it on 5 of the 8 notices of
    this batch (AGENTS.md says a dormant contract a live owner could restart keeps its finding and says it is dormant).
    Two points the author left open stay under Questions on the card: a second signed function 0xc3b29816 comparing
    a recovered signer with an address stored per entry, and a per-caller flag that skips the signature check.'
related: []
---

## What happens

Its deposit function checks a signature it is given against the stored admin signer; a signature from another key reverts. That signer is also the owner, who can replace it with setAdminSigner. An account that takes real code stops being recovered; an EIP-7702 delegation keeps working.

## Evidence

- [The contract](https://etherscan.io/address/0xccdea2974cf7648e9cb96a22c5e6d0ea7323646e#code) is unverified; a deposit with a signature from another key reverts with 0x8baa579f.
- [adminSigner() and owner()](https://etherscan.io/address/0xccdea2974cf7648e9cb96a22c5e6d0ea7323646e#readContract) return the same account, which has no code.

## Reviewer notes

### Mechanism

Judged from the runtime bytecode (unverified, no source). The deposit function (selector 0x3ea3c959) reaches an OpenZeppelin-style ECDSA recovery (staticcall to address 1 with all gas, bytes 11003) and compares the result with slot 2 shifted right by 8 bits, the admin signer (compare at byte 6114); inequality jumps to a revert with 0x8baa579f. setAdminSigner (0x183bbe80, body at byte 9105) calls the owner check at byte 10461 first, rejects the zero address, and is the only code that writes those bits (pause and unpause mask only the low byte). A simulated deposit with a valid-curve signature from another key reverts with 0x8baa579f; with a malformed one it reverts with the ECDSA error, so the signature reaches the recovery. The study's data show no call to the contract in the 90 days to the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the selector 0x1626ba7e is absent from the bytecode, so a signer with code is not asked another way.
- Ruled out: Another writer of the admin signer: the only SSTORE touching slot 2 with a shifted mask is in setAdminSigner; the other two write the pause byte.
- Ruled out: Another recovery path: a second function (selector 0xc3b29816, EIP-712 typed data) recovers a signature and compares it with an address stored per entry, not the admin signer; who sets that address is open (see questions).
- Ruled out: Owner unable to act: the owner is an account with no code and 51 transactions sent, not a zero or dead address.

### Questions

- Function 0xc3b29816 compares a recovered signer with an address stored at deposit, in a mapping keyed by the entry; whose key is that (a depositor, a counterparty, the admin signer), and would moving that account to real code lock someone out of their own funds? Needs the unverified code decompiled or the deposits read.
- The deposit function skips the signature when a per-caller flag is already set (byte 5592 branch); who or what sets that flag, and is the signature the only way a first deposit passes?
- Who the contract's users are: it holds about 0.96 USD of USDC and has had no call in 90 days; whose service this was is not shown by any read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
