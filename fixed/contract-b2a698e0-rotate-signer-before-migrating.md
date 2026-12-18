---
id: contract-b2a698e0-rotate-signer-before-migrating
format: 2
title: Vault's share-pass attestor must be replaced before its key takes real code
status: candidate
severity: INFORMATIONAL
justification: Sales stop only if the attestor key moves to real code; the owner, a plain account, can replace that
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2a698e08e809a6a40522bfecc807dc34228bed9'
  code: bytecode
  code_url: https://etherscan.io/address/0xb2a698e08e809a6a40522bfecc807dc34228bed9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1454a67325ec7a7cb20c5f7b838d453e32a22e99'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the attestor with setAttestor before the attestor key's account moves to real code.
evidence_level: bytecode
checks:
- id: gate
  bytecode: '0xb2a698e08e809a6a40522bfecc807dc34228bed9'
  has: 611f9983838361281956
  says: the purchase handler jumps to the pass check at 0x2819 with no branch around it
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0xb2a698e08e809a6a40522bfecc807dc34228bed9'
  has: 6005546001600160a01b03838116911614155b15612a1c57604051635cd5d23360e01b
  says: the recovered signer is compared with the address in slot 5 and the call reverts (0x5cd5d233) when they
    differ
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  bytecode: '0xb2a698e08e809a6a40522bfecc807dc34228bed9'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a staticcall to the ecrecover precompile that forwards all gas
  for:
  - what
- id: no1271
  bytecode: '0xb2a698e08e809a6a40522bfecc807dc34228bed9'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - what
- id: attestor
  storage: '0xb2a698e08e809a6a40522bfecc807dc34228bed9'
  slot: 5
  is: '0x000000000000000000000000ca0cd0531373918d4e3fc6f60f9d398bcf0e1146'
  says: slot 5 holds the attestor key 0xca0cd053...
  for:
  - evidence-1
  - what
- id: setter-owner
  call: '0xb2a698e08e809a6a40522bfecc807dc34228bed9'
  data: '0xf5770b1f000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x1454a67325ec7a7cb20c5f7b838d453e32a22e99'
  is: 0x
  says: the owner can call setAttestor to install a new key
  for:
  - action
  - justification
  - what
- id: setter-other
  call: '0xb2a698e08e809a6a40522bfecc807dc34228bed9'
  data: '0xf5770b1f000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xca0cd0531373918d4e3fc6f60f9d398bcf0e1146'
  reverts_with: '0x118cdaa7000000000000000000000000ca0cd0531373918d4e3fc6f60f9d398bcf0e1146'
  says: anyone else, the attestor included, is refused by setAttestor
  for:
  - action
- id: owner
  call: '0xb2a698e08e809a6a40522bfecc807dc34228bed9'
  fn: owner()(address)
  is: '0x1454a67325ec7a7cb20c5f7b838d453e32a22e99'
  says: the owner is 0x1454a673...
  for:
  - action
  - justification
  - what
- id: unpaused
  call: '0xb2a698e08e809a6a40522bfecc807dc34228bed9'
  fn: paused()(bool)
  is: false
  says: the vault is not paused at the block
  for:
  - justification
- id: owner-code
  code: '0x1454a67325ec7a7cb20c5f7b838d453e32a22e99'
  is: empty
  says: the owner is a plain account that can still call setAttestor
  for:
  - justification
- id: buy-tx
  tx: '0x141af63a705b0cb5daf2897b24e1d401f90901ed7dc8cd25fcb32ebb2894c284'
  to: '0xb2a698e08e809a6a40522bfecc807dc34228bed9'
  ok: true
  says: a real share purchase with a signed pass succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b2a698e0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it. 0xb2a698e0 is an unverified SyndicateVault whose only payable function
    sells shares only with an ECDSA pass whose signer must equal the attestor in slot 5, with no ERC-1271 and all
    gas forwarded; the live owner can replace the attestor with setAttestor: PQ-17 migration notice, INFORMATIONAL.
    Round 1 is open and the vault is not paused. The attestor 0xca0cd053 has never sent a transaction, so the action
    is for the owner. Bytecode evidence only, so it stays a candidate; whose is empty. The refuter agreed with no
    objections. No corrections by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show buy (0xe89e8e0f) jumps to an ecrecover vs slot-5 attestor check with no ERC-1271; owner-only setAttestor succeeds from the code-less owner; buy tx calls 0xe89e8e0f"
  claims: "5459d8fbb3b54fc9d580550cc28d7f28bd89af251d156b00d2cd8454c8b72868"
related: []
---

## What happens

This vault sells shares only to buyers with a pass signed by one stored attestor key, checked with ECDSA. If that key's account moves to real code, no pass verifies and sales stop; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- The [contract's code](https://etherscan.io/address/0xb2a698e08e809a6a40522bfecc807dc34228bed9#code) reverts a purchase unless the pass's ECDSA signer equals the stored attestor.
- A [share purchase](https://etherscan.io/tx/0x141af63a705b0cb5daf2897b24e1d401f90901ed7dc8cd25fcb32ebb2894c284) carried a pass and succeeded.

## Reviewer notes

### Mechanism

The payable purchase function (selector 0xe89e8e0f, handler at 0x1f0b) jumps unconditionally at 0x1f8f to the pass check at 0x2819. That check runs a series of guards that each revert (a gate address in slot 9 set, the buyer equals the caller, further pass fields), then recovers the pass signer with OpenZeppelin's tryRecover (staticcall to precompile 0x01 at 0x2d45, forwarding all gas). At 0x29ec it loads slot 5 (attestor) and reverts with 0x5cd5d233 unless the recovery had no error and the recovered address equals it. setAttestor (0xf5770b1f, body at 0x2244) is owner-only (reverts 0x118cdaa7 for another caller), refuses zero, and writes slot 5. At block 26,438,999 the attestor is 0xca0cd053..., a plain account that has never sent a transaction, and the owner is 0x1454a673..., a plain account with nonce 5 that made the last purchase. The contract is not paused. Judged from disassembly and a decompiler's reading; the code is not verified.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attestor with code: the ERC-1271 selector 0x1626ba7e does not appear in the code, and the comparison at 0x29ec is a plain address equality.
- Ruled out: a fixed gas amount for the recovery: the staticcall to the precompile forwards GAS, so the change's higher price breaks nothing by itself.
- Ruled out: an unreachable owner: the owner has no code and sent the latest purchase; a call of setAttestor from it succeeds at the block.
- Ruled out: a purchase path without a pass: every guard between the purchase handler and the recovery reverts on failure, and no other payable buy function was found.
- Ruled out: a signature another party already holds and relies on: the pass is consumed in the buyer's own transaction (a per-buyer pass nonce), so this is a notice, not a rated issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
