---
id: contract-9b2b305b-7702-own-key-only
format: 2
title: Account's signed calls stop if it takes its delegate logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account installs this logic as real code; keeping the EIP-7702 delegation avoids
  it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b2b305b0831c9afce839a14cbda6b0051275a51'
  code: verified
  code_url: https://etherscan.io/address/0xd5a7b2cecd76a34328e483a2258b615109b71dea#code
  copies: 266
  family: '0x3c7a0dd264bef43738968379c2155fe4029bea58ec39a3d4395c1999020e24aa'
value:
  usd: 4464
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Keep the EIP-7702 delegation, or move the account's ETH out first, before giving this account real code.
evidence_level: source
checks:
- id: deleg
  code: '0x9b2b305b0831c9afce839a14cbda6b0051275a51'
  is: delegation
  target: '0xd5a7b2cecd76a34328e483a2258b615109b71dea'
  says: the account is an EOA delegated by EIP-7702 to this logic
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: selfcmp
  source: '0xd5a7b2cecd76a34328e483a2258b615109b71dea'
  file: project/contracts/Cypher7702SwapExecutor.sol
  line: 105
  has: if (ECDSA.recover(digest, signature) != address(this)) revert InvalidSignature();
  says: the signed call accepts only the account's own key
  for:
  - action
  - evidence-1
  - justification
  - what
- id: selfonly
  source: '0xd5a7b2cecd76a34328e483a2258b615109b71dea'
  file: project/contracts/Cypher7702SwapExecutor.sol
  line: 58
  has: if (msg.sender != address(this)) revert SelfCallOnly();
  says: the unsigned functions accept only calls from the account itself
  for:
  - what
- id: used
  call: '0xdf18fea7c3bc247f57ae75d807f7650cbf475c8a'
  fn: nonces(address)(uint256)
  args:
  - '0x9b2b305b0831c9afce839a14cbda6b0051275a51'
  is: '0'
  says: the account has never used a signed-call nonce
  for:
  - evidence-2
- id: nonce
  nonce: '0x9b2b305b0831c9afce839a14cbda6b0051275a51'
  is: 53
  says: the account has sent 53 transactions with its own key
  for:
  - evidence-2
  - whose
- id: nonceold
  nonce: '0x9b2b305b0831c9afce839a14cbda6b0051275a51'
  is: 53
  at: 25800000
  says: the account sent no transaction since block 25,800,000
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9b2b305b0831c9afce839a14cbda6b0051275a51'
  is: '2473471667606106461'
  says: the account holds about 2.47 ETH
  for:
  - action
  - evidence-2
  - what
- id: eip8151-ref
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - notes
- id: eip3607-ref
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9b2b305b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An account delegated by EIP-7702 to verified Cypher7702SwapExecutor logic (0xd5a7...1dea): the
    signed call runs only when ECDSA.recover returns the account itself (line 105), every other function is onlySelf,
    and receive only takes ETH in. If the account installed this logic as real code it could neither sign nor send,
    so its 2.47 ETH would be locked; the delegation keeps working: a migration notice (PQ-20), re-rated from the
    old LOW to INFORMATIONAL, impact funds-locked. Dormant: the signed call has never run (tracker nonce 0) and
    the account''s nonce is 53 at block 25,800,000 and at the block. The refuter agreed. Read by the reader; no
    correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeWithSig reverts unless ECDSA.recover==address(this) (line 105); execute/swapNative/swapERC20 are onlySelf; no other key path; 2.47 ETH would lock if delegation is replaced by real code"
  claims: "fe8378a82388e9317c2ea2cc4b12f7a9f676310f780383f9df4d3939c3adf08e"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeWithSig requires recover == address(this) (Cypher7702SwapExecutor.sol:105), other entries onlySelf (line 58); nonce 53 at both blocks and 2.47 ETH under a live delegation"
  claims: "195aa89da45e7dad8651947f704b4dd0c5692df989b357d39a136daf0aa1dcf7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 260 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "d7a18c55df77f84e370d5cc48b27e5bc9bf8a259f347c14be5b71498cc5b8810"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 266, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "4548160952c13dd680f21d9174b61a5babd24198d13fa6824b1fce6bcd268efe"
related: []
---

## What happens

This account delegates to logic whose signed call runs only when the signature recovers to the account's own key; its other functions accept only the account as caller. If the account takes this logic as real code, it can neither sign nor send, so its ETH is locked; the delegation keeps working.

## Evidence

- [executeWithSig](https://etherscan.io/address/0xd5a7b2cecd76a34328e483a2258b615109b71dea#code) reverts unless the recovered signer is the account itself.
- [The account](https://etherscan.io/address/0x9b2b305b0831c9afce839a14cbda6b0051275a51) holds about 2.47 ETH, has sent nothing since August 2026 and never used the signed call.

## Reviewer notes

### Mechanism

The account's code is an EIP-7702 delegation to Cypher7702SwapExecutor (0xd5a7b2ce). executeWithSig (lines 84-108) builds an EIP-712 digest over the calls, the account, a nonce from the NonceTracker and an expiry, recovers it with ECDSA and reverts unless the signer equals address(this) (line 105), then runs the calls. execute, swapNative and swapERC20 are onlySelf (line 58: msg.sender must be address(this)), so they run only when the account calls itself. The NonceTracker counter of this account is 0 at the block and at block 25,800,000: the signed call has never been used. The account's nonce is 53 at both blocks.

### Checks

- Header facts: this address alone, at block 26,438,999; 267 addresses run this code.
- Ruled out: an ERC-1271 or other key: the only comparison after the recovery is with address(this) (line 105).
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover, which forwards all gas.
- Ruled out: a direct path that survives migration: execute and the swaps are onlySelf, and an account whose real code is this logic cannot start a transaction, so no self-call reaches them.
- Ruled out: dormancy: the account's nonce is 53 at block 25,800,000 and at the block; it still holds ETH and a live delegation.
- Copies (#3670): 266 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 267 -> 260, in use (#3670).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 260 -> 266, every account on the delegate at the block (#4188).
