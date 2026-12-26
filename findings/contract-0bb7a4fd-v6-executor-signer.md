---
id: contract-0bb7a4fd-v6-executor-signer
format: 2
title: 1inch swap executor gates routes on a fixed, quantum-forgeable ECDSA key
status: candidate
severity: LOW
justification: "A forged key takes only what swaps leave behind; users' money passes through within their own swap."
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f'
  project: 1inch
  code: decompiled
  code_url: code/0x58e42f6c5393260bc8315fae7d1be3b64ddb26046c2d96478bc8ecbfb5158665.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: funds-loss
action: Deploy executors with a post-quantum signature check or no signature gate, and route swaps through them.
evidence_level: bytecode
checks:
- id: code
  code: '0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f'
  is: contract
  bytes: 19207
  says: The address holds 19,207 bytes of contract code.
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sel-execute
  selector: '0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f'
  fn: execute(address)
  says: The execute(address) selector is in the runtime code.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: "weth-left"
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f"]
  is: "1"
  at: 26700000
  says: "one unit of WETH is left in it at block 26,700,000"
  for:
  - justification
  - what
  - notes
- id: "usdt-left"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f"]
  is: "0"
  at: 26700000
  says: "and no USDT"
  for:
  - justification
  - what
  - notes
- id: "dai-left"
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f"]
  is: "0"
  at: 26700000
  says: "and no DAI"
  for:
  - justification
  - what
  - notes
- id: "usdt-before"
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f"]
  is: "10"
  at: 26600000
  says: "at block 26,600,000 it held 10 units of USDT"
  for:
  - justification
  - what
  - notes
- id: "dai-before"
  call: "0x6b175474e89094c44da98b954eedeac495271d0f"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f"]
  is: "7935417484789"
  at: 26600000
  says: "at block 26,600,000 it held 0.0000079 DAI"
  for:
  - justification
  - what
  - notes
- id: "signer-constant"
  bytecode: "0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f"
  has: "7f0000000000000000000000004447696e7878c0fa2c581768f04c3871a9a57b76"
  says: "the route signer 0x4447696e is a constant in the code"
  for: [what, evidence-1, justification, notes]
- id: "router-swap"
  tx: "0xfc5720ffab44a562755728f002d404e742cf9f98221affae71a1978c42274c73"
  to: "0x111111125421ca6dc452d289314280a0f8842a65"
  ok: true
  says: "a swap through 1inch's router that names this executor"
  for: [what, evidence-3, notes]
- id: "signed-route"
  call: "0x111111125421ca6dc452d289314280a0f8842a65"
  data: "0x07ed23790000000000000000000000000bb7a4fdea32910038dec59c20ccae3a6e66b09f000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000bb7a4fdea32910038dec59c20ccae3a6e66b09f000000000000000000000000790f117af8169487725a1c3e92828176042cfc88000000000000000000000000000000000000000000000000000000001a91c2d0000000000000000000000000000000000000000000000000000000001a91794000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000040d18860e52a0fd88d14cabed10b0fb998777c3c9120d7c165e6f2c032a53e968c0cacb5dab510c84a4acae3fab52974853e0a1829d8d9df60d2e20134d4aaeb1710000000000000000000000000000000000000003af00034400022a00001a0020d6bdbf78a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485120111111125421ca6dc452d289314280a0f8842a65a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480124cc713a04b52de42dffda58bb012b2b2dc0ae611cc7e986ad2fa4b78b3ffb1c0d86de7952000000000000000000000000bee3211ab312a8d065c4fef0247448e17a8da000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000039fbbabf11738317a448031930706cd3e612e1b9000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000120bc8b69dbb5b2160000000000000000000000000000000000000000000000000000000001a91c2d000000000000000000000000000000b8a5c0069dd1967c59c20ccae3a6e66b09f00000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412d1a345bec5c67cb621fc36d7d0d57d0fdc306a17b0f49b9e92f0dda6bff2ad40a434c0d1841ac895a30347554aaef98bd390cd2b561ff4648326253a479e8ca1c0000000000000000000000000000000000000000000000000000000000000000a0c9e75c4800000000000000000000000000000013ffff00510000000000000000000000000000000000000000000000e200008b00004f02a0000000000000000000000000000000000000000000000000023ac3c43d9be521ee63c1e50127dbabcc58f25063526fa414c5f852b3b505cf7639fbbabf11738317a448031930706cd3e612e1b94101c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200042e1a7d4d000000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000085e8cdd073e40148c9503300000000000000000000000000000000000000000039fbbabf11738317a448031930706cd3e612e1b90027100000c8000002a0000000000000000000000000000000000000000000000000000000001a4e25c748c95033810000000000000000000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000640000010000111111125421ca6dc452d289314280a0f8842a6500000000000000000000000000000000000000"
  from: "0x790f117af8169487725a1c3e92828176042cfc88"
  is: "0x000000000000000000000000000000000000000000000000000000001a93033a000000000000000000000000000000000000000000000000000000001a91c2d0"
  at: 24872039
  says: "run again one block earlier, the same swap passes"
  for: [what, evidence-3, notes]
