---
id: game-75eee2b5-fixed-gas-recovery
format: 2
title: Game's fixed ecrecover gas fails every proof, so no bet settles
status: candidate
severity: CRITICAL
justification: The 3,000 gas is a literal and the code is not a proxy; setOraclizeGasLimit sets only callback gas.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  name: Game
  code: verified
  code_url: https://etherscan.io/address/0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3fa0f66173f33a19191901b2801b7932978f594b'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Withdraw the 0.0000068 ETH with getFund; bets settle only if Provable answers again, and after EIP-8151
  each is refunded instead.
evidence_level: source
checks:
- id: notproxy
  code: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  is: contract
  says: the address runs its own code, not a proxy
  for:
  - justification
- id: myconn
  storage: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector is 0x3dbd...fcf6
  for:
  - what
- id: netname
  storage: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  slot: '0x2'
  is: '0x6574685f6d61696e6e6574000000000000000000000000000000000000000016'
  says: the network name the proof is checked against is eth_mainnet, so a proof can pass today
  for:
  - notes
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: cbtx
  tx: '0x26403f9d02900ea26395402d8716f958498167a8996bdebc9c11cf81fec69461'
  to: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  ok: true
  says: Provable's sender 0x0000...69ab answered a query here at block 7,359,711 (March 2019) and the callback succeeded
  for:
  - evidence-2
  - what
- id: cbthen
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x00004242712d0fa9e44533f7c836b2024bcb69ab'
  is: '0x00004242712d0fa9e44533f7c836b2024bcb69ab'
  at: 7359710
  says: that sender was registered then
  for:
  - evidence-2
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x00004242712d0fa9e44533f7c836b2024bcb69ab'
  is: '0x0000000000000000000000000000000000000000'
  says: that sender is not a registered callback address at the block
  for:
  - what
- id: n0
  nonce: '0x00004242712d0fa9e44533f7c836b2024bcb69ab'
  is: 22237
  says: that sender's transaction count at block 13,000,000
  at: 13000000
  for:
  - what
- id: n1
  nonce: '0x00004242712d0fa9e44533f7c836b2024bcb69ab'
  is: 22237
  says: that sender's transaction count at block 14,000,000
  at: 14000000
  for:
  - what
- id: n2
  nonce: '0x00004242712d0fa9e44533f7c836b2024bcb69ab'
  is: 22237
  says: that sender's transaction count at the block, unchanged
  for:
  - what
- id: gascall
  bytecode: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  has: 60006001610bb8f1
  says: the runtime code calls the ecrecover precompile with a constant 3,000 gas
  for:
  - justification
  - what
- id: src3000
  source: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  file: Game.sol
  line: 1230
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: safer_ecrecover gives the precompile 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: cbgate
  source: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  file: Game.sol
  line: 2405
  has: require((msg.sender == oraclize_cbAddress()));
  says: only the connector's registered callback sender can answer
  for:
  - notes
- id: refund
  source: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  file: Game.sol
  lines:
  - 2413
  - 2416
  has: sendEthWin(query.gamer, query.amount);
  says: a failed proof sends the bet's amount back to the player
  for:
  - action
  - evidence-1
  - what
- id: query
  source: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  file: Game.sol
  lines:
  - 2589
  - 2593
  has: queryId = oraclize_newRandomDSQuery(0, 4, callbackGas);
  says: each bet sends a Provable random query
  for:
  - what
- id: gaslimit
  source: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  file: Game.sol
  lines:
  - 2377
  - 2379
  has: callbackGas = gasLimit;
  says: setOraclizeGasLimit changes only the callback's gas budget
  for:
  - justification
- id: getfundsrc
  source: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  file: Game.sol
  lines:
  - 2393
  - 2395
  has: msg.sender.transfer(weiAmount);
  says: getFund sends the owner any amount
  for:
  - action
- id: getfundok
  call: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  data: '0x52c8df640000000000000000000000000000000000000000000000000000062e9d69909b'
  from: '0x3fa0f66173f33a19191901b2801b7932978f594b'
  is: 0x
  says: getFund of the whole balance succeeds for the owner
  for:
  - action
- id: owner
  call: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  fn: owner()(address)
  is: '0x3fa0f66173f33a19191901b2801b7932978f594b'
  says: the owner is 0x3fa0...594b
  for:
  - action
  - whose
