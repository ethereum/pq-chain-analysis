---
id: contract-6f0d563e-withdraw-needs-no-code
format: 2
title: Players whose accounts take real code can no longer withdraw from this game
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player's account takes code; then the withdrawal refuses it.
category: migration-notice
pattern: PQ-26
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f0d563eee0aee5154474129fc45110ca12d6a58'
  code: decompiled
  code_url: code/0x42510a900203acc0c6a225286595da2242fe6fa3fa55bcd0bb606e8fe8b85422.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 4166
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell players to withdraw before they move their accounts to real code; the game's code cannot change.
evidence_level: bytecode
checks:
- id: gate-string
  bytecode: '0x6f0d563eee0aee5154474129fc45110ca12d6a58'
  has: 4e6f20636f6e74726163742063616c6c7320616c6c6f776564
  says: the code carries the revert reason "No contract calls allowed"
  for:
  - evidence-1
  - justification
  - what
- id: caller-with-code
  call: '0x6f0d563eee0aee5154474129fc45110ca12d6a58'
  data: '0x973cbcd800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: No contract calls allowed
  says: the withdrawal called from an address with code reverts at the code check
  for:
  - evidence-1
  - justification
  - what
- id: weth-code
  code: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: contract
  says: the caller of the previous check has code
  for:
  - evidence-1
- id: caller-without-code
  call: '0x6f0d563eee0aee5154474129fc45110ca12d6a58'
  data: '0x973cbcd800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'It is not valid rapid Cline! '
  says: the same call from an address without code passes the code check and reaches the signature check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-tx
  tx: '0xa9d39e0eb2ca70ae991757a90a0c00859eddfb41a5a564574fe28f665c20fb09'
  to: '0x6f0d563eee0aee5154474129fc45110ca12d6a58'
  ok: true
  says: a player's deposit call with ETH succeeded
  for:
  - evidence-2
  - what
  - whose
- id: no-proxy
  storage: '0x6f0d563eee0aee5154474129fc45110ca12d6a58'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the game is no EIP-1967 proxy
  for:
  - action
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6f0d563e, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified game contract (own code, not an EIP-7702 account): deposit and every player withdrawal
    refuse a caller with code, including an EIP-7702 delegation, and payouts are 2,300-gas transfers; the signature
    check is the caller''s own key with all gas, so EIP-8151 alone changes nothing: moved from 7702-own-key-only
    to withdraw-needs-no-code, INFORMATIONAL PQ-26. Dormant (no calls in 90 days); holds about $4.2k (whose open).
    Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The two calls show the withdrawal refuses a caller with code and lets a caller without code through to the signature check; the runtime code does CALLER EXTCODESIZE ISZERO and never reads ORIGIN, so this is PQ-26 and an INFORMATIONAL migration notice with funds-locked impact, as the rules say."
  claims: "3c932a7edb8ca2146f67fd3cca48703bb35393f53cfd4c6344668040a996c8ba"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The payout is gated on the caller's code (the gate checks), and no signature is checked on it, so neither the vouch nor a warm address changes the outcome. The rating is unchanged."
  claims: "e2eb81b9ec067cd8131d8be56cd50dcabc11a2e7af9763ee1a1f524d966dafc5"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: decompiled code gates deposit, withdraw and payout on empty msg.sender code and pays the caller's own balance; node calls show the gate refuse code and pass no-code callers."
  claims: "7a5f62b3318b0b16eafb5197f6734bfe395abc925548c11373f13a93f514d3fe"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Decompiled code and the node calls settle the no-code gate on deposit, withdraw and payout; my read of slot 6 at the block shows the pause flag clear, as the card's notes say."
  claims: "7805a886086e86825de196a868141098bae66624a83bb9e679782b7eab5e862a"
- who: "skylenet:T-01a264c0-363f-73ff-ada8-1422e47f7d10, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the no-code gate on deposit, withdraw and payout is settled by the node calls and the decompiled code, and my slot 6 read at the block shows the pause flag clear, so the withdraw path is live though dormant"
  claims: "8480604a6f2cb6d7f5cef05a063dd00a8fc53344907aae546316731b40259242"
related: []
---

## What happens

This unverified game takes ETH deposits and pays them out only to a caller that has no code. A player whose account takes real code, or an EIP-7702 delegation, is refused at that check, so its balance stays out of reach. The check reads code, not a signature, so neither amendment helps.

## Evidence

- The [withdrawal](https://etherscan.io/address/0x6f0d563eee0aee5154474129fc45110ca12d6a58#code) reverts "No contract calls allowed" for a caller with code and passes that check for one without.
- A player [deposited](https://etherscan.io/tx/0xa9d39e0eb2ca70ae991757a90a0c00859eddfb41a5a564574fe28f665c20fb09) ETH into the game.

## Reviewer notes

### Mechanism

Decompiled code. Deposit 0x336d477f, withdraw 0x973cbcd8 and payout 0x7be8f3c7 each require msg.sender to have no code ('No contract calls allowed'), then a 65-byte signature whose recovered address equals msg.sender ('It is not valid rapid Cline! '). The withdrawal pays the caller's own balance. A function callable only by the fixed address 0xe1e7913e08cd1b7dea896fff676f83dbb773b8fd sends the contract's ETH and a token's balance to that address, not to players. The pause flag (slot 6, byte 20) is clear at the block. No transaction called the contract in the 90 days to the block; the study's table shows recoveries from block 21,472,667 to 22,843,455.

### Checks

- Header facts: this address alone, at block 26,438,999.
- whose: deposits credit players and the withdrawal pays a caller's own balance, so the held balance is users' (the deposit tx, the caller-without-code path); the per-player split of the 0.15 ETH and tokens is not established.
- Ruled out: the row's old issue (account logic accepting only the account's own key): this is a game contract, not an account's logic; the recovered address is compared with msg.sender, which must already have no code, so EIP-8151 changes nothing on this path.
- Ruled out: an ERC-1271 path or fixed recovery gas: none seen in the decompiled code.
- Ruled out: a proxy: the EIP-1967 slot is empty and the tool reads it as not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
