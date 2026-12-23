---
id: contract-9e84f5ae-fixed-signer
format: 2
title: A USDC game's payouts stop if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: If the signer moves to real code, a player's payout fails and it cannot vouch for the signer; the operator can redeploy.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9e84f5ae2cae54e3f58328a8b74b118ce24880f5'
  code: decompiled
  code_url: code/0xa075f7c4542663830276fcc5a5b0998bad5f9403c436562629a0782df1de542e.sol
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
action: Before the signer 0x58cb…0a31 moves to real code, stop funding this game (selector 0xca785126) and deploy
  one with another signer.
evidence_level: executed
checks:
- id: signer
  call: '0x9e84f5ae2cae54e3f58328a8b74b118ce24880f5'
  data: '0x44b21c50'
  is: '0x00000000000000000000000058cb02f8ddf4de6b4b2a2ab7216087e7355f0a31'
  says: the game's signer is the constant 0x58cb02f8ddf4de6b4b2a2ab7216087e7355f0a31
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x9e84f5ae2cae54e3f58328a8b74b118ce24880f5'
  has: 58cb02f8ddf4de6b4b2a2ab7216087e7355f0a318116911603610fe057336001600160601b0360a01b6003
  says: the recovered address is compared with the constant signer, and the caller is recorded only after a match
  for:
  - evidence-1
  - justification
  - what
- id: op
  call: '0x9e84f5ae2cae54e3f58328a8b74b118ce24880f5'
  data: '0x0a81e907'
  is: '0x0000000000000000000000008b2fe6db50556ebe072e811e4b05330b5fc4f5ee'
  says: the operator is the constant 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee
  for:
  - action
- id: opgate
  bytecode: '0x9e84f5ae2cae54e3f58328a8b74b118ce24880f5'
  has: 8b2fe6db50556ebe072e811e4b05330b5fc4f5ee6001600160a01b03163303610d2357
  says: the funding and withdrawal functions require the caller to be the constant operator
  for:
  - action
  - justification
  - what
  - whose
- id: tf
  bytecode: '0x9e84f5ae2cae54e3f58328a8b74b118ce24880f5'
  has: 6323b872dd60e01b5f52336004523060245260445260205f
  says: the USDC pull takes the funds from the caller (the operator) to this contract
  for:
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9e84f5ae2cae54e3f58328a8b74b118ce24880f5'
  is: '0'
  says: the game holds no USDC at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9e84f5ae2cae54e3f58328a8b74b118ce24880f5'
  is: '0'
  says: the game holds no ETH
  for:
  - what
- id: deadline
  storage: '0x9e84f5ae2cae54e3f58328a8b74b118ce24880f5'
  slot: '0x5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the round''s deadline is reset to zero: no round is open'
  for:
  - what
- id: flag
  call: '0x9e84f5ae2cae54e3f58328a8b74b118ce24880f5'
  data: '0xf37e4427'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the funded flag is clear, so the operator can fund a new round
  for:
  - action
  - justification
  - what
- id: opeoa
  code: '0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee'
  is: empty
  says: the operator is a plain account
  for:
  - notes
- id: opn
  nonce: '0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee'
  min: 1
  says: 'the operator has sent transactions: it is live'
  for:
  - what
- id: sgn
  code: '0x58cb02f8ddf4de6b4b2a2ab7216087e7355f0a31'
  is: empty
  says: the signer has no code today
  for:
  - notes
- id: rp-code
  replay: '0xe96273c373d0174e11c894ded70a99def3c7e8f22307330ebb745982bbd1045a'
  run: eip8151_signer_code
  ok: false
  says: the real payout reverts once the signer has real code
  for:
  - evidence-2
  - what
- id: rp-del
  replay: '0xe96273c373d0174e11c894ded70a99def3c7e8f22307330ebb745982bbd1045a'
  run: eip8151_signer_delegated
  ok: true
  says: it still passes with an EIP-7702 delegation at the signer
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x9e84f5ae2cae54e3f58328a8b74b118ce24880f5'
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
- who: r-9e84f5ae, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified USDC game: payouts need the fixed signer''s signature, so they stop if it takes code
    (a replay shows the revert); the money is the operator''s and the game holds nothing today: a migration notice.
    Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The player sends a signature by a key fixed in the code and loses the payout if it fails; only the signer's code can vouch: PQ-17 third-party, INFORMATIONAL. Text is unchanged otherwise."
  claims: "d48e8a14e88fc3541009b7889c8d715881646c9b916bbacf7e715c850b731a6a"
related: []
---

## What happens

The operator funds a USDC prize pool. A player collects it by sending a fixed signer's signature. If the signer's account takes real code, the player's call fails and it cannot make the signer vouch; an EIP-7702 delegation keeps working. No round is open; the live operator can fund a new one.

## Evidence

- [Unverified code](https://etherscan.io/address/0x9e84f5ae2cae54e3f58328a8b74b118ce24880f5#code) compares the recovered address with the constant signer 0x58cb…0a31.
- [A real payout](https://etherscan.io/tx/0xe96273c373d0174e11c894ded70a99def3c7e8f22307330ebb745982bbd1045a) reverts on the fork once the signer has real code, and passes with an EIP-7702 delegation.

## Reviewer notes

### Mechanism

From the bytecode (decompiler as a lead): 0xdd3b846f(amount, signature) recovers an ECDSA signature, requires it to equal the constant 0x58cb02f8ddf4de6b4b2a2ab7216087e7355f0a31, records the caller as the player and pays USDC. 0xca785126(amount), callable only by the constant operator 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee and only while the funded flag is clear, pulls USDC from the operator with transferFrom (the code's only transferFrom). 0xe58f9b54(), operator-only after the round's deadline, resets the round and sends the remaining USDC back to the operator. There is no function to change the signer or the operator. At the block the deadline is zero, the flag clear and the balance zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent from the code.
- Ruled out: players' own money: the only transferFrom pulls from the caller in the operator-only funding function, and the game holds no ETH.
- Ruled out: a deposit the player already made against the signature (which would make it a rated re-check): none found, so it stays a notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: moved to fixed/ with the covered patterns that have nothing at stake.
- 2026-12-23: #4657 (the lead, 02:09 UTC): back in findings/ as third-party. The player sends the signature of a key fixed in the code, so the vouch does not help it. Rating unchanged.
