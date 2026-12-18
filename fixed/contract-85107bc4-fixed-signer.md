---
id: contract-85107bc4-fixed-signer
format: 2
title: Bid escrow's fixed signer must settle bids before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves its own account to real code; the signer is fixed in the code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x85107bc4d1895939a0d72b9fd557f5f88927003c'
  code: decompiled
  code_url: code/0xf387c3eaefe3c392824e9961110ebd182652ce28c6431e4e6aee1370fafc335d.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
value:
  usd: 9
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Sign the release of every open bid before moving the signer account to real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: sigcmp
  bytecode: '0x85107bc4d1895939a0d72b9fd557f5f88927003c'
  has: 733ab9e9c755476e6b560330e732fd3457a295a04f73ffffffffffffffffffffffffffffffffffffffff16
  says: the signer is a constant in the code
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x85107bc4d1895939a0d72b9fd557f5f88927003c'
  has: 6261642d7369676e6174757265
  says: the code reverts with bad-signature
  for:
  - evidence-1
  - what
- id: owner
  call: '0x85107bc4d1895939a0d72b9fd557f5f88927003c'
  fn: owner()(address)
  args: []
  is: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
  says: the owner is the same address as the fixed signer
  for:
  - action
  - justification
  - what
- id: signer
  code: '0x3ab9e9c755476e6b560330e732fd3457a295a04f'
  is: empty
  says: the signer has no code at the block
  for:
  - action
  - justification
- id: deposit
  bytecode: '0x85107bc4d1895939a0d72b9fd557f5f88927003c'
  has: '3481600101819055'
  says: 'the ETH sent with a bid (CALLVALUE) is added to that bid''s stored amount: the balance is bidders'' deposits'
  for:
  - whose
- id: bid0
  storage: '0x85107bc4d1895939a0d72b9fd557f5f88927003c'
  slot: '0x14f494c65b48b2269e6f5785daed2174329ff45233af29f1ab57a83ec298b661'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: bid 534 is open (reserved)
  for:
  - whose
- id: bid1
  storage: '0x85107bc4d1895939a0d72b9fd557f5f88927003c'
  slot: '0x6fb82ae3a889cf4e8d2c22a8349342b87eb518f9f05e15ad60fe6991d6c420cf'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: bid 535 is open (reserved)
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-85107bc4, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the whole ETH balance (0.004907 ETH) is the deposits of two open ETH bids (ids 534, 535
    in mapping slot 2), so it is bidders'' deposits (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified bid escrow: bids leave only through cancel or claim with a signature from a signer
    written into the code (also the owner, no code); payouts forward all gas. Re-rated HIGH to INFORMATIONAL, PQ-17,
    funds-locked. The refuter showed the whole balance is bidders'' deposits in open bids; the reader set whose
    = users with storage checks of the open bids.'
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: the bidder submits the cancel or claim after calling the fixed signer''s account first, whose code vouches for the release signature it made; the payout calls forward all remaining gas, so nothing else locks'
related: []
---

## What happens

This bid escrow pays out ETH or tokens only after an ECDSA signature that recovers to a signer address written into its code. If that account takes real code, no payout is accepted and nothing else moves the funds; an EIP-7702 delegation keeps working.

## Evidence

- The [bytecode](https://etherscan.io/address/0x85107bc4d1895939a0d72b9fd557f5f88927003c#code) compares the recovered address with the constant 0x3ab9e9c755476e6b560330e732fd3457a295a04f and reverts with bad-signature.

## Reviewer notes

### Mechanism

Six code paths jump to one internal routine (0x1261) that calls the ecrecover precompile (STATICCALL at 0x12ce) and compares the result with the PUSH20 constant 0x3ab9…a04f (0x12ec); a mismatch reverts with bad-signature. The ETH payout to the caller (CALL at 0x658) and the token transfers (helper 0x13c6, from 0x60e, 0xd96, 0xdf9) and the fee CALLs to the constant (0xe4e, 0xf0c) come after a call to that routine. Owner-only functions are setFee, renounceOwnership and transferOwnership; none moves funds. ETH calls forward all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An owner rescue: the owner functions only set the fee or change the owner.
- Ruled out: Replacing the signer: it is a constant in the code and the contract is not a proxy.

### Questions

- Which bids are open at the block (needs the contract's bid events).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
