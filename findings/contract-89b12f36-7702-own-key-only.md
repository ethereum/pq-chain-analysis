---
id: contract-89b12f36-7702-own-key-only
format: 2
title: Account's signed sweeps stop if it takes this unverified logic as real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; keeping its EIP-7702 delegation avoids
  it.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  code: bytecode
  code_url: https://etherscan.io/address/0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: funds-locked
action: Move the account's tokens out, or keep its EIP-7702 delegation, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  is: delegation
  target: '0xeeec4230f0a6c046d5e018bf2f12da4ef1d48f85'
  says: the account's code is an EIP-7702 delegation to 0xeeec4230
  for:
  - justification
  - what
- id: cmp
  bytecode: '0xeeec4230f0a6c046d5e018bf2f12da4ef1d48f85'
  has: 5b61018c309560018060a01b039551902061071a565b610790565b16036101c057
  says: the running address (ADDRESS) is compared with the recovered signer, jumping to the BadSig revert when they
    differ
  for:
  - evidence-1
  - what
- id: otherkey
  call: '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  data: '0x001dd2d3000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000002540be400000000000000000000000000000000000000000000000000000000000000303900000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x05312688'
  says: a sweep signed by another key reverts with BadSig()
  for:
  - evidence-1
  - what
- id: notself
  call: '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  data: '0x081cc0fc000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: not self
  says: the unsigned sweep refuses any caller but the account
  for:
  - what
- id: selfok
  call: '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  data: '0x081cc0fc000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  reverts_with: '0x3442deb5'
  says: from the account itself the unsigned sweep passes its caller check and stops only because there is no ETH
    to send
  for:
  - what
- id: deadline
  bytecode: '0xeeec4230f0a6c046d5e018bf2f12da4ef1d48f85'
  has: 8242116101e157
  says: the signed sweep reverts when the timestamp is past the signed deadline
  for:
  - what
- id: salt
  bytecode: '0xeeec4230f0a6c046d5e018bf2f12da4ef1d48f85'
  has: 5b805460ff19166001179055
  says: the signed salt is marked used after the signature is accepted
  for:
  - what
- id: tx1
  tx: '0x877e71b355e91a0ae46b35907c9f3de7798c427ab9c88ce4e2655b55c41d6a90'
  to: '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  ok: true
  says: a relayed signed sweep of the account succeeded
  for:
  - evidence-2
  - what
- id: nobase
  selector: '0xeeec4230f0a6c046d5e018bf2f12da4ef1d48f85'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the delegate has no ERC-1271 function
  for:
  - notes
- id: noowner
  selector: '0xeeec4230f0a6c046d5e018bf2f12da4ef1d48f85'
  fn: owner()(address)
  absent: true
  says: the delegate has no owner function
  for:
  - notes
- id: gas
  bytecode: '0xeeec4230f0a6c046d5e018bf2f12da4ef1d48f85'
  has: 60015afa
  says: the recovery staticcall forwards all gas
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: hex
  call: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  is: '100000000'
  says: the account holds 1 HEX (8 decimals)
  for:
  - action
  - evidence-3
- id: mkt-t0
  call: '0x55d5c232d921b9eaa6b37b5845e439acd04b4dba'
  fn: token0()(address)
  is: '0x2b591e99afe9f32eaa6214f7b7629768c40eeb39'
  says: the Uniswap V2 pair 0x55d5c232 has token0 0x2b591e99
  for:
  - notes
- id: mkt-t1
  call: '0x55d5c232d921b9eaa6b37b5845e439acd04b4dba'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: "and token1 0xc02aaa39, so it is the HEX/WETH pair"
  for:
  - notes
- id: mkt-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x55d5c232d921b9eaa6b37b5845e439acd04b4dba'
  is: '75912299547095709335'
  says: the Uniswap V2 HEX/WETH pair 0x55d5c232 holds 75.91 WETH, so HEX has a market
  for:
  - notes
- id: t1
  call: '0x68e7e90d4884c923011023b2472998f840723a03'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  is: '2700000000000000000'
  says: the account holds an unpriced token at 0x68e7e90d
  for:
  - evidence-3
- id: t2
  call: '0x43baa676ab627b4e9e10928f58531e8096391695'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  is: '10000000000000000000'
  says: the account holds an unpriced token at 0x43baa676
  for:
  - evidence-3
- id: t3
  call: '0x6cd62ece6442d3b989f8cd1b3201727964c6fc26'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  is: '1000000000000000000'
  says: the account holds an unpriced token at 0x6cd62ece
  for:
  - evidence-3
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  is: '0'
  says: the account holds no WETH
  for:
  - notes
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  is: '0'
  says: the account holds no WBTC
  for:
  - notes
- id: nft1
  call: '0x2249b5a319af5dfae7fcc8004a99e59dba285c21'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  is: '0'
  says: the account holds none of the NFTs at 0x2249b5a3
  for:
  - notes
- id: nft2
  call: '0xc5eebcc9f7d628fe8d7328e0470e0f74a0da73b2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  is: '0'
  says: the account holds none of the NFTs at 0xc5eebcc9
  for:
  - notes
