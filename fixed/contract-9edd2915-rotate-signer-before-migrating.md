---
id: contract-9edd2915-rotate-signer-before-migrating
format: 2
title: Swap contract's signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed swaps stop if the stored signer's account takes real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9edd29151ccfbc5417e618757cfe9139d2431224'
  code: bytecode
  code_url: https://etherscan.io/address/0x9edd29151ccfbc5417e618757cfe9139d2431224#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 26658
impact: liveness
action: Replace the stored signer key with the owner's setter before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x9edd29151ccfbc5417e618757cfe9139d2431224'
  has: 60015afa15
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: signer-cmp
  bytecode: '0x9edd29151ccfbc5417e618757cfe9139d2431224'
  has: 5b16908115918215611f1c575b5050611ef457600190565b7f7f023c72
  says: a zero recovered address or one that differs from the stored signer reverts with 0x7f023c72
  for:
  - evidence-1
  - justification
  - what
- id: signer-load
  bytecode: '0x9edd29151ccfbc5417e618757cfe9139d2431224'
  has: 73ffffffffffffffffffffffffffffffffffffffff60025416
  says: the signed check reads the signer address from storage slot 2
  for:
  - evidence-1
- id: cond
  bytecode: '0x9edd29151ccfbc5417e618757cfe9139d2431224'
  has: 5b6080810161ffff81511615801590611f76575b8015611f65575b15611f5f57
  says: the signature is required only when one of three uint16 fields of the swap is non-zero
  for:
  - what
- id: signer-slot
  storage: '0x9edd29151ccfbc5417e618757cfe9139d2431224'
  slot: '0x2'
  is: '0x00000000000000000000000057ed531a9da5b77c504cfd9b1c76b49e8dd76d05'
  says: the stored signer is 0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: setter
  bytecode: '0x9edd29151ccfbc5417e618757cfe9139d2431224'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff5f541633036101b55773ffffffffffffffffffffffffffffffffffffffff16801561018d577fffffffffffffffffffffffff000000000000000000000000000000000000000060025416176002555f80f3
  says: selector 0xfffac7ed lets only the address in slot 0 write a new non-zero signer into slot 2
  for:
  - action
  - evidence-2
  - justification
- id: owner
  storage: '0x9edd29151ccfbc5417e618757cfe9139d2431224'
  slot: '0x0'
  is: '0x0000000000000000000000010bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  says: the owner is 0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8 and the trading flag byte is 1
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8'
  min: 192
  says: the owner account has sent 192 transactions, so it is a live key
  for:
  - action
  - evidence-2
- id: trading
  bytecode: '0x9edd29151ccfbc5417e618757cfe9139d2431224'
  has: 60ff5f5460a01c161561056257
  says: the swap requires the flag byte at bit 160 of slot 0, which is 1 at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9edd2915, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This unverified swap contract, from the disassembled
    bytecode, recovers a signer when any of three fee fields is set and reverts unless it equals the key in slot
    2, with no ERC-1271 or code-size fallback; the key has no code, and the owner (a live codeless account, 192
    transactions) can set a new one through 0xfffac7ed. It breaks only if the key holder moves its account to code,
    so the old LOW becomes an INFORMATIONAL migration notice; the old note''s template lead was wrong. It stays
    a candidate: unverified code, and whose is open. The refuter, reading the bytecode independently, agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: Checks settle every claim: ecrecover compared with the slot-2 stored signer, owner-only setter 0xfffac7ed can rotate it, owner live, trading on; no duplicate; PQ-17 fits."
  claims: "171951663458f4829ceb9a4d6f97796a88fa2e0e8a7fc805eb17b1a2513377d3"
related: []
---

## What happens

This unverified swap contract checks an ECDSA signature against one stored signer key when a swap sets certain fields; other swaps need none. If that key's account moves to real code, such swaps revert; an EIP-7702 delegation keeps working. Trading is enabled at this block.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x9edd29151ccfbc5417e618757cfe9139d2431224#code) recovers a signer, compares it with the key in storage slot 2 and reverts on a mismatch.
- An owner-only function of the [contract](https://etherscan.io/address/0x9edd29151ccfbc5417e618757cfe9139d2431224#code) writes a new non-zero signer into slot 2; the owner is a live account.

## Reviewer notes

### Mechanism

Selector 0x39ecce49 (dispatch to 0x072e) takes a reentrancy lock, requires the trading flag (slot 0, byte at bit 160) and calls the check at 0x1d98. If the uint16 fields at struct offsets 0x80, 0xa0 or 0xe0 are all zero, the check returns without a signature. Otherwise it requires a non-zero address field, loads the signer from slot 2 (reverts 0x5a283a06 if unset), hashes the caller, the struct fields, chainid and this address, and calls 0x305c: a 65-byte signature, the Ethereum Signed Message prefix, and the ecrecover precompile with all remaining gas. A zero or different recovered address reverts with 0x7f023c72. Selector 0xfffac7ed lets only the owner (slot 0, low 20 bytes) write a non-zero address into slot 2. The owner 0x0bc6e9f2714ef2f3d586e5167dc282119a0edcd8 has no code and has sent 192 transactions; the signer 0x57ed531a9da5b77c504cfd9b1c76b49e8dd76d05 has no code and has sent none.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the signer: the check at 0x1d98-0x1f26 only compares the ecrecover result with slot 2.
- Ruled out: a fixed gas amount: the precompile call passes GAS (60015afa), so nothing breaks without a migration.
- Ruled out: path closed: the trading flag is set at the block and the owner is a live account; the signer key is set.
- Ruled out: a direct path: swaps that leave the fee-like fields zero skip the signature, but swaps that set them have no unsigned alternative in this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