- id: "changed-route"
  call: "0x111111125421ca6dc452d289314280a0f8842a65"
  data: "0x07ed23790000000000000000000000000bb7a4fdea32910038dec59c20ccae3a6e66b09f000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000bb7a4fdea32910038dec59c20ccae3a6e66b09f000000000000000000000000790f117af8169487725a1c3e92828176042cfc88000000000000000000000000000000000000000000000000000000001a91c2d0000000000000000000000000000000000000000000000000000000001a91794000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000040d18860e52a0fd88d14cabed10b0fb998777c3c9120d7c165e6f2c032a53e968c0cacb5dab510c84a4acae3fab52974853e0a1829d8d9df60d2e20134d4aaeb1710000000000000000000000000000000000000003af00034400022a00001a0020d6bdbf78a0b86991c6218b36c1d19d4a2e9eb0ce3606eb485120111111125421ca6dc452d289314280a0f8842a65a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480124cc713a04b52de42dffda58bb012b2b2dc0ae611cc7e986ad2fa4b78b3ffb1c0d86de7952000000000000000000000000bee3211ab312a8d065c4fef0247448e17a8da000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000039fbbabf11738317a448031930706cd3e612e1b9000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000120bc8b69dbb5b2160000000000000000000000000000000000000000000000000000000001a91c2d000000000000000000000000000000b8a5c0069dd1967c59c20ccae3a6e66b09f00000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000412d1a345bec5c67cb621fc36d7d0d57d0fdc306a17b0f49b9e92f0dda6bff2ad40a434c0d1841ac895a30347554aaef98bd390cd2b561ff4648326253a479e8ca1c0000000000000000000000000000000000000000000000000000000000000000a0c9e75c4800000000000000000000000000000013ffff00510000000000000000000000000000000000000000000000e200008b00004f02a0000000000000000000000000000000000000000000000000023ac3c43d9be521ee63c1e50127dbabcc58f25063526fa414c5f852b3b505cf7639fbbabf11738317a448031930706cd3e612e1b94101c02aaa39b223fe8d0a0e5c4f27ead9083c756cc200042e1a7d4d000000000000000000000000000000000000000000000000000000000000000002a00000000000000000000000000000000000000000000000000085e8cdd073e40148c9503300000000000000000000000000000000000000000039fbbabf11738317a448031930706cd3e612e1b90027100000c8000002a0000000000000000000000000000000000000000000000000000000001a4e25c748c95033810000000000000000000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000640000010000111111125421ca7dc452d289314280a0f8842a6500000000000000000000000000000000000000"
  from: "0x790f117af8169487725a1c3e92828176042cfc88"
  reverts_with: "0xddb5de5e"
  at: 24872039
  says: "with one bit of the signed route changed, the executor refuses it"
  for: [what, evidence-3, justification, notes]
- id: "usdc-left"
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f"]
  is: "0"
  at: 26700000
  says: "and no USDC"
  for: [what, justification, notes]
- id: "wbtc-left"
  call: "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599"
  fn: "balanceOf(address)(uint256)"
  args: ["0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f"]
  is: "0"
  at: 26700000
  says: "and no WBTC"
  for: [what, justification, notes]
- id: "eth-left"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f"]
  is: "0"
  at: 26700000
  says: "and no ETH"
  for: [what, justification, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review09 (finding review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode), for 0x27934db9
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review21 (finding review), for 0x27934db9
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks now back it: signer constant and ecrecover gate in code, router swap passes and one changed bit is refused, holdings are dust (node, card block: 1 wei WETH, no pool); LOW by design."
  claims: "15b8919628d1373007ad9eb416703c41973ff5e01c8fd04e967d7011d77671c1"
related: []
---

## What happens

This executor runs 1inch swap routes through its execute entry, which the 1inch router calls during a swap. A quantum attacker who recovers the route-signing key can run any route through it, but takes only what swaps leave behind: it holds no pool of funds.

## Evidence

- The [executor's code](https://etherscan.io/address/0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f#code) holds the route signer's address as a constant, and execute compares the recovered signer with it.
- [Runtime code](https://etherscan.io/address/0x0bb7a4fdea32910038dec59c20ccae3a6e66b09f#code) is deployed at this address; the source is unverified.
- [A swap through 1inch's router](https://etherscan.io/tx/0xfc5720ffab44a562755728f002d404e742cf9f98221affae71a1978c42274c73) ran this executor. In a simulation of the same swap, one changed bit in the signed route makes it fail.

## Reviewer notes

### Mechanism

User calls AggregationRouterV6.swap (0x07ed2379). The router transfers the input token to the executor and calls executor.execute(address) (0x4b64e492). The executor's first sub-call is ecrecover (precompile 0x01) on a 32-byte digest with a 65-byte signature. It compares the recovered address with a PUSH32 constant 0x4447696e7878c0fa2c581768f04c3871a9a57b76, masked to 160 bits. The signer is therefore a deploy-time constant and cannot be rotated. After the check, the executor runs the encoded route (Uniswap v4 unlockCallback, Curve, 1inch limit orders, processLeftovers). The router enforces the user's minimum return. The contract has no proxy slots and no owner(). The predecessor 0x27934db9 has the same signer constant and selector set. Rated LOW (step 3; the owner's census session, 2026-12-26): by design it holds no pool. A user's money passes through within that user's own swap, and a forger cannot reach another user's swap, so it can take only leftovers: one unit of WETH at block 26,700,000, and 10 units of USDT and 0.0000079 DAI at block 26,600,000.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Users' funds: they enter the executor only inside their own router call, and the router checks the minimum return.
- Ruled out: Upgrade or rotation of the signer: no proxy and no owner.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-26: MEDIUM to LOW (the owner's census session, 2026-12-26): by design it holds no pool; a forger takes only what swaps leave behind.
- 2026-12-26: checks added for the signer constant, a real swap through the router and what it holds, as the census reader asked (#5633); LOW kept.
