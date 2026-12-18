---
id: contract-0bf5b1b8-rotate-signer-before-migrating
format: 2
title: Payments stop if the admin signing wallet moves to real code unrotated
status: candidate
severity: INFORMATIONAL
justification: Breaks if the admin wallet takes real code; the owner can replace that wallet before it moves.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bf5b1b8b05fbc5ca0e2cc7693a7f003efb49579'
  code: bytecode
  code_url: https://etherscan.io/address/0x0bf5b1b8b05fbc5ca0e2cc7693a7f003efb49579#code
  copies: 2
  family: 2b4c997e964bb3885e3cb7eb4ad291bf
  upgradeable: 'no'
  admin: '0x00000b76c4590a87877309af27cfd221e50121c1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Replace the admin wallet with updateAdminWallet before moving that wallet's account to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x0bf5b1b8b05fbc5ca0e2cc7693a7f003efb49579'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x0bf5b1b8b05fbc5ca0e2cc7693a7f003efb49579'
  has: 60025460081c6001600160a01b039081169116036106e857
  says: the recovered address is compared with the address stored in slot 2 at bit 8 (adminWallet) and the call
    reverts when they differ
  for:
  - evidence-1
  - justification
  - what
- id: admin
  call: '0x0bf5b1b8b05fbc5ca0e2cc7693a7f003efb49579'
  fn: adminWallet()(address)
  is: '0xccccc15a64a94c1df0defea26c2bed0fbd8f714f'
  says: the stored admin wallet at the block
  for:
  - evidence-1
  - what
- id: admin-code
  code: '0xccccc15a64a94c1df0defea26c2bed0fbd8f714f'
  is: empty
  says: the admin wallet has no code at the block, so its signatures still count
  for:
  - notes
- id: setter
  bytecode: '0x0bf5b1b8b05fbc5ca0e2cc7693a7f003efb49579'
  has: 7fb03e0c2c1a6f3df4b388eee743d2ab30b064eb703533a6808a42b292cff9a979600080a3610100600160a81b031990911660089190911b610100600160a81b031617600255
  says: updateAdminWallet emits AdminWalletUpdated and writes the new address into slot 2 at bit 8
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-sel
  selector: '0x0bf5b1b8b05fbc5ca0e2cc7693a7f003efb49579'
  fn: updateAdminWallet(address)
  says: the contract has updateAdminWallet
  for:
  - notes
- id: owner-guard
  bytecode: '0x0bf5b1b8b05fbc5ca0e2cc7693a7f003efb49579'
  has: 5b6000546001600160a01b031633036110f157565b
  says: 'the owner check: the caller must equal the owner stored in slot 0'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  storage: '0x0bf5b1b8b05fbc5ca0e2cc7693a7f003efb49579'
  slot: 0
  is: '0x00000b76c4590a87877309af27cfd221e50121c1'
  says: slot 0, which the owner check compares with the caller, holds the owner that can replace the admin wallet
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-nonce
  nonce: '0x00000b76c4590a87877309af27cfd221e50121c1'
  is: 14
  says: the owner is a live account that has sent transactions
  for:
  - action
  - evidence-2
- id: paused
  storage: '0x0bf5b1b8b05fbc5ca0e2cc7693a7f003efb49579'
  slot: 2
  is: '0xccccc15a64a94c1df0defea26c2bed0fbd8f714f00'
  says: 'slot 2 holds the admin wallet above its low byte, the pause flag, which is 0: the contract is not paused'
  for:
  - notes
