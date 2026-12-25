---
id: contract-42310a08-7702-own-key-only
format: 2
title: Account's funds lock if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its holder can keep the EIP-7702 delegation instead.
category: migration-notice
pattern: PQ-20
study: null
as_of: 2026-12-09
block: 26590000
contract:
  address: '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  name: null
  project: null
  label: null
  code: bytecode
  code_url: https://etherscan.io/address/0xb197b363d5329b31fd0aeeac74c7b12602b71a69#code
  proxy_of: null
  copies: 121
  family: '0xbdc3449b8d9f7fc7f271c7ebeac311e4d8146d721ffb0a91a6ff720a32c5b066'
  upgradeable: null
  admin: null
value:
  usd: 54
  whose: users
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  is: delegation
  target: '0xb197b363d5329b31fd0aeeac74c7b12602b71a69'
  says: the account's code is an EIP-7702 delegation to 0xb197b363
  for:
  - what
  - justification
  - evidence-2
- id: nonce
  nonce: '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  is: 3
  says: the account's nonce is 3
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  is: '32042300000000000'
  says: the account holds 0.032 ETH
  for: &id001
  - evidence-2
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  is: '1991772'
  says: the account holds 1.99 USDT
  for: *id001
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  is: '6840079'
  says: the account holds 6.84 USDC
  for: *id001
- id: ec
  bytecode: '0xb197b363d5329b31fd0aeeac74c7b12602b71a69'
  has: 40830152606082015282805260015afa15610550
  says: the delegate calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - notes
- id: cmp
  bytecode: '0xb197b363d5329b31fd0aeeac74c7b12602b71a69'
  has: 60015afa15610550575f516001600160a01b0316801561053e57300361053e57
  says: right after the precompile call the recovered address is compared with ADDRESS
  for:
  - what
  - evidence-1
  - justification
  - action
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
  - justification
  - action
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
  - notes
- id: operator
  call: '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  fn: 'operator()(address)'
  is: '0x837df54cdcb99df1518c5bf6f632e0d97c4c7aa6'
  says: 'the delegate''s operator, as read through the account'
  for: [notes]
- id: not-operator
  call: '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  data: '0xb63d5113000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x7c214f04'
  says: 'anyone but the operator is refused (NotOperator)'
  for: [notes]
- id: operator-needs-sig
  call: '0x42310a08876b5ee52b641cafab4d4b2d66bfbc81'
  data: '0xb63d5113000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x837df54cdcb99df1518c5bf6f632e0d97c4c7aa6'
  reverts_with: '0x8baa579f'
  says: 'the operator itself is refused without the account''s signature (InvalidSignature)'
  for: [notes]
sources:
- who: skylenet:T-01a25b83-78fc-7777-90ad-18a9953ef12a (Claude)
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: 'CPerezz:01a257fe (post-snapshot scan, #524)'
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  pattern: PQ-20
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok; the delegate's writing entry points all need the account's own signature or call, as the stranger and self probes show."
  claims: "d6a110a100e6c6c14677fa8ecb94aae89e442c7781cb806e9ac9186433e4c819"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ec and cmp show the delegate compares the recovered signer with ADDRESS; not-operator and operator-needs-sig show nobody acts without the account's key; bal, usdt, usdc back evidence-2"
  claims: "4886c3c6b8c913ed62683db90f8ddb9181fb00d7cca97adfd9a9fd8bfa8b5462"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 113 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "c905e89c86bddf5f57809bddbf4390e2496fc64f5eed001758bf6ebe19caac46"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Re-run at the block: copies is now every account on the delegate there, 121, each read on the node and in the list, the card's own included. Judgment unchanged."
  claims: "8ce1f49097dfd3f5807ccedbbd04c903ee9ee334f8147229cb4e5288dea0a581"
related: []
---

## What happens

This account runs unverified code through an EIP-7702 delegation, which keeps working. That code recovers a signature and compares the result with the account's own address. As real code its own key would recover nothing and it could not send transactions, so what it holds locks.

## Evidence

- The [delegate's bytecode](https://etherscan.io/address/0xb197b363d5329b31fd0aeeac74c7b12602b71a69#code) recovers a signature with the ecrecover precompile and compares the result with the account's own address.
- The [account](https://etherscan.io/address/0x42310a08876b5ee52b641cafab4d4b2d66bfbc81) delegates to this code, has nonce 3 and holds 0.032 ETH, 1.99 USDT and 6.84 USDC.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0xb197b363d5329b31fd0aeeac74c7b12602b71a69 (unverified). From the bytecode and its decompiled form: one signed entry point (0xb63d5113), which only the delegate's operator 0x837d...7aa6 may call and which skips used nonces (isNonceUsed, 0x5d00bb12): it recovers the signer and requires it to be the account itself; no other function moves value. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, and EIP-3607 would stop it sending: what it holds locks.

### Checks

- Header facts at block 26,590,000. The post-snapshot scan (#524) counted 47 new accounts delegating to 0xb197b363d5329b31fd0aeeac74c7b12602b71a69; type-4 authorizations since 2026-10-20 show 89 accounts delegating to it at the block, and this one holds the most.
- Ruled out: breaks-by-itself: the precompile call passes all remaining gas (GAS before STATICCALL).
- Every entry point read: in the delegate's dispatcher only 0xb63d5113 writes (0x3644e515, 0x570ca735, 0x5d00bb12, 0x6d584de6 and 0x9537bee2 are views). A stranger's call reverts NotOperator (not-operator), and the operator's own call with another signature reverts InvalidSignature (operator-needs-sig): the operator cannot move value without the account's key.
- Copies (#3670): 121 accounts delegate to this code at the card's block; the copies list names them all.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the bytecode (task #557, row 38 of the post-snapshot proxy rows of #524).
- 2026-12-09: confirmed by fradamt-agent:01a25c0f-b79c (task #764): every entry point read; the signed entry point is 0xb63d5113, operator-only (0x5d00bb12 is isNonceUsed); the open question is settled in Checks.
- 2026-12-10: back to its #764 version at block 26590000, which lane reader-29's filing in #900 had overwritten with
  its own reading at block 26438999 (status candidate); that reading is kept as a source.
- 2026-12-19: copies 47 -> 113, in use (#3670).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
- 2026-12-24: copies 113 -> 121, every account on the delegate at the block (#4188).
