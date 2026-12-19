---
id: kyberswaplimitorder-52d35e8f-signed-shortcut-lost
format: 2
title: Kyber limit-order makers whose accounts take real code lose signed orders
status: confirmed
severity: INFORMATIONAL
justification: A maker loses only the signed order, and only by moving its account to real code; its tokens stay
  its own.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  name: KyberSwapLimitOrder
  code: verified
  code_url: https://etherscan.io/address/0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4#code
  copies: 2
  family: e0a7051589801111395296354ca46b91
  upgradeable: 'no'
  admin: '0xa3e78ab6f120c730d6f3939c0dc6dcd0e3da7278'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Tell makers that signed limit orders stop once their account takes real code; they can still cancel orders
  and swap on Kyber directly.
evidence_level: source
checks:
- id: exec-op
  source: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  file: KyberSwapLimitOrder.sol
  line: 93
  has: onlyOperator
  says: only an operator can execute a limit order
  for:
  - evidence-2
  - what
- id: exec-enabled
  source: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  file: KyberSwapLimitOrder.sol
  line: 96
  has: require(tradeEnabled);
  says: execution requires trading to be enabled
  for:
  - what
- id: recover
  source: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  file: KyberSwapLimitOrder.sol
  line: 148
  has: return ecrecover(prefixedHash, v, r, s) == user;
  says: the order's signer is recovered with ECDSA and must be the maker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pull
  source: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  file: KyberSwapLimitOrder.sol
  line: 180
  has: tradeInput.srcToken.safeTransferFrom(verifyParams.user, address(this), tradeInput.srcQty);
  says: a filled order pulls the maker's tokens from its own account by allowance
  for:
  - evidence-2
  - justification
  - what
