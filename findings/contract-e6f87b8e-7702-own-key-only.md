---
id: contract-e6f87b8e-7702-own-key-only
format: 2
title: "Swap bot account can no longer sign or send if it takes this logic as real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if this account takes this logic as real code; its operators can still move the tokens out."
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-12-29
block: 26739200
contract:
  address: '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  code: bytecode
  code_url: https://etherscan.io/address/0xe6f87b8eae04944d5209d0ba290e7067050b728b#code
  copies: 1
value:
  usd: 1913833
  whose: operator
  basis: held
activity:
  txs_90d: 56805
impact: liveness
action: "Keep the EIP-7702 delegation, or move the funds to an account with another key, before giving this account real code."
evidence_level: bytecode
checks:
- id: deleg
  code: '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  is: delegation
  bytes: 23
  target: '0x63cafd14920156ab9976bc69c91baa74ff6a77d9'
  says: the account's code is an EIP-7702 delegation to the swap bot logic
  for:
  - action
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  is: 28
  says: the account has nonce 28
  for:
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  is: '1999620999048088485'
  says: the account holds 2.00 ETH
  for:
  - evidence-3
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  is: '624260450167'
  says: the account holds 624,260 USDT
  for:
  - evidence-3
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  is: '551172200865'
  says: the account holds 551,172 USDC
  for:
  - evidence-3
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  is: '480131033905677471795'
  says: the account holds 480.1 WETH
  for:
  - evidence-3
- id: sel1271
  bytecode: '0x63cafd14920156ab9976bc69c91baa74ff6a77d9'
  has: '631626ba7e1461170c57'
  says: the dispatcher routes isValidSignature (0x1626ba7e) to the signature check
  for:
  - evidence-1
  - what
- id: ecself
  bytecode: '0x63cafd14920156ab9976bc69c91baa74ff6a77d9'
  has: '9080840390855afa15801561187d573d5f5f3e3d5ffd5b50506040517fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffe001519150503073ffffffffffffffffffffffffffffffffffffffff821603'
  says: the precompile is called with all remaining gas and the recovered address is compared with the account's own address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: opgate
  bytecode: '0x63cafd14920156ab9976bc69c91baa74ff6a77d9'
  has: '335f528060205250600160405f205414'
  says: the swap functions look the caller up in the operator mapping and revert if it is not set
  for:
  - evidence-2
  - what
  - whose
- id: swapto
  bytecode: '0x63cafd14920156ab9976bc69c91baa74ff6a77d9'
  has: '63128acb0860e01b5f52306004'
  says: each swap call to a pool names the account itself as recipient
  for:
  - evidence-2
  - what
- id: cbpay
  bytecode: '0x63cafd14920156ab9976bc69c91baa74ff6a77d9'
  has: '5f5f5f5f84415af1'
  says: the only ETH the logic sends goes to the block's builder
  for:
  - evidence-2
  - what
- id: addop
  call: '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  data: '0x9870d7fe0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023033000000000000000000000000000000000000000000000000000000000000'
  says: a plain address cannot add an operator; only the account itself can
  for:
  - action
  - evidence-2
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
- id: r-selfonly-add
  bytecode: '0x63cafd14920156ab9976bc69c91baa74ff6a77d9'
  has: '33301461199857'
  says: addOperator (0x9870d7fe) requires msg.sender == address(this)
  for:
  - what
- id: r-selfonly-rm
  bytecode: '0x63cafd14920156ab9976bc69c91baa74ff6a77d9'
  has: '333014611adb57'
  says: 'removeOperator requires msg.sender == address(this): as real code nobody can remove an operator'
  for:
  - what
- id: out-fn
  bytecode: '0x63cafd14920156ab9976bc69c91baa74ff6a77d9'
  has: '6309e81b2381036116885761'
  says: the logic has a function 0x09e81b23, which the earlier logic lacked
  for:
  - evidence-2
  - what
- id: operator
  call: '0xe6f87b8eae04944d5209d0ba290e7067050b728b'
  fn: operators(address)(bool)
  args:
  - '0x93dfb33cc03b64cec14bcfe727472d35a83ce77b'
  is: true
  says: '0x93dfb33c is an operator'
  for:
  - evidence-2
  - what
  - justification
- id: operator-key
  code: '0x93dfb33cc03b64cec14bcfe727472d35a83ce77b'
  is: empty
  says: that operator is a key of its own, which keeps sending when this account cannot
  for:
  - what
  - justification
- id: taken
  call: '0x93dfb33cc03b64cec14bcfe727472d35a83ce77b'
  data: '0x12345678'
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0x93dfb33cc03b64cec14bcfe727472d35a83ce77b':
      code: '0x6101646100ee5f395f5f6101645f5f73e6f87b8eae04944d5209d0ba290e7067050b728b5af161ffff527f70a08231000000000000000000000000000000000000000000000000000000005f5273000000000000000000000000000000000000beef600452602061200060245f73dac17f958d2ee523a2206206994597c13d831ec75afa507f70a08231000000000000000000000000000000000000000000000000000000005f5273e6f87b8eae04944d5209d0ba290e7067050b728b600452602061202060245f73dac17f958d2ee523a2206206994597c13d831ec75afa5061ffff51612040526060612000f309e81b23000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000009158d28777000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b343fe30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
    '0x000000000000000000000000000000000000beef':
      code: '0x5f5f5260205ff3'
  is: '0x0000000000000000000000000000000000000000000000000000009158d288a300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  says: called by that operator, 0x09e81b23 sends all 624,260 USDT to a contract the operator names, and the account keeps none
  for:
  - evidence-2
  - what
  - justification
  - action
