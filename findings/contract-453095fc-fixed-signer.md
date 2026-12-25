---
id: contract-453095fc-fixed-signer
format: 2
title: 'Vault users cannot withdraw if six fixed validators'' accounts take code'
status: candidate
severity: CRITICAL
justification: Users submit validator signatures; validators with code cannot vouch there, and weights cannot change.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  code: decompiled
  code_url: code/0xaeae05815629010f33d20730096eac1ad0e9360753d0a42f62dc131f1f01d40d.sol
  copies: 3
  family: 643a74e6c4169d97a08938ed6a811316
  upgradeable: 'no'
  admin: '0xecba1d33b889f66ad426535f970d1e033ba5c79c'
value:
  usd: 150909
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Move the funds to a vault with a replaceable validator set before any validator key moves its account to
  real code.
evidence_level: bytecode
checks:
- id: tvw
  call: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  fn: totalVoteWeight()(uint256)
  is: '445000000'
  says: total vote weight is 445,000,000
  for:
  - action
  - justification
  - what
- id: half
  bytecode: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  has: 6002600354811515610fc357fe5b04811115
  says: the summed weight of recovered signers must exceed totalVoteWeight (slot 3) divided by 2
  for:
  - justification
  - what
- id: wtx
  tx: '0x51c659fe10c923b11052a075548b53f47249eb30586dcca3c4635303a23e300a'
  to: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  ok: true
  says: a real withdrawal by validator signatures succeeded
  for:
  - evidence-1
  - what
- id: owner
  call: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  fn: owner()(address)
  is: '0xecba1d33b889f66ad426535f970d1e033ba5c79c'
  says: the owner is an EOA-held address
  for:
  - action
- id: owner-code
  code: '0xecba1d33b889f66ad426535f970d1e033ba5c79c'
  is: empty
  says: the owner has no code
  for:
  - notes
- call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x453095fc585c5fda2756ed16990463038a6d8a17'
  is: '149312462608'
  says: the vault holds about 149,312 USDT
  id: bal
  for:
  - what
- id: w0
  call: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  fn: voteWeight(address)(uint256)
  args:
  - '0x8931622ac74bc681a71f487d2876f39b6656a1b9'
  is: '40000000'
  says: validator weight
  for:
  - action
  - justification
  - what
- id: c0
  code: '0x8931622ac74bc681a71f487d2876f39b6656a1b9'
  is: empty
  says: validator has no code
  for:
  - action
  - what
- id: w1
  call: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  fn: voteWeight(address)(uint256)
  args:
  - '0x094b8ca5a999732d1eb5be05fa879ed768b5a1fd'
  is: '40000000'
  says: validator weight
  for:
  - action
  - justification
  - what
- id: c1
  code: '0x094b8ca5a999732d1eb5be05fa879ed768b5a1fd'
  is: empty
  says: validator has no code
  for:
  - action
  - what
- id: w2
  call: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  fn: voteWeight(address)(uint256)
  args:
  - '0x162bf73f67589c2f2963bb872d1b3624fe972a50'
  is: '40000000'
  says: validator weight
  for:
  - action
  - justification
  - what
- id: c2
  code: '0x162bf73f67589c2f2963bb872d1b3624fe972a50'
  is: empty
  says: validator has no code
  for:
  - action
  - what
- id: w3
  call: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  fn: voteWeight(address)(uint256)
  args:
  - '0x5a432590efa0e69bbe5e005f0275439be8bdf77d'
  is: '40000000'
  says: validator weight
  for:
  - action
  - justification
  - what
- id: c3
  code: '0x5a432590efa0e69bbe5e005f0275439be8bdf77d'
  is: empty
  says: validator has no code
  for:
  - action
  - what
- id: w4
  call: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  fn: voteWeight(address)(uint256)
  args:
  - '0x113e5ddf16acab15b1a677136a25da4faab30ca0'
  is: '40000000'
  says: validator weight
  for:
  - action
  - justification
  - what
- id: c4
  code: '0x113e5ddf16acab15b1a677136a25da4faab30ca0'
  is: empty
  says: validator has no code
  for:
  - action
  - what
- id: w5
  call: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  fn: voteWeight(address)(uint256)
  args:
  - '0x34875a4539ff75f52f6189c9753bf663c79dcad2'
  is: '40000000'
  says: validator weight
  for:
  - action
  - justification
  - what
- id: c5
  code: '0x34875a4539ff75f52f6189c9753bf663c79dcad2'
  is: empty
  says: validator has no code
  for:
  - action
  - what
- id: w6
  call: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  fn: voteWeight(address)(uint256)
  args:
  - '0x3d5da9b05bc7b5ae0b71d9709f29e91e1b408b8f'
  is: '40000000'
  says: validator weight
  for:
  - action
  - justification
  - what
- id: c6
  code: '0x3d5da9b05bc7b5ae0b71d9709f29e91e1b408b8f'
  is: empty
  says: validator has no code
  for:
  - action
  - what
