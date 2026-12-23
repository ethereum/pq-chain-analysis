---
id: contract-a332b0c5-fixed-signer
format: 2
title: A USDC game's payouts stop if its fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: If the signer moves to real code, a player's payout fails and it cannot vouch for the signer; the operator can redeploy.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  code: decompiled
  code_url: code/0xa6e3208d311f2d9b221e1eccb8939cfc9f949e5bf687644b7899a2e837804c1f.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: Before the signer 0x39bc…5a27 moves to real code, stop funding this game (selector 0xca7c43bc) and deploy
  one with another signer.
evidence_level: bytecode
checks:
- id: signer
  call: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  data: '0x20f52247'
  is: '0x00000000000000000000000039bc8fbbbb5dc2de302c4c5513a1a09877aa5a27'
  says: the game's signer is the constant 0x39bc8fbbbb5dc2de302c4c5513a1a09877aa5a27
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  has: 39bc8fbbbb5dc2de302c4c5513a1a09877aa5a2781169116036110ab57336001600160601b0360a01b6004
  says: the recovered address is compared with the constant signer, and the caller is recorded only after a match
  for:
  - evidence-1
  - justification
  - what
- id: op
  call: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  data: '0x9dd8e909'
  is: '0x0000000000000000000000003d5ca9afb232493fc1e97daf4328857062b0133e'
  says: the operator is the constant 0x3d5ca9afb232493fc1e97daf4328857062b0133e
  for:
  - action
- id: opgate
  bytecode: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  has: 3d5ca9afb232493fc1e97daf4328857062b0133e6001600160a01b03163303610e0f57
  says: the funding and withdrawal functions require the caller to be the constant operator
  for:
  - action
  - justification
  - what
  - whose
- id: tf
  bytecode: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  has: 6323b872dd60e01b5f52336004523060245260445260205f
  says: the USDC pull takes the funds from the caller (the operator) to this contract
  for:
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  is: '0'
  says: the game holds no USDC at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  is: '0'
  says: the game holds no ETH
  for:
  - what
- id: deadline
  storage: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the round''s deadline is reset to zero: no round is open'
  for:
  - what
- id: flag
  call: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  data: '0xf3ae367e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the funded flag is clear, so the operator can fund a new round
  for:
  - action
  - justification
  - what
- id: opeoa
  code: '0x3d5ca9afb232493fc1e97daf4328857062b0133e'
  is: empty
  says: the operator is a plain account
  for:
  - notes
- id: opn
  nonce: '0x3d5ca9afb232493fc1e97daf4328857062b0133e'
  min: 1
  says: 'the operator has sent transactions: it is live'
  for:
  - what
- id: sgn
  code: '0x39bc8fbbbb5dc2de302c4c5513a1a09877aa5a27'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: no1271
  bytecode: '0xa332b0c5c306f676d4b491d259d190193a5c71e9'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-a332b0c5, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified USDC game, the same design as 0x9e84f5ae: payouts need the fixed signer, a migration
    notice; its only replay fails on the sender''s gas limit (the separate a332b0c5-sender-gas-limits card), so
    the card stays a candidate. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The player sends a signature by a key fixed in the code and loses the payout if it fails; only the signer's code can vouch: PQ-17 third-party, INFORMATIONAL. Text is unchanged otherwise."
  claims: "005284c94a1ef49c5f19763632c5da0f741b98c83450f31acc927e53c6892fc3"
related: []
---

## What happens

The operator funds a USDC prize pool. A player collects it by sending a fixed signer's signature. If the signer's account takes real code, the player's call fails and it cannot make the signer vouch; an EIP-7702 delegation keeps working. No round is open; the live operator can fund a new one.

## Evidence

- [Unverified code](https://etherscan.io/address/0xa332b0c5c306f676d4b491d259d190193a5c71e9#code) compares the recovered address with the constant signer 0x39bc…5a27.

## Reviewer notes

### Mechanism

From the bytecode (decompiler as a lead): 0xa63684e1(amount, signature) recovers an ECDSA signature, requires it to equal the constant 0x39bc8fbbbb5dc2de302c4c5513a1a09877aa5a27, records the caller as the player and pays USDC. 0xca7c43bc(amount), callable only by the constant operator 0x3d5ca9afb232493fc1e97daf4328857062b0133e and only while the funded flag is clear, pulls USDC from the operator with transferFrom (the code's only transferFrom). 0xa1d9c9bc(), operator-only after the round's deadline, resets the round and sends the remaining USDC back to the operator. There is no function to change the signer or the operator. At the block the deadline is zero, the flag clear and the balance zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: players' own money: the only transferFrom pulls from the caller in the operator-only funding function, and the game holds no ETH.
- Ruled out: a deposit the player already made against the signature (which would make it a rated re-check): none found, so it stays a notice.
- Ruled out: a sender-gas-limits issue beside this notice: the real call 0x938546fa982c16581c63719e943959cdd15b33240d6a963c2c1b87edd664409f fails under EIP-8151 as sent (filed separately as a332b0c5-sender-gas-limits).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: moved to fixed/ with the covered patterns that have nothing at stake.
- 2026-12-23: #4657 (the lead, 02:09 UTC): back in findings/ as third-party. The player sends the signature of a key fixed in the code, so the vouch does not help it. Rating unchanged.