- id: taken-other
  call: '0x3333333333333333333333333333333333333333'
  data: '0x12345678'
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0x3333333333333333333333333333333333333333':
      code: '0x6101646100ee5f395f5f6101645f5f73e6f87b8eae04944d5209d0ba290e7067050b728b5af161ffff527f70a08231000000000000000000000000000000000000000000000000000000005f5273000000000000000000000000000000000000beef600452602061200060245f73dac17f958d2ee523a2206206994597c13d831ec75afa507f70a08231000000000000000000000000000000000000000000000000000000005f5273e6f87b8eae04944d5209d0ba290e7067050b728b600452602061202060245f73dac17f958d2ee523a2206206994597c13d831ec75afa5061ffff51612040526060612000f309e81b23000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000009158d28777000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b343fe30000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
    '0x000000000000000000000000000000000000beef':
      code: '0x5f5f5260205ff3'
  is: '0x000000000000000000000000000000000000000000000000000000000000012c0000000000000000000000000000000000000000000000000000009158d287770000000000000000000000000000000000000000000000000000000000000000'
  says: the same call from an account that is no operator moves nothing
  for:
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-e6f87b8e, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3, title, impact: the funds do not lock. As real code the account cannot send or sign, but
    its live operator 0x93df…e77b (a plain key, operators()=true, not removable once the account has code) still
    swaps every token with no signature, at a price it alone sets (calldata word 0x84): a call from it at the block
    swaps all 485,709 USDT for 92.3 WETH (~268.7 at market) and succeeds, so an operator holding a pool''s liquidity
    can take the value out. Card should say: as real code it can no longer  (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EIP-7702 account (nonce 22; 485,709 USDT, 485,165 USDC, 268.6 WETH, 0.50 ETH) delegated to an
    unverified swap-bot logic 0x3525...d1ff (bytecode evidence, candidate). isValidSignature accepts only an ECDSA
    recovery equal to the account itself; allow-listed operators can only swap through Uniswap V3 pools with output
    to the account and pay the builder; only the account adds or removes operators. Re-rated LOW -> INFORMATIONAL
    PQ-20 notice, impact funds-locked, whose operator. Refuter disagreed: it showed the live operator 0x93df...e77b
    sets the swap''s only price floor (calldata word 0x84) and argued impact should be liveness. Reader resolved:
    what-2 now says operators swap at a price floor they set and what-3 that the funds move only by operator swaps,
    with the refuter''s guard and self-only checks; impact stays funds-locked, since swap output returns to the
    account and only builder payments leave, so the holder has no exit (stated in ruled_out). Resubmitted ACCEPTED.'
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: second reading from the checks: The deployed logic answers isValidSignature only when ECDSA recovers the account's own address. All 17 checks re-ran ok on the node at block 26,438,999."
  claims: "cd46c9278d5512586e7dc48713aea534a23723c4aea0745dbacd2e7844c270cb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "9315919fb3c769bb9aba476268702972e53a34a42a9b3abba9fb49a7596fa105"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card now says operators can move any token out via 0x09e81b23 (out-fn, operator, taken, taken-other: all 624,260 USDT in a run, a stranger none), so funds stay reachable; INFORMATIONAL holds."
  claims: "670a8da8328804344b81dfdeff64acf294157d8e30880893a8d15ef52aadc799"
related: []
---

## What happens

It runs swap bot logic through an EIP-7702 delegation, which keeps working. The logic accepts a signature only if ECDSA recovers the account itself. As real code the account can't sign, send or change its operators. Its operators can still swap and move its tokens out, so the tokens don't lock.

## Evidence

- The [deployed logic](https://etherscan.io/address/0x63cafd14920156ab9976bc69c91baa74ff6a77d9#code) answers isValidSignature only when ECDSA recovers the account's own address.
- An [operator](https://etherscan.io/address/0x63cafd14920156ab9976bc69c91baa74ff6a77d9#code) can send any token to a contract it names: in a simulation one moves all 624,260 USDT, and a stranger moves none.
- The [account](https://etherscan.io/address/0xe6f87b8eae04944d5209d0ba290e7067050b728b) holds 624,260 USDT, 551,172 USDC, 480.1 WETH and 2.00 ETH, and has nonce 28.

## Reviewer notes

### Mechanism

The address is an EIP-7702 delegation to 0x63ca...77d9 (unverified, 7,209 bytes, read from the bytecode), since block 26,685,125; before that to 0x3525...d1ff. The dispatcher has operators(address), isValidSignature, addOperator (0x9870d7fe) and removeOperator (0xac8a584a), the last two only for the account itself. isValidSignature takes a 65-byte signature, refuses a high s, and returns the magic value only when ecrecover returns ADDRESS. The fallback serves swaps for operators on Uniswap v3 and v4, and 0x09e81b23, which is new: for an operator, with the block's exact timestamp, it transfers a named amount of a named token to a named contract, calls that contract and pulls back the token and amount the contract answers, which must meet a price word the operator also sets. With that word zero and a contract that answers zero, the tokens leave for good.

As real code the account keeps its storage, so its operators stay. The operator in the run is a plain key of its own. Its 2.00 ETH is the exception: the logic sends ETH only to a block's builder.

### Checks

- Header facts: this address alone, at block 26,739,200.
- Run: the operator's address is given code that makes the call and then reads both balances; the named contract is a stand-in that answers zero. The same code at another address changes nothing.
- Ruled out: ERC-1271: the only signature check compares the recovered address with the account itself.
- Ruled out: breaks by itself: the recovery forwards all gas, and a delegated account still recovers.
- `impact` was funds-locked while the logic could only swap into the account.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: confirmed by a reader of another model family (DeepSeek).
- 2026-12-24: copies 5 -> 1 (#3670).
- 2026-12-30: read again at block 26,739,200 (#6541) after the account moved to new logic; funds-locked to liveness.