- id: w7
  call: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  fn: voteWeight(address)(uint256)
  args:
  - '0x11683984df6c4eb544c99222109fe6b350ff191a'
  is: '40000000'
  says: validator weight
  for:
  - action
  - justification
  - what
- id: c7
  code: '0x11683984df6c4eb544c99222109fe6b350ff191a'
  is: empty
  says: validator has no code
  for:
  - action
  - what
- id: w8
  call: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  fn: voteWeight(address)(uint256)
  args:
  - '0x5293d47154a7c7b08fdb950a2fa2a624a6b6b230'
  is: '40000000'
  says: validator weight
  for:
  - action
  - justification
  - what
- id: c8
  code: '0x5293d47154a7c7b08fdb950a2fa2a624a6b6b230'
  is: empty
  says: validator has no code
  for:
  - action
  - what
- id: w9
  call: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  fn: voteWeight(address)(uint256)
  args:
  - '0x948761924cca06338b71efde1108a15808da3dea'
  is: '40000000'
  says: validator weight
  for:
  - action
  - justification
  - what
- id: c9
  code: '0x948761924cca06338b71efde1108a15808da3dea'
  is: empty
  says: validator has no code
  for:
  - action
  - what
- id: w10
  call: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  fn: voteWeight(address)(uint256)
  args:
  - '0xa933a35c87d988a9fc1fb49016bd876bf5dfc467'
  is: '45000000'
  says: validator weight
  for:
  - action
  - justification
  - what
- id: c10
  code: '0xa933a35c87d988a9fc1fb49016bd876bf5dfc467'
  is: empty
  says: validator has no code
  for:
  - action
  - what
- id: n10
  nonce: '0xa933a35c87d988a9fc1fb49016bd876bf5dfc467'
  is: 0
  says: this validator never sent a transaction; validators only sign
  for:
  - notes
- id: caller-is-payee
  bytecode: '0x453095fc585c5fda2756ed16990463038a6d8a17'
  has: 3373ffffffffffffffffffffffffffffffffffffffff16141515610c38
  says: the withdrawal compares the caller with the named recipient and reverts unless they are equal
  for:
  - what
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-453095fc, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Vault (149,312 USDT of its own; 3 addresses run this code): payouts need signatures carrying more
    than half of the vote weight of eleven validators fixed for good (weights sum to 445M; any five hold at most
    205M), so six validators moving to real code lock the funds. Moved to fixed-signer (nothing replaces a validator),
    re-rated HIGH to INFORMATIONAL, PQ-17, funds-locked. Refuter agreed with no objection.'
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block. The operator's key is fixed, or its setter recovers the same keys it replaces, and the payout is sent by users: the entry point takes any caller or pays the caller (the added open-call or pay-caller check). Under the amended text that is the third-party case: the users who lose send the transaction, and the operator's key accounts run no code there to vouch. It stays a migration notice at INFORMATIONAL, since nothing breaks unless a key holder takes real code."
  claims: "fd696bb00c496d62278fe825c5196ce2f644786e429d3372b5845cc310b96a3a"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 30 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "8df4b3ca925fe390dafeef73400ffece790fa961e3341ef04c6d48afba22c908"
related: []
---

## What happens

This vault (149,312 USDT) pays the caller only when recovered validators hold more than half of 445,000,000 vote weight. Validators whose accounts take real code recover nothing in the user's transaction, and weights cannot change, so six such validators stop payouts. EIP-7702 still works.

## Evidence

- [A withdrawal](https://etherscan.io/tx/0x51c659fe10c923b11052a075548b53f47249eb30586dcca3c4635303a23e300a) recovered validator signatures and paid out.

## Reviewer notes

### Mechanism

Unverified code. withdrawBySigns (selector 0x3dc17a52) takes signer, r, s and v arrays, recovers each with the precompile (CALL forwarding GAS), sums voteWeight of the recovered addresses and requires the sum to exceed totalVoteWeight/2 (bytecode 6002 6003 54 ... 04 81 11 15). The caller must be the recipient. Weights: ten validators at 40,000,000 and one at 45,000,000, summing to the 445,000,000 total; all have no code and nonce 0. The runtime dispatcher has no function that writes voteWeight or totalVoteWeight (decompiler: only transferOwnership, deposits and withdrawBySigns write state). The owner 0xecba1d33… (EOA) can only transfer ownership. Five validators migrating leave at least 240,000,000, still above half; six leave at most 205,000,000. Amended text: the payee must be the caller (caller-is-payee), so the user sends; the validator's code never runs there to vouch.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: A fixed gas amount for the recovery: the precompile CALL forwards GAS.
- Ruled out: A caller approval for validators: only recovered signatures count; validators have nonce 0.

### Questions

- Confirm on a fork that no runtime function writes the voteWeight mapping or slot 3 (totalVoteWeight); the decompiler shows none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151: users submit, and the keys cannot vouch there.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.
