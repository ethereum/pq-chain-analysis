---
id: contract-6b6020b8-7702-own-key-only
format: 2
title: Trading account's own signed orders stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; as an EIP-7702 delegation it keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39'
  code: decompiled
  code_url: code/0x2a96aeb8723d550ff34dfe1ad76e15aef9a8c61710795a8815d3b360f2999cdc.sol
  copies: 1
value:
  usd: 82
  whose: operator
  basis: held
activity:
  txs_90d: 16
impact: funds-locked
action: Keep the EIP-7702 delegation, or withdraw the funds or switch to logic with another key, before taking real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39'
  is: delegation
  target: '0xb2ea733efc0f2decf774d59373fac650421b7e04'
  says: the account's code is an EIP-7702 delegation to this logic
  for:
  - action
  - evidence-3
  - justification
  - what
- id: constgate
  bytecode: '0xb2ea733efc0f2decf774d59373fac650421b7e04'
  has: 5b306001600160a01b037f0000000000000000000000006b6020b829a4aacc4a82e3a4cd84c8ee570fec391614
  says: the logic compares address(this) with the constant 0x6b6020b8, so it works only at this account
  for:
  - what
- id: ecrec
  bytecode: '0xb2ea733efc0f2decf774d59373fac650421b7e04'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by the ecrecover precompile with all gas forwarded
  for:
  - evidence-1
  - what
- id: own
  bytecode: '0xb2ea733efc0f2decf774d59373fac650421b7e04'
  has: 5b90506001600160a01b038116301461179657
  says: the recovered address must equal the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invsig
  bytecode: '0xb2ea733efc0f2decf774d59373fac650421b7e04'
  has: 70496e76616c6964207369676e6174757265
  says: a mismatch reverts with Invalid signature
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xb2ea733efc0f2decf774d59373fac650421b7e04'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: selfgate
  bytecode: '0xb2ea733efc0f2decf774d59373fac650421b7e04'
  has: 5b3330146105d6576040516306b3d811
  says: the owner gate requires msg.sender to be the account itself
  for:
  - evidence-2
  - what
  - whose
- id: withdraw
  bytecode: '0xb2ea733efc0f2decf774d59373fac650421b7e04'
  has: 5b61116d6119a156
  says: withdraw first runs the self-call gate
  for:
  - action
  - evidence-2
  - what
  - whose
- id: stranger
  call: '0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39'
  from: '0x2222222222222222222222222222222222222222'
  data: '0xd9caed12000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x6b3d8110'
  says: withdraw from any other caller reverts at the self-call gate
  for:
  - evidence-2
  - whose
- id: nonce
  nonce: '0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39'
  is: 15
  says: the account has sent 15 transactions
  for:
  - evidence-3
- id: paused
  call: '0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39'
  fn: paused()(bool)
  is: false
  says: the account's trading is not paused
  for:
  - evidence-3
- id: solvers
  storage: '0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39'
  slot: '0xb74652a9cb628437133d259e7e353491b00aa1555b3e9bedf93c39aa8086e707'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: one solver is allowed
  for:
  - notes
- id: executors
  storage: '0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39'
  slot: '0xb74652a9cb628437133d259e7e353491b00aa1555b3e9bedf93c39aa8086e709'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: one executor is allowed
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39'
  is: '60997891'
  says: the account holds about 61 USDT
  for:
  - evidence-3
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39'
  is: '1131837881928836'
  says: the account holds about 0.0011 ETH
  for:
  - evidence-3
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6b6020b8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-38, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Account with an EIP-7702 delegation to unverified trading logic 0xb2ea... (read from bytecode,
    decompiled code used as a lead): a trade''s order book counts only if its signature recovers to the account
    itself, withdraw refuses any caller but the account, and there is no isValidSignature; the logic''s outgoing
    calls send no ETH. As real code its key would recover nothing and its funds (about 61 USDT, 0.0011 ETH and another
    token) would lock; as a delegation all keeps working. PQ-20, INFORMATIONAL (was LOW), funds-locked. Candidate
    on bytecode evidence. whose is the author''s judgment (operator: the account runs its own pool). The family''s
    replay is a bundled CoW settlement and is not cited. Refuter agreed, no objection; no correction.'
- who: "reader-38"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The logic reverts with Invalid signature unless the recovered address is the account itself (own, invsig), withdraw is self-call only (selfgate, stranger), and the account holds USDT and ETH"
  claims: "9fadfacf8aebaa6453cb5e981c2696e12440c546bd39052085094d6637f7efb7"
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: Trades revert with \"Invalid signature\" unless ECDSA recovers the account's own address; there is no isValidSignature. All 17 checks re-ran ok on the node at block 26,438,999."
  claims: "6ebf83f83e13406ce48d40c3ee2affb4094d1bae011222de1c635978e9f54a99"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "77d5d7658ea6c9b3d2d03fe488e4df8d64d928bcdcc920467def279601ea35b6"
related: []
---

## What happens

This account runs trading logic through an EIP-7702 delegation, which keeps working. A trade needs an order book signed by the account's own key, and a withdrawal needs the account to call itself. As real code, its key would recover nothing and it could not send, so its USDT and ETH would be locked.

## Evidence

- [Trades](https://etherscan.io/address/0xb2ea733efc0f2decf774d59373fac650421b7e04#code) revert with "Invalid signature" unless ECDSA recovers the account's own address; there is no isValidSignature.
- [Withdrawals](https://etherscan.io/address/0xb2ea733efc0f2decf774d59373fac650421b7e04#code) run only when the account calls itself; another caller is refused.
- The [account](https://etherscan.io/address/0x6b6020b829a4aacc4a82e3a4cd84c8ee570fec39) delegates to this logic, has nonce 15, is not paused, and holds about 61 USDT and 0.0011 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to unverified logic 0xb2ea733e (EIP-712 domain CrossMarketPool, v1). That logic first requires address(this) to equal the constant 0x6b6020b8, so it works only at this account. The trade function (selector 0xc8ce4cb6) requires tx.origin to be an allowed solver and msg.sender an allowed executor, checks the order book's expiry, builds an EIP-712 digest over address(this), recovers it with the ecrecover precompile (all gas forwarded) and reverts with "Invalid signature" unless the recovered address equals address(this); only then does it make its token transfers. withdraw(token,to,amount) requires msg.sender == address(this) (the decompiled reading shows the settings gated on the account's own address too). There is no isValidSignature and no stored owner key. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it, so trades revert, and EIP-3607 stops it sending, so withdraw is closed too: the USDT and ETH it holds would stay. At the block it is not paused and one solver and one executor are allowed.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: an ERC-1271 or second-key path: the logic has no isValidSignature selector, and the recovered address is compared only with address(this).
- Ruled out: breaks by itself: the family's replay (tx 0xddb392ce..., a CoW settlement that calls this account) succeeds under EIP-8151 alone and reverts only with the logic as real code at the account; it bundles other signed steps, so it is not cited.
- Ruled out: copies: the logic requires address(this) to be 0x6b6020b8, so no other account can use it.
- Ruled out: a dormant path: the account is not paused and has one allowed solver and one allowed executor.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