- id: swap
  source: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  file: KyberSwapLimitOrder.sol
  line: 186
  has: uint256 destAmount = kyberNetworkProxy.tradeWithHint(
  says: the order is swapped through the Kyber network proxy
  for:
  - evidence-2
  - what
- id: cancel
  source: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  file: KyberSwapLimitOrder.sol
  lines:
  - 121
  - 124
  has: updateNonce(msg.sender, concatenatedTokenAddresses, nonce);
  says: a maker cancels its open orders by raising its own nonce with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: enabled
  call: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  fn: tradeEnabled()(bool)
  is: 'true'
  says: trading is enabled at the block
  for:
  - what
- id: proxy
  call: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  fn: kyberNetworkProxy()(address)
  is: '0x818e6fecd516ecc3849daf6845e3ec868087b755'
  says: orders swap through the Kyber network proxy 0x818e6fec...b755
  for:
  - what
- id: op-set
  call: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  fn: operators(address)(bool)
  args:
  - '0xd49e655d9d197495e849c94776ce08d4859f5a7a'
  is: 'true'
  says: the operator of the 2021 order, 0xd49e655d, is still an operator
  for:
  - evidence-3
  - what
- id: op-first
  call: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  fn: operators(address)(bool)
  args:
  - '0xfc3d1d4f585be8c34429109eee03ca347c6e9e29'
  is: 'true'
  says: the operator of the first order, 0xfc3d1d4f, is still an operator
  for:
  - notes
- id: admin
  call: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  fn: admin()(address)
  is: '0xa3e78ab6f120c730d6f3939c0dc6dcd0e3da7278'
  says: the admin who sets operators and trading is 0xa3e78ab6...7278
  for:
  - notes
- id: admin-eoa
  code: '0xa3e78ab6f120c730d6f3939c0dc6dcd0e3da7278'
  is: empty
  says: the admin is an account with no code
  for:
  - notes
- id: admin-nonce
  nonce: '0xa3e78ab6f120c730d6f3939c0dc6dcd0e3da7278'
  min: 254
  says: the admin key has sent at least 254 transactions
  for:
  - notes
- id: last-tx
  tx: '0x55e395cc6844d6e1eac4d0418c20caade7a1964c7e69524c43203a14d0dd69ad'
  to: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  ok: true
  says: an operator's order execution to this contract succeeded on 2021-04-05
  for:
  - evidence-3
  - what
- id: first-tx
  tx: '0xe930a570e23e69d8fdde5b51a1e9777636cac9342b40eca97fa010096a7dafb1'
  to: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  ok: true
  says: the first order execution found, sent by operator 0xfc3d1d4f in 2019
  for:
  - notes
- id: direct-swap
  selector: '0x818e6fecd516ecc3849daf6845e3ec868087b755'
  fn: tradeWithHint(address,uint256,address,address,uint256,uint256,address,bytes)
  says: the Kyber network proxy has a swap anyone can call for their own tokens
  for:
  - action
  - justification
  - what
- id: kyber-rate
  call: '0x818e6fecd516ecc3849daf6845e3ec868087b755'
  fn: getExpectedRate(address,address,uint256)(uint256,uint256)
  args:
  - '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  - '1000000000000000000'
  is:
  - '1796415993864952266330'
  - '1742523514049003698340'
  says: the Kyber proxy quotes a live ETH-to-DAI rate at the block
  for:
  - action
  - what
- id: no-1271
  bytecode: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: op-nonce
  nonce: '0xd49e655d9d197495e849c94776ce08d4859f5a7a'
  is: 92
  says: the 2021 filler (nonce 89 then) has sent 3 transactions since
  for:
  - what
- id: withdraw-tx
  tx: '0x147738a7992101a27143eeeed98a330df9e6edb36da549b1c106412d0afbb16f'
  to: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  ok: true
  says: 'a recent call: the admin''s withdrawToken (0x3ccdbb28) at block 26,355,078'
  for:
  - what
- id: withdraw-logs
  logs: '0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4'
  topic: '0x72cb8a894ddb372ceec3d2a7648d86f17d5a15caae0e986c53109b8a9a9385e6'
  from: 26355078
  to: 26355078
  count: 13
  says: 13 TokenWithdraw events in the block of the last call in the window
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-52d35e8f, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: Dormancy not stated: order fills were last found on 2021-04-05 (no recovery by this address in
    the dossier''s scan from block 12,177,887 to 24,700,000; filler 0xd49e655d has sent 3 transactions since), and
    the recent calls found are the admin''s withdrawToken sweeps (block 26,355,078). Fix: evidence-3 to ''The last
    order execution found, on 2021-04-05, by an operator still set at the block.'' and add to What happens: ''Order
    executions were last found in 2021; the recent calls found are the admin''s t (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KyberSwapLimitOrder: operators fill a maker''s ECDSA-signed limit order (signer = named maker);
    the maker keeps its tokens, cancels itself and can swap on Kyber directly, so PQ-19; dormant: fills last found
    2021, recent calls are admin sweeps. LOW -> INFORMATIONAL PQ-19, liveness. Refuter''s dormancy and what-2 fixes
    applied by the reader with its checks; resubmitted ACCEPTED.'
related: []
---

## What happens

Kyber's operator swaps a maker's tokens on the maker's ECDSA-signed limit order. A maker with real code no longer gets signed orders filled but keeps its tokens, cancels itself and can swap on Kyber directly. Fills were last found in 2021; recent calls found are the admin's token withdrawals.

## Evidence

- [verifySignature](https://etherscan.io/address/0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4#code) recovers the order's signer with ECDSA and requires it to be the maker named in the call.
- [executeLimitOrder](https://etherscan.io/address/0x52d35e8f0ffa18337b093aec3dfff40445d8f4f4#code) is for operators only and pulls the maker's tokens; invalidateOldOrders lets a maker cancel by its own call.
- The [last order execution found](https://etherscan.io/tx/0x55e395cc6844d6e1eac4d0418c20caade7a1964c7e69524c43203a14d0dd69ad), on 2021-04-05, by an operator still set at the block.

## Reviewer notes

### Mechanism

executeLimitOrder (lines 80-117) is onlyOperator and requires tradeEnabled (line 96). It hashes the order (maker, nonce, tokens, amount, destination, minimum rate, fee) and verifyTradeParams (166-177) checks the nonce prefix and the maker's nonce, then verifySignature (141-149) prefixes the hash and requires ecrecover to equal the maker named in the call (line 148). trade (179-207) pulls srcQty from the maker by transferFrom on the maker's own allowance (line 180), keeps the fee in this contract, updates the maker's nonce and swaps the rest through KyberNetworkProxy 0x818e6fec (set only in the constructor) to the order's destination. invalidateOldOrders (121-126) raises the caller's own nonce, cancelling its open orders with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so a maker that moves to real code can no longer have orders executed here; an EIP-7702 delegation still recovers. The maker's tokens never leave its account until an order fills, and it can swap them through the same Kyber proxy itself. At the block tradeEnabled is true, the admin 0xa3e78ab6 is an account with no code and nonce 254, and the operators 0xfc3d1d4f (first order, 2019) and 0xd49e655d (an order on 2021-04-05) are both still set.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for makers with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and verifySignature has no such branch.
- Ruled out: funds held for makers: the contract holds no priced value at the block, and orders pull tokens from the maker's own account only when they fill, so nothing of a maker's is locked by migrating.
- Ruled out: a stored signer to rotate: the recovered address is compared with the maker named in the call, not with a stored key; the operator check gates who submits, not whose signature counts.
- Ruled out: something that breaks with nobody migrating: ecrecover is Solidity's plain call that forwards all gas, and the family has no replays; no sender-gas-limits row is proposed.
- Ruled out: the other copy of this code, 0xfdb8bfda2783563b1c24373270d3f2fe6bc18be5 (about $11 in the study's data), has its own state and is left to the copies review.
- Ruled out: the 30 transactions in the 90 days before the block were not identified (event logs did not load through the gateway); the card does not claim the contract is dormant.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
