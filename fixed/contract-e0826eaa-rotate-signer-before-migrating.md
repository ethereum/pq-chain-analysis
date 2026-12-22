---
id: contract-e0826eaa-rotate-signer-before-migrating
format: 2
title: Swaps stop if the quote signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner, a live key, can then set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  code: bytecode
  code_url: https://etherscan.io/address/0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9#code
  copies: 2
  family: c06fe409ccc0c0fad1e5217087087091
  upgradeable: 'no'
  admin: '0xfcc2568741527e05f003a721cebe7dd3bfd3f711'
value:
  usd: 20
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Set a new operator signer with setOperatorSigner before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  has: 6001915060a0016020604051602081039080840390855afa158015611214573d5f5f3e3d5ffd5b
  says: a staticcall to precompile 0x01 (ecrecover) forwarding all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  has: 505f546001600160a01b03828116911614155b1561126257604051635cd5d23360e01b
  says: the recovered address must be non-zero and equal the address in slot 0, else the call reverts with 0x5cd5d233
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 isValidSignature selector is not in the code
  for:
  - evidence-1
  - what
- id: guards
  bytecode: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  has: 610b9f908490849061183e565b604051809103902014610bc557604051637b9a4b0f60e01b815260040160405180910390fd5b610ae185858561115c56
  says: the swap validation ends by calling the signature check at 0x115c
  for:
  - what
- id: swap-caller
  bytecode: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  has: 336001600160a01b03161461087e5760405163ea8e4eb560e01b
  says: the direct swap entry requires the caller to be the quote's user
  for:
  - what
- id: relay-caller
  bytecode: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  has: 335f908152602091909152604090205460ff1615801561049d575061048760208a018a6114c5565b6001600160a01b0316336001600160a01b031614155b156104bb57604051
  says: the Permit2 swap entry accepts a listed relayer or the quote's user as caller
  for:
  - what
- id: paused
  call: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  fn: paused()(bool)
  is: false
  says: swaps are not paused at the block
  for:
  - notes
- id: signer
  call: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  fn: operatorSigner()(address)
  is: '0xe2871888888176c6e2188583f1322429bf7b1021'
  says: the stored operator signer
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0xe2871888888176c6e2188583f1322429bf7b1021'
  is: empty
  says: the signer account has no code today
  for:
  - what
- id: signer-nonce
  nonce: '0xe2871888888176c6e2188583f1322429bf7b1021'
  is: 0
  says: 'the signer key has a nonce of 0: it signs off chain'
  for:
  - notes
- id: signer-then
  storage: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  slot: '0x0'
  at: 25875208
  is: '0x000000000000000000000000e2871888888176c6e2188583f1322429bf7b1021'
  says: the same signer was stored at the block of the swap
  for:
  - evidence-2
- id: swap-tx
  tx: '0x9252e8ec3b4a2c50256ebb2c8bd609c6d86b308d9be705e66ee154ddfad39107'
  to: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  ok: true
  says: a swap through this contract succeeded at block 25,875,208
  for:
  - evidence-2
  - whose
- id: owner
  call: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  fn: owner()(address)
  is: '0xfcc2568741527e05f003a721cebe7dd3bfd3f711'
  says: the owner
  for:
  - action
  - justification
- id: owner-code
  code: '0xfcc2568741527e05f003a721cebe7dd3bfd3f711'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xfcc2568741527e05f003a721cebe7dd3bfd3f711'
  min: 345
  says: 'the owner has a nonce of at least 345: a live key'
  for:
  - justification
- id: setter-code
  bytecode: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  has: 5b5f80546001600160a01b0319166001600160a01b0392909216919091179055565b
  says: the setter writes the new address into the low 160 bits of slot 0, where the signer is kept
  for:
  - action
  - justification
  - what
- id: setter-owner
  call: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  data: '0x634cae5e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xfcc2568741527e05f003a721cebe7dd3bfd3f711'
  is: 0x
  says: setOperatorSigner succeeds when the owner calls it
  for:
  - action
  - justification
  - what
- id: setter-other
  call: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  fn: setOperatorSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x30cd7471'
  says: anyone else calling setOperatorSigner is refused
  for:
  - action
- id: withdraw-owner
  call: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  data: '0x69328dec000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xfcc2568741527e05f003a721cebe7dd3bfd3f711'
  is: 0x
  says: the owner can withdraw the tokens the contract holds
  for:
  - whose
- id: withdraw-other
  call: '0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9'
  fn: withdraw(address,uint256,address)()
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  - 1
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x30cd7471'
  says: nobody else can withdraw them
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e0826eaa, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified swap contract: every swap recovers a quote with ecrecover against the operator key
    in slot 0, no ERC-1271; the owner, a live key fixed in code, can replace it with setOperatorSigner; a swap passed
    on 2026-08-31. LOW to INFORMATIONAL migration notice (PQ-17), candidate (bytecode). Refuter agrees; verify_card
    accepted.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: swaps recover the quote with ecrecover and compare with slot 0, no ERC-1271 (ecrec, cmp, no1271); only the live owner can setOperatorSigner (setter-owner, setter-other)"
  claims: "16e8453271f065be0b42c59eabc8713ddd5a8bd94ffbd4a6b6110362492cbd0f"
related: []
---

## What happens

This swap contract runs a swap only with a quote signed by one stored operator key, checked with ECDSA alone. If that key's account takes real code, every swap reverts until the owner sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [The code](https://etherscan.io/address/0xe0826eaaf1c26f93328f39f78ec9a8f75113c1e9#code) recovers the quote signature with ecrecover and reverts unless it equals the stored signer; it has no ERC-1271 call.
- [A swap on 2026-08-31](https://etherscan.io/tx/0x9252e8ec3b4a2c50256ebb2c8bd609c6d86b308d9be705e66ee154ddfad39107) passed this check with the signer stored today.

## Reviewer notes

### Mechanism

Unverified code (no source on Sourcify or Blockscout); read from the disassembly. Both swap entry points (0xd04784f6, which the quote's user must call itself, error 0xea8e4eb5; and 0x79de07d8, a Permit2 variant that the user or a listed relayer calls, error 0xc64891a5) run one validation routine at 0x0ae8: it reverts if paused (bit 160 of slot 0), if the quote deadline has passed, or if the quote nonce is already used (mapping at slot 2, then marked used), checks the route hash, and then at 0x115c requires a 65-byte signature, calls ecrecover (precompile 0x01) with all remaining gas, and reverts with 0x5cd5d233 unless the result is non-zero and equals the address in slot 0 (operatorSigner). No library is identifiable: the recovery is the bare ecrecover precompile, with no ERC-1271 fallback and no code-size branch. setOperatorSigner (0x0372) is gated by the immutable owner 0xfcc25687 (error 0x30cd7471) and writes the low 160 bits of slot 0. At block 26,438,999 the contract is not paused, the signer 0xe2871888 has no code and a nonce of 0 (an off-chain signing key), and the owner is an account without code with a nonce of 345. The path is live: a swap succeeded at block 25,875,208 with the same signer stored.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: the ecrecover staticcall forwards GAS (all remaining gas), so the higher recovery price breaks nothing with nobody migrating.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the code, and the only comparison after ecrecover is with slot 0.
- Ruled out: a signature-rechecked issue: the quote is checked in the same call that uses it, so no party holds a signature it already acted on.
- Ruled out: a direct path without a signature: both swap entry points go through the same signature check; the other functions are owner-only settings, pause, withdraw and views.
- Ruled out: a closed path: paused() is false at the block, the owner is a live account, and a swap succeeded on 2026-08-31.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