- id: tx
  tx: '0x650f57f2f3950716becc1f552a5e5467341afa262836d4edcb4b79812d4cdc15'
  to: '0x0bf5b1b8b05fbc5ca0e2cc7693a7f003efb49579'
  ok: true
  says: a recent signed payment to this contract succeeded
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: reader-74, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payment contract (bytecode evidence, candidate): payments need a quote ECDSA-signed
    by the stored adminWallet (no code at the block), and the live owner can replace it with updateAdminWallet.
    Migration notice under PQ-17, INFORMATIONAL (re-rated from the study''s LOW). The refuter agreed on everything
    but the justification''s ''only'': the study''s replay of tx 0x650f57f2 runs out of gas under EIP-8151 at its
    sender''s limit, and that run is not published. I removed ''only'' from the justification and added that replay
    as an open question (a possible separate sender-gas-limits issue, also left a question on this address''s sender-gas-limits
    row). No ERC-1271 path, and no fixed gas.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: compare check jumps to 0x6e8, which reverts InvalidSignature, unless ecrecover equals adminWallet (slot 2); owner-guarded updateAdminWallet rewrites it; owner live (nonce 14), not paused"
  claims: "772a715d67f669b9af24b6a7c308d9918cfdc62640a60d6be7f70ba0513336d2"
- who: "parithosh:01a25b38-d1bd, Zhipu (GLM)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode patterns, storage reads and a recent successful signed payment settle it: payments recover the stored admin wallet, updateAdminWallet is owner-only, and the path is open."
  claims: "772a715d67f669b9af24b6a7c308d9918cfdc62640a60d6be7f70ba0513336d2"
related: []
---

## What happens

This contract takes payments only with a quote signed by its stored admin wallet, checked with ECDSA. If that wallet's account takes real code, payments are refused until the owner sets a new wallet; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x0bf5b1b8b05fbc5ca0e2cc7693a7f003efb49579#code) compares the recovered signer with the stored admin wallet before taking a payment.
- The [owner](https://etherscan.io/address/0x00000b76c4590a87877309af27cfd221e50121c1) can set a new admin wallet with updateAdminWallet.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompiler's output. The payment function 0xd465bde5 (ETH, payable) and 0x7dfb1207 (a second payment path) both call the signature helper at 0x1145/0x1181, which calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL at 0x1257) and returns the recovered address. At 0x493 and 0xa7e the code loads slot 2, shifts it right by 8 bits (adminWallet, getter adminWallet()) and reverts unless it equals the recovered address; it then checks a deadline against TIMESTAMP, marks the signature hash used in mapping slot 5 and forwards the ETH to paymentReceiver (slot 3). updateAdminWallet (0x5eec0870, body at 0xc54) is guarded by the owner check at 0x10dd (slot 0 == CALLER, else error 0x118cdaa7), emits AdminWalletUpdated and writes the new address into slot 2 at bit 8. At the block the owner is an account without code with nonce 14, the admin wallet 0xccccc15a64a94c1df0defea26c2bed0fbd8f714f has no code, and the contract is not paused (low byte of slot 2 is 0).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an admin wallet with code: the only STATICCALL in the runtime code is the one to the ecrecover precompile (0x1257), so no contract signer is asked.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL), so the code fixes no amount.
- Ruled out: a signature another party already relies on: each quote is checked in the same call that takes the payment, with a deadline, so it is not a later re-check.
- Ruled out: a direct payment path without the admin signature: both payment paths found (0xd465bde5 and 0x7dfb1207) compare with the admin wallet; the decompiler shows no other payment function.
- Ruled out: the study's replay of tx 0x650f57f2f3950716becc1f552a5e5467341afa262836d4edcb4b79812d4cdc15 fails out of gas under EIP-8151 alone at its sender's limit of 190,684 (184,601 used today); that run is not in the published replay record, so a possible sender-gas-limits issue for this contract is left to the reader and not folded into this notice.
- Ruled out: the study counts one more address running this code; this card is about this address only.

### Questions

- Does a payment also fail under EIP-8151 on its sender's own gas limit? The study's replay of tx 0x650f57f2f3950716becc1f552a5e5467341afa262836d4edcb4b79812d4cdc15 runs out of gas at its limit of 190,684, but that run and a more-gas run are not in the published replay record; that would be a separate sender-gas-limits issue.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