- id: ownercode
  code: '0x3fa0f66173f33a19191901b2801b7932978f594b'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: benef
  call: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  fn: beneficiar()(address)
  is: '0x3fa0f66173f33a19191901b2801b7932978f594b'
  says: the fee beneficiary is the owner
  for:
  - whose
- id: benfund
  call: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  fn: beneficiarFund()(uint256)
  is: '1535190000000000000'
  says: 1.53519 ETH of fees is booked to the beneficiary, more than the balance
  for:
  - whose
- id: lq
  call: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  fn: ethLotteryQueryId()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no ETH lottery draw is pending
  for:
  - notes
- id: tq
  call: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  fn: tokensLotteryQueryId()(bytes32)
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no token lottery draw is pending
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  is: '6797279203483'
  says: the contract holds 0.000006797279203483 ETH
  for:
  - whose
- id: player0
  call: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  fn: players(uint256)(address)
  args:
  - '0'
  is: '0xCb046397Df7F029E29C5d901dD619DD711C32D3e'
  says: a recorded player, index 0
  for:
  - whose
- id: wp0
  call: '0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975'
  fn: waitingEthPrizes(address)(uint256)
  args:
  - '0xCb046397Df7F029E29C5d901dD619DD711C32D3e'
  is: '200000000000000000'
  says: that player is owed 0.2 ETH, far more than the balance
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-75eee2b5, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: a player (index 0 in `players`) is recorded owed 0.2 ETH in waitingEthPrizes, far more
    than the 0.0000068 ETH balance; ''the operator''s own'' is not established and should read mixed, as the sibling
    cards in this family now do (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Settled again after the reader''s edit actually landed (the first settle preceded it). Game (verified):
    the proof recovers with a fixed 3,000 gas, no update path; a failed proof refunds the bet, so after EIP-8151
    no bet settles; answered by the sixth Provable sender (dormant); getFund withdraws the balance for the owner.
    Whose is mixed: a recorded player is owed 0.2 ETH in waitingEthPrizes, more than the 0.0000068 ETH held (the
    refuter''s checks). Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate).'
related: []
---

## What happens

Game settles bets on Provable random numbers whose proof a 3,000-gas ecrecover checks; EIP-8151 fails every proof, and each bet is refunded instead. Provable's sender that answered it, silent since 2021, is not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x75eee2b5ffea02f1e14e6a1c40bd30ca94cff975#code) calls address 1 with 3,000 gas; a failed proof refunds the bet.
- Provable answered a [bet](https://etherscan.io/tx/0x26403f9d02900ea26395402d8716f958498167a8996bdebc9c11cf81fec69461) from 0x0000...69ab in March 2019.

## Reviewer notes

### Mechanism

placeBet takes the stake, pays fees and calls random() (lines 2589-2593), a Provable randomDS query through the connector in slot 1. __callback (line 2404) requires the connector's cbAddress(); for a bet it runs oraclize_randomDS_proofVerify__returnCode, whose verifySig recovers through safer_ecrecover with a literal 3,000 gas (line 1230). Under EIP-8151 that call fails, the proof check returns non-zero, and the callback refunds query.amount (lines 2413-2416) and marks the query ended. Lottery callbacks require the proof (lines 2452, 2487) and would revert; no lottery query is pending at the block. setOraclizeGasLimit (lines 2377-2379) sets only the callback gas. The network name in slot 2 is eth_mainnet. The answering sender 0x0000...69ab is unregistered and silent since block 13,000,000; the connector's admin can register one, so the game is dormant, not closed. The owner can withdraw with getFund (checked at the balance).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: not a proxy; setOraclizeGasLimit, setOraclizeGasPrice and the token setters do not touch the recovery's 3,000 gas.
- Ruled out: Not-affected (proof can never pass): slot 2 holds eth_mainnet.
- Ruled out: Not-affected (path closed for good): the connector's admin can register a callback sender again.
- Ruled out: An owner withdrawal as a fix: getFund moves the ETH but bets still cannot settle; it stays CRITICAL.

### Questions

- Are any bets still open (PlaceBet without a later Bet or refund)? Reader: compare Game's PlaceBet and Bet logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
