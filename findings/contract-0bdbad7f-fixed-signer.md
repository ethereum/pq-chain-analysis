---
id: contract-0bdbad7f-fixed-signer
format: 2
title: USDC and aDAI swaps stop if the desk's signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, swappers lose the swap and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bdbad7f19a99c4cc289fa765bf2b9f8b47a4f9e'
  code: decompiled
  code_url: code/0x9aa2dd72d616f591737a2ab76c62eae0854c758a08ca98b8927935d5ec6dc0a7.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 2327
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep signing key 0xc60d…49b2 out of real code while swaps are wanted (an EIP-7702 delegation keeps working);
  no function can replace it.
evidence_level: bytecode
checks:
- id: dispatch
  bytecode: '0x0bdbad7f19a99c4cc289fa765bf2b9f8b47a4f9e'
  has: 60003560e01c80633745c65314610046578063bd1f4b521461011f578063e2e8ef1f1461016d575b600080fd
  says: 'the dispatcher lists three functions: two swaps and withdrawErc20'
  for:
  - action
  - what
- id: sigfail
  bytecode: '0x0bdbad7f19a99c4cc289fa765bf2b9f8b47a4f9e'
  has: 5369676e61747572652076616c69646174696f6e206661696c65642e
  says: a swap reverts with Signature validation failed. when the recovered address is not the signer
  for:
  - evidence-1
  - justification
  - what
- id: signer
  storage: '0x0bdbad7f19a99c4cc289fa765bf2b9f8b47a4f9e'
  slot: '0x1'
  is: '0x000000000000000000000000c60dce11ec8f595ea24b345bca5d7f1e914949b2'
  says: the stored signer is 0xc60d…49b2
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signerempty
  code: '0xc60dce11ec8f595ea24b345bca5d7f1e914949b2'
  is: empty
  says: the signing key has no code at the block
  for:
  - action
- id: admin
  storage: '0x0bdbad7f19a99c4cc289fa765bf2b9f8b47a4f9e'
  slot: '0x0'
  is: '0x000000000000000000000000a36d91b60428ddaa8077c9af574dbb55a269adc4'
  says: the admin is 0xa36d…adc4
  for:
  - whose
- id: adminwd
  call: '0x0bdbad7f19a99c4cc289fa765bf2b9f8b47a4f9e'
  data: '0xbd1f4b52000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000008abcb31e'
  from: '0xa36d91b60428ddaa8077c9af574dbb55a269adc4'
  is: 0x
  says: the admin withdraws all the USDC without a signature
  for:
  - justification
  - what
  - whose
- id: notadmin
  call: '0x0bdbad7f19a99c4cc289fa765bf2b9f8b47a4f9e'
  data: '0xbd1f4b52000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000008abcb31e'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: withdrawERC20 permission denied.
  says: another address cannot withdraw
  for:
  - justification
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0bdbad7f19a99c4cc289fa765bf2b9f8b47a4f9e'
  is: '2327622430'
  says: the desk holds 2,327 USDC
  for:
  - what
  - whose
- id: no1271
  selector: '0x0bdbad7f19a99c4cc289fa765bf2b9f8b47a4f9e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call in the code
  for:
  - what
- id: no1271b
  selector: '0x0bdbad7f19a99c4cc289fa765bf2b9f8b47a4f9e'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: nor the legacy ERC-1271 selector
  for:
  - what
- id: "who-sends"
  tx: "0x2374cdef3cec3d984c3c113a2b6e959848f48d9cf7f816d20ec214f2fa4ecde9"
  to: "0x0bdbad7f19a99c4cc289fa765bf2b9f8b47a4f9e"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-0bdbad7f, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified USDC/aDAI swap desk: both swaps need the fixed signer in slot 1 (no SSTORE in the
    runtime); the admin withdraws all held USDC without a signature: liveness. Re-rated MEDIUM to INFORMATIONAL,
    PQ-17. Refuter agreed.'
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold; each swap pulls and pays in one call so nothing is held behind the signature, the admin withdraws the USDC unsigned; no ERC-1271 and no SSTORE, so third-party holds."
  claims: "6db9d827974a53f3c5e9a9742ea21a0ac280a2b11fc3b251971cb2eb0cbb42cb"
related: []
---

## What happens

This desk swaps USDC for aDAI and back only with an ECDSA signature from the key stored in slot 1, which no function changes. If that key's account takes real code, swaps stop. Swappers cannot make it vouch; an EIP-7702 delegation keeps working. The admin can still withdraw the 2,327 USDC.

## Evidence

- [The desk's code](https://etherscan.io/address/0x0bdbad7f19a99c4cc289fa765bf2b9f8b47a4f9e#code) reverts with "Signature validation failed." unless the recovered address is the stored signer.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and the decompiler. The dispatcher lists three functions: 0x3745c653 and 0xe2e8ef1f (the two swap directions) and withdrawErc20(address,uint256). Each swap recovers a 65-byte signature with ecrecover, requires it to equal the address in slot 1 (0xc60d…49b2) and an unexpired deadline, then pulls one token from the caller and sends the other. withdrawErc20 lets the admin in slot 0 (0xa36d…adc4, a live account) send any token to itself without a signature. The runtime code has no SSTORE, so slot 1 cannot change. The last swap was around block 13.79M; nobody called the desk in the 90 days to the block. Amended text: swappers need the key's signature and lose the swap when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the ERC-1271 selectors are absent.
- Ruled out: a signed quote another party holds and relies on: each signature is checked in the same call that swaps, and the admin can withdraw the inventory.
- Ruled out: a way to replace the signer: only three functions, and the runtime code has no SSTORE opcode (read from the disassembly).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