- id: n1155
  call: '0xed79d03529706b33fb9b5309b99be553dd5ac44b'
  fn: balanceOf(address,uint256)(uint256)
  args:
  - '0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600'
  - 0
  is: '0'
  says: the account holds none of ERC-1155 token 0 at 0xed79d035
  for:
  - notes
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
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-89b12f36, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: evidence-3: HEX is not a priced token (absent from tools/tokens.json); the bullet should say
    the account holds 0 ETH and four unpriced tokens, among them 1 HEX. (the card was edited after this answer)'
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account delegated to unverified code that moves its ETH and tokens only on the account''s
    own ECDSA signature or its own call, no ERC-1271 or owner. INFORMATIONAL PQ-20 candidate; live; funds-locked
    if the account took this code as real code. The refuter objected that HEX is unpriced; corrected: the third
    Evidence bullet now says four unpriced tokens, among them 1 HEX.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp and otherkey show the delegate accepts only the account's own recovered key; tx1 (relayer 0x40b3d4ac calling 0x001dd2d3) shows the signed path live; balances match"
  claims: "eedbfeb8ebd8b2e254391b5f59d14f2d272c5d4b34b4e6a2bd0bc6d9ab69d9c3"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: sweeps signed by another key revert BadSig, unsigned ones refuse other callers, the relayed sweep succeeded and held-token balances were read; no other finding filed."
  claims: "9f1ff532437195c056665cb1c8efe9781a9f4a8752db96628a6292cbb492653d"
- who: "casparschwa:T-01a28f2a-d4bc-7259-a492-2fd544707281, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok on the node (24 ok, 2 written records). The hex check reads 1 HEX held. The new checks mkt-t0, mkt-t1 and mkt-weth show the Uniswap V2 HEX/WETH pair 0x55d5c232 holding 75.91 WETH, so HEX has a market and impact stays funds-locked at value.usd 0, as the lead's ruling on #3895 says. Cited transactions are not traced (traces are not available); no claim rests on a trace."
  claims: "134a420d0112404adc048084e520291693982ad42c78ec3b5346a0a69cf102c3"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Facts and checks re-run on the node: copies is now 1, as no other address runs or delegates to this exact code at the block. Judgment unchanged."
  claims: "ba0e62da13ec972f9c28dc67e58bd656c6657e121242ca00a3a505026f059f33"
related: []
---

## What happens

This account delegates to unverified code that moves its ETH and tokens only on its own key's signature or its own call. Its signed path is live, open to any relayer; it checks each signature's deadline and one-time salt. As real code its key would recover nothing and it could not send transactions.

## Evidence

- The [delegate](https://etherscan.io/address/0xeeec4230f0a6c046d5e018bf2f12da4ef1d48f85#code) compares the recovered signer with the account; a sweep signed by another key reverts.
- A [relayed sweep](https://etherscan.io/tx/0x877e71b355e91a0ae46b35907c9f3de7798c427ab9c88ce4e2655b55c41d6a90) carrying the account's signature succeeded.
- The [account](https://etherscan.io/address/0x89b12f36b38dd7f5592b5a3cb2189a6471aa1600) holds 0 ETH and four unpriced tokens, among them 1 HEX.

## Reviewer notes

### Mechanism

The address is an EOA (nonce 38) whose code is an EIP-7702 delegation to unverified 0xeeec4230. From its runtime bytecode: three signed functions (0x001dd2d3 sends all ETH; 0x4138ea8c and 0x57b7d729 call a target with given data, then send all ETH or a token's whole balance) check deadline >= timestamp, that the salt is unused, a nonzero recipient, a 65-byte signature, then recover an eth_sign digest over a domain string, chain id, the running address and the arguments with ecrecover (all gas forwarded) and revert BadSig unless the result equals the running address; they then mark the salt used. Anyone may relay them. Three matching functions (0x081cc0fc, 0xc9eb130c, 0xe859c44c) require msg.sender == address(this). There is no ERC-1271, no stored key and no owner. As a delegation EIP-8151 still recovers the account. If the account took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop its transactions, so nothing could move what it holds.

### Checks

- Header facts: this address alone, at block 26,438,999; no other account delegates to its delegate.
- Ruled out: an ERC-1271 or second-key path: isValidSignature and owner() selectors are absent from the delegate, and an empty-data isValidSignature call reverts.
- Ruled out: a fixed gas amount: the recovery staticcall forwards all gas (PUSH1 1 GAS STATICCALL).
- Ruled out: other holdings from the explorer's token lists: WETH, WBTC, the two NFT collections and the ERC-1155 token all read 0 at the block.
- Ruled out: the family's other copy: its address is not in the dossier; it is its own row if in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-20: impact stays funds-locked at value.usd 0: the HEX it holds trades in the Uniswap V2 HEX/WETH pair 0x55d5c232 (checks mkt-t0, mkt-t1, mkt-weth); the lead's ruling on #3895 (#3895).
- 2026-12-24: copies 2 -> 1, every account on the delegate at block 26,438,999 (#3670).
