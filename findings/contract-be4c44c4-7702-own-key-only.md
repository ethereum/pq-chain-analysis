---
id: contract-be4c44c4-7702-own-key-only
format: 2
title: Account's payment logic stops accepting its own key once it has real code
status: confirmed
severity: INFORMATIONAL
justification: Works as an EIP-7702 delegation; breaks only if the holder gives the account this logic as real code.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe4c44c4336ee9f1e688c1a77577e1dea6f6f9a8'
  code: bytecode
  code_url: https://etherscan.io/address/0xbe4c44c4336ee9f1e688c1a77577e1dea6f6f9a8#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Keep the EIP-7702 delegation, or move the account's funds out before giving it real code that checks another
  key.
evidence_level: bytecode
checks:
- id: delegation
  code: '0xbe4c44c4336ee9f1e688c1a77577e1dea6f6f9a8'
  is: delegation
  target: '0x8a45caeb8c9741d45fb417f2c2da9ef3cea8f099'
  says: the account holds an EIP-7702 delegation to the intent logic
  for:
  - action
  - justification
  - what
- id: recover-self
  bytecode: '0x8a45caeb8c9741d45fb417f2c2da9ef3cea8f099'
  has: 60015afa156103ee575f516001600160a01b0316301415
  says: the precompile at address 1 is called with all gas and its result is compared with the account's own address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x8a45caeb8c9741d45fb417f2c2da9ef3cea8f099'
  has: 1626ba7e
  absent: true
  says: the delegate code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-2
  - what
- id: transfer
  bytecode: '0x8a45caeb8c9741d45fb417f2c2da9ef3cea8f099'
  has: 63a9059cbb
  says: the delegate code pays tokens with transfer
  for:
  - what
- id: pay-tx
  tx: '0x88329d22f61299d34c10d41af5944fb358e633acfe7278cf13a26aa6fd658d5e'
  to: '0xbe4c44c4336ee9f1e688c1a77577e1dea6f6f9a8'
  ok: true
  says: the account executed a signed intent on itself that paid USDC
  for:
  - evidence-1
  - what
- id: replay-8151
  replay: '0x88329d22f61299d34c10d41af5944fb358e633acfe7278cf13a26aa6fd658d5e'
  run: eip8151
  ok: true
  says: under EIP-8151 the payment still succeeds while the account holds a delegation
  for:
  - evidence-1
  - justification
  - what
- id: intent-nonce
  call: '0xbe4c44c4336ee9f1e688c1a77577e1dea6f6f9a8'
  data: '0x5b8899ad'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: three signed intents have been executed
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbe4c44c4336ee9f1e688c1a77577e1dea6f6f9a8'
  is: '1878567075000'
  says: the account holds 1,878,567,075,000 wei
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbe4c44c4336ee9f1e688c1a77577e1dea6f6f9a8'
  is: '0'
  says: the account holds no USDC
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbe4c44c4336ee9f1e688c1a77577e1dea6f6f9a8'
  is: '0'
  says: the account holds no USDT
  for:
  - notes
- id: sent
  nonce: '0xbe4c44c4336ee9f1e688c1a77577e1dea6f6f9a8'
  is: 64
  says: the account has sent 64 transactions with its key
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-be4c44c4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL (funds-locked) candidate on bytecode: 7702 delegate code pays out only on
    the account''s own signed intent, no ERC-1271; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Account's payment logic stops accepting its own key once it has real code: all 10 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card cove"
  claims: "f4bec1ec6cb1d573e829233cb1b77759fc1c7d4aab6f9b3231310d34dea26108"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: the intent logic compares recovery with ADDRESS (no ERC-1271), a signed payment succeeded and still succeeds under EIP-8151 as a delegation; no other finding filed."
  claims: "1e8c56633ec9b420f10768a4ba9222c86bcaf36c5aab4581fe100c6a9ea83d41"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (11 ok); the only change is impact: value.usd is 0 and no check shows an unpriced asset, so the lead's #3785 ruling makes it liveness. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "dd35d1e69263fc3cba272a2d286e3fad406709c68d4e661f68f1e839ec585bd0"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "774c7627b5b58a97961e7b9578504ba2503c3d95dbfb36f7a1b584bd3bf56662"
related: []
---

## What happens

This account delegates to logic that pays out its tokens on an intent signed with the account's own ECDSA key. As a delegation it keeps working. If the account took this logic as real code, its own signatures would stop counting here.

## Evidence

- [A payment](https://etherscan.io/tx/0x88329d22f61299d34c10d41af5944fb358e633acfe7278cf13a26aa6fd658d5e) the account sent to itself: its logic recovers the account's own signature, then pays USDC.
- The [delegate code](https://etherscan.io/address/0x8a45caeb8c9741d45fb417f2c2da9ef3cea8f099#code) requires the recovered signer to equal the account's address and has no ERC-1271 path.

## Reviewer notes

### Mechanism

The address holds an EIP-7702 delegation to unverified code at 0x8a45caeb. Its function 0x1c7b7e32 takes a signed intent (account, chain, token, recipient, amount, fee recipient, fee, nonce, deadline, optional executor, signature). It requires the intent's account field to equal ADDRESS, an executor field (when set) to equal CALLER, the deadline to be in the future and the nonce to equal the stored counter (3 at the block). It requires a 65-byte signature with low s and v 27 or 28, calls the precompile at address 1 with all remaining gas (STATICCALL), and reverts unless the recovered address equals ADDRESS. It then bumps the nonce and pays the token (transfer) or ETH to the recipient and the fee recipient. No function skips the signature, and the code has no isValidSignature. The account sent 64 transactions; it holds 1,878,567,075,000 wei and no USDC or USDT.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the delegate code, and the only recovery compares with ADDRESS.
- Ruled out: a break with nobody migrating: the recovery forwards all gas (GAS STATICCALL), and the replay of the payment transaction under EIP-8151 succeeds as today.
- Ruled out: a direct path in the logic: no function of the delegate code moves funds without the signature; the key can only send its own transactions while the account has no real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact set to liveness (was funds-locked): value.usd is 0 and no check shows an unpriced asset; the lead's ruling on #3785 (#3895).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
