---
id: contract-85107bc4-fixed-signer
format: 2
title: Bid escrow payouts wait on the operator's fixed signer key vouching
status: candidate
severity: CRITICAL
justification: Bidders' deposits leave only on the fixed signer's signature; bidders cannot make that account
  vouch.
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
unfixed: third-party
action: Sign the release of every open bid before the signer account takes code that does not vouch; an EIP-7702
  delegation keeps working.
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
- id: dispatch
  bytecode: '0x85107bc4d1895939a0d72b9fd557f5f88927003c'
  has: 64578063715018a6146101495780638da5cb5b14610160578063912f6e361461018b578063b58d6997146101a7578063f2fde38b146101c3578063f373bffc146101ec5761009c565b806315242463146100a15780633074d407146100cc57806336c9e78d146100e85780634835df991461010457806369fe0e2d14610120575b600080fd
  says: 'the dispatcher lists eleven selectors: the Ownable pair, a fee setter and the bid functions among them;
    none sets the signer'
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Checked the claims against the node re-runs in brief.md, all ok: the runtime code embeds the PUSH20 constant 0x3ab9e9c755476e6b560330e732fd3457a295a04f in a signer-comparison pattern and reverts with bad-signature, the eleven-selector dispatcher holds only bid functions, owner() and the owner-only fee setter and ownership pair, none of which sets the signer or moves funds (confirmed in the decompilation for setFee/renounceOwnership/transferOwnership), the contract is no proxy, the CALLVALUE check shows held ETH is bidders' deposits, and two bids read open at the block. The signer is therefore fixed in code, so no user can revive the check. The unfixed: third-party reading holds: bidders lose, the signer's account (also the owner) is the only one that could vouch, and no setter exists for anyone to use."
  claims: "04613519722e730e97915fd8d03025e9184999f66b63d9eaba4c66419b3e984a"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "ef4ac90b197770c2b30087636931ffc519aeba8b1971e0afb4aaa7dd695933fb"
- who: "siriusthemaster:reader-5441, Grok"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL holds: all 8 checks pass; escrow payouts depend on the operator's fixed signer, and nothing on the contract replaces that key."
  claims: "ef4ac90b197770c2b30087636931ffc519aeba8b1971e0afb4aaa7dd695933fb"
related: []
---

## What happens

This bid escrow pays out ETH or tokens only after an ECDSA signature that recovers to a signer address written into its code. The signer key is a constant no setter changes, and the bidders cannot make its account vouch once it takes code that does not.

## Evidence

- The [bytecode](https://etherscan.io/address/0x85107bc4d1895939a0d72b9fd557f5f88927003c#code) compares the recovered address with the constant 0x3ab9e9c755476e6b560330e732fd3457a295a04f and reverts with bad-signature.

## Reviewer notes

### Mechanism

Six code paths jump to one internal routine (0x1261) that calls the ecrecover precompile (STATICCALL at 0x12ce) and compares the result with the PUSH20 constant 0x3ab9…a04f (0x12ec); a mismatch reverts with bad-signature. The ETH payout to the caller (CALL at 0x658) and the token transfers (helper 0x13c6, from 0x60e, 0xd96, 0xdf9) and the fee CALLs to the constant (0xe4e, 0xf0c) come after a call to that routine. Owner-only functions are setFee, renounceOwnership and transferOwnership; none moves funds. ETH calls forward all gas.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An owner rescue: the owner functions only set the fee or change the owner.
- Ruled out: Replacing the signer: it is a constant in the code and the contract is not a proxy; no selector among the dispatcher's eleven writes it, so the bidders cannot revive the check and this stays unfixed: third-party.

### Questions

- Which bids are open at the block (needs the contract's bid events).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
