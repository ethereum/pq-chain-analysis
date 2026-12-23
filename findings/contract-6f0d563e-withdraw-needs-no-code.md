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
- id: eth-ledger
  call: '0x6f0d563eee0aee5154474129fc45110ca12d6a58'
  data: '0x000000001931f928f9471b06e5c30f9a224c0e77b086728a82e27d6202bc71f95987926b41d5ddf0567b98336adb4d679530a09ce9373f5bc6f0f4815325f66641145c8b168af43ee5253c2455fcf4348f278e11a27874bab0f7f703a2d32ab56710f7ff80f089041718c670c4b2405fda9cb67a19fe2caa3d4c39542c6c7be4b13e313466ac8a16c1b3df7d1fb740b6e125481872caf48b063e358b83c602502b97d28d0b27f6c4a191df9fed9a6123c48664841af64736aa17a6b295f37058d13f2510e6530a0e37f04a90cba529c9ab176f58e01283cedb3bc32b6f29a7cd519fe44158403753cdb5b792be011150bddb63636a54f3c01b7f19d3252e6537bf93954cc0e13718b45a77cc358ac9194d52c5aa99d0bc4255d80a9ecfc93754af57e9b594ae6f2f49db57639acd235798b2c3b715e3bcfdac3f3e12c1bd319e67fe199698e3fd9c16d59cbe5d922373b9a9c930fcb11bb4356da1be6e39e758176dc404c8dc78721c94e38acb9c50ca63bec5841bc74a07ddfe9b00ce61b8ed212f24c1eab441d0b340550dddc88f7a59824c3aefc8d6d92a5ab699d72dd3b69d00d27690c6ce61f2b89c18cb70f2c0111d5fd1f34a4f97221b067ad5e996bac0378242d54fed019e13a587320564d9d75f35ed61b88a7f3d173bc452cf207d0223ccc199344f359dc6951e3f7c2857f676c5c1cf17a7ba4cdf752731f1d26a770ee87e074e5abb533571a187b3f70433a79ffae9c8314252b100f7c10eb5230de3ada99874496daf8aa4284a04106d480b52bde46821400fc52729c3d8ff9a67acca54dbee1c7095fd0a1b4b2b1e1a7cb72cc4772c534fd63da13bca6018f914b24d9fe6cb21e824dfe1aba2b13bdb6de73b1cb68cedae57e782b8e8f0253772604b7892863bf311dd3c3810a63c7d97c93ac1486911b3e48dcb1a603f5e7e70f78e39f9796810b9383a18e098fa56744866017b135da2b15963a045234c17a2da2ce3e8825002d6961b67fadb6f030287cfebbd21b5c8a5429b40eabc994e29ef12b3205dca6e6ddface642593ce37d9e6ad51941bac7b10b91d366d41527ce83d56e9a579bb902a7f34e54b881f470f47467e9a7452771e19f16bd71f66bb299135c7c92abd92cf11ec9eff458a8abb7496934db06ebacb6243626a774de4ab0ffca9c3d935701ace7c52ea7d25c29d1ce3bca36d1fd3eba5b008306014789ba0f5b00a069e2d83fdada84c0f78a69546413a104906ad4beecf4a8c13939890245e2e33c3d04cd640c0d55934c38f8b8ff586e06a4f3ed7fb6737191d1ba2d52b32af0ff56352c3ecc9591dcfb19d23601acbccb380c45a3c74c032a443ea24806d1'
  override:
    '0x6f0d563eee0aee5154474129fc45110ca12d6a58':
      code: '0x6000604052600060605260045b80361461002f57803554806060510160605215156040510160405260200161000c565b60406040f3'
  is: '0x000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000021798b15867754c'
  says: 30 accounts' recorded ETH adds up to 0.150757 ETH, read from the balance mapping (slot 13)
  for:
  - whose
  - notes
- id: usdc-held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6f0d563eee0aee5154474129fc45110ca12d6a58'
  is: '3795242536'
  says: the contract holds 3,795.24 USDC
  for:
  - whose
  - notes
- id: allocations
  call: '0x9999999999999999999999999999999999999999'
  data: '0x00000000bc76853b586dc1652e0c3b7c418ac6c584a678d600001315506130ede4377b01e9ffec8cf81e3c3f3b0ca545a26e8f6d2e9c98fe0000051a15ef269003b85303efec3b2a546b15dd1a690255b1753dc1f008d36d0000337cebfabee1773b3301'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x61dead6103005273a0b86991c6218b36c1d19d4a2e9eb0ce3606eb486103205273dac17f958d2ee523a2206206994597c13d831ec76103405260045b8036146101c1578035610180526101805160601c61020452610180516bffffffffffffffffffffffff1660081c6102245261018051601f1a15610244527f75256893000000000000000000000000000000000000000000000000000000006101e052610204516101e4526102245161020452610244516102245260206102a060646101e0736f0d563eee0aee5154474129fc45110ca12d6a585afa156101bb577fdae729f6000000000000000000000000000000000000000000000000000000006101e0526101805160601c6101e452610180516bffffffffffffffffffffffff1660081c6102045261018051601f1a156102245260206102c060646101e0736f0d563eee0aee5154474129fc45110ca12d6a585afa156101bb5761018051601f1a60200261030001518015906102c0511417156101bb576102a05180156101bb5761018051601f1a602002604001805182019052506000516001016000526101805160601c80610100511415602051016020526101005260200161003b565b60006000fd5b60a06000f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000dc40ec9e0000000000000000000000000000000000000000000000000000000000000000'
  says: three signed allocations are open for three accounts, 3,695.24 USDC in all
  for:
  - whose
  - notes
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
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: the split read from storage: balances and open allocations add up to what is held."
  claims: "69c9b1ab495290bde1445b3342908d01a9d2deebeab0eb4f314aac7433b28acf"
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
- Whose: every address in the contract's calls and events was read in the balance mapping (slot 13: account, then token), and every signed allocation (268, three open). Balances record all 0.1508 ETH for 30 accounts, all 100 USDT for 12 and 100.00 USDC for 19; two open allocations hold the other 3,695.24 USDC, so all of it is the players'. 18 of the 88 accounts with a balance already hold an EIP-7702 delegation and are refused.
- Ruled out: the row's old issue (account logic accepting only the account's own key): this is a game contract, not an account's logic; the recovered address is compared with msg.sender, which must already have no code, so EIP-8151 changes nothing on this path.
- Ruled out: an ERC-1271 path or fixed recovery gas: none seen in the decompiled code.
- Ruled out: a proxy: the EIP-1967 slot is empty and the tool reads it as not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-23: #4849: the split read from storage: balances and open allocations add up to what is held.
