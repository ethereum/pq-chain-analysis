---
id: ibc-1bb668d3-sender-gas-limits
format: 2
title: Signed bridge messages sent with tight gas limits run out of gas under EIP-8151
status: candidate
severity: LOW
justification: Relayers leave less spare gas than three dearer recoveries need; they can raise their limits.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  name: Ibc
  code: verified
  code_url: https://etherscan.io/address/0x1bb668d33d367702adbe81346d57d5e5083fa346#code
  copies: 2
  family: 1745c7c0932c68650f985d50f9cd052c
  upgradeable: 'no'
  admin: '0x95d490789d043d32fd33aa058afe1c8772c61e48'
value:
  usd: 196
  whose: operator
  basis: held
activity:
  txs_90d: 2716
impact: liveness
action: Have relayer 0xea5f...2a16, and 0xaefa...8aad if it resumes, add at least 9,300 gas to receiveMessage and
  confirmMessageDelivery limits.
evidence_level: executed
checks:
- id: recv
  source: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  file: contracts/bridge/Ibc.sol
  line: 217
  has: checkSignatures(messageHash, signatures, config.minReceiptSignatures);
  says: receiveMessage checks the oracles' signatures before storing and delivering the message
  for:
  - what
- id: conf
  source: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  file: contracts/bridge/Ibc.sol
  line: 183
  has: checkSignatures(messageHash, signatures, config.minDeliverySignatures);
  says: confirmMessageDelivery checks the oracles' signatures before paying the relayer its fee
  for:
  - what
- id: recover
  source: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  file: contracts/bridge/Ibc.sol
  line: 284
  has: address recoveredSigner = ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(messageHash), signatures[i]);
  says: each signature is recovered in a loop
  for:
  - evidence-1
  - justification
  - what
- id: oracle
  source: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  file: contracts/bridge/Ibc.sol
  line: 287
  has: require(oraclePublicKeys[recoveredSigner], "Invalid signature");
  says: each recovered signer must be a registered oracle
  for:
  - evidence-1
  - what
- id: ecr
  source: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: recover is a plain ecrecover with no gas amount set in code
  for:
  - evidence-1
  - justification
  - what
- id: min3
  call: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  data: '0x79502c55'
  is: '0x00000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000c8000000000000000000000000000000000000000000000000000000000000001e'
  says: 'config(): three delivery and three receipt signatures are required'
  for:
  - evidence-1
  - justification
  - what
- id: s1-oracle
  call: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  fn: oraclePublicKeys(address)(bool)
  args:
  - '0xaefa82e4691a2279aca9f255926e1464536e8aad'
  is: false
  says: relayer 0xaefa...8aad is not an oracle, so the recovered oracles stay cold
  for:
  - justification
- id: s2-oracle
  call: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  fn: oraclePublicKeys(address)(bool)
  args:
  - '0xea5f9d3d4fcf402f5554af5666d8ca504b102a16'
  is: false
  says: relayer 0xea5f...2a16 is not an oracle, so the recovered oracles stay cold
  for:
  - justification
- id: s1-code
  code: '0xaefa82e4691a2279aca9f255926e1464536e8aad'
  is: empty
  says: relayer 0xaefa...8aad is an account without code that sets its own gas limit
  for:
  - action
- id: s2-code
  code: '0xea5f9d3d4fcf402f5554af5666d8ca504b102a16'
  is: empty
  says: relayer 0xea5f...2a16 is an account without code that sets its own gas limit
  for:
  - action
- id: tx1
  tx: '0x79cdcdaa7439dc222eeed12ef54f6ccf517e0135c15ad80413eb1f663354ddfc'
  to: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  ok: true
  says: a receiveMessage from 0xaefa...8aad succeeded at block 26,428,410
  for:
  - action
  - evidence-2
  - what
- id: tx2
  tx: '0xc181a182e52387d9fcf2c9446880531c46994acc1fa946f03fd649dfff2cde7c'
  to: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  ok: true
  says: a receiveMessage from 0xea5f...2a16 succeeded at block 26,432,798
  for:
  - action
  - evidence-3
  - what
- id: r1-ok
  replay: '0x79cdcdaa7439dc222eeed12ef54f6ccf517e0135c15ad80413eb1f663354ddfc'
  run: today
  ok: true
  says: replayed today it reproduces its receipt (340,354 gas)
  for:
  - evidence-2
  - justification
  - what
- id: r1-fail
  replay: '0x79cdcdaa7439dc222eeed12ef54f6ccf517e0135c15ad80413eb1f663354ddfc'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 345,645 limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r2-ok
  replay: '0xc181a182e52387d9fcf2c9446880531c46994acc1fa946f03fd649dfff2cde7c'
  run: today
  ok: true
  says: replayed today it reproduces its receipt (323,230 gas)
  for:
  - evidence-3
  - what
- id: r2-fail
  replay: '0xc181a182e52387d9fcf2c9446880531c46994acc1fa946f03fd649dfff2cde7c'
  run: eip8151
  ok: false
  says: under EIP-8151 it runs out of gas at its 328,385 limit
  for:
  - action
  - evidence-3
  - justification
  - what
- id: fee-in
  source: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  file: contracts/bridge/Ibc.sol
  line: 153
  has: 'fee: msg.value'
  says: the ETH comes in as the message sender's fee
  for:
  - whose
- id: fee-out
  source: '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  file: contracts/bridge/Ibc.sol
  line: 194
  has: feeReceiver.transfer(feeAmount);
  says: and leaves only to the relayer confirming delivery
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1bb668d33d367702adbe81346d57d5e5083fa346'
  is: 108400000000000000
  says: 0.1084 ETH at this address
  for:
  - whose
- id: s1-idle
  nonce: '0xaefa82e4691a2279aca9f255926e1464536e8aad'
  is: 3211
  says: relayer 0xaefa's count at the block
  for:
  - action
- id: s1-idle-later
  nonce: '0xaefa82e4691a2279aca9f255926e1464536e8aad'
  is: 3211
  at: 26538999
  says: 'unchanged 100,000 blocks later: 0xaefa sent nothing since'
  for:
  - action
- id: s2-active
  nonce: '0xea5f9d3d4fcf402f5554af5666d8ca504b102a16'
  min: 11838
  at: 26538999
  says: 0xea5f kept relaying (11,541 at the block)
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1bb668d3, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the limits are per-message simulations with no margin (they track each message''s gas,
    including confirmMessageDelivery''s refund-free need), so a post-activation estimate already includes the dearer
    recoveries. Fix: ''Relayers set each limit from a gas estimate with almost no margin, so messages estimated
    before EIP-8151 goes live and mined after it run out of gas.''; action: 0xaefa...8aad sent nothing between blocks
    26,438,999 and 26,538,999 (nonce 3,211 at both); 0xea5f...2a16 does all cu (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Ibc bridge: receiveMessage and confirmMessageDelivery recover three oracle signatures (cold, +9,300)
    with no fixed gas; 2,357 of 2,358 signed transactions from the two relayers tight (author), margins 162-1,372
    re-bisected by the refuter. LOW PQ-18, liveness, candidate. Refuter''s what-2 wording, action (0xea5f active;
    0xaefa idle since the block, still named) and whose (operator: relayer fees the code holds) applied by the reader
    with its checks; resubmitted ACCEPTED.'
related: []
---

## What happens

This bridge accepts an incoming message, or pays a relayer for a delivery, only when three registered oracles sign it; ecrecover gets no fixed gas amount. Relayers set each limit to that message's gas need with almost no margin, so messages priced before EIP-8151 and mined after run out of gas.

## Evidence

- [checkSignatures](https://etherscan.io/address/0x1bb668d33d367702adbe81346d57d5e5083fa346#code) recovers three oracle signatures with ecrecover; the code sets no gas amount.
- [This receiveMessage](https://etherscan.io/tx/0x79cdcdaa7439dc222eeed12ef54f6ccf517e0135c15ad80413eb1f663354ddfc) succeeds today and runs out of gas under EIP-8151 at its relayer's limit of 345,645.
- [Another](https://etherscan.io/tx/0xc181a182e52387d9fcf2c9446880531c46994acc1fa946f03fd649dfff2cde7c), from the second relayer, runs out of gas under EIP-8151 at its limit of 328,385.

## Reviewer notes

### Mechanism

receiveMessage (Ibc.sol 199-258) and confirmMessageDelivery (160-197) call checkSignatures (271-312), which recovers signatures with OpenZeppelin ECDSA.recover (284; a plain ecrecover, ECDSA.sol 148, given all but 1/64 of the gas) and requires each to be a registered oracle (287) until minReceiptSignatures or minDeliverySignatures, both 3 at the block (config()), are reached. The oracles are only read from a mapping, and neither relayer is an oracle, so each of the three recovered accounts is cold under EIP-8151: 3 x 3,100 = 9,300 more gas per transaction. Both relayers have no code and call this address directly. Margins by eth_call bisect at the block before (same sender, calldata, value 0): 0x79cd...dfc (block 26,428,410, 2026-11-16) least 345,321, a limit 324 above it; 0xc181...e7c (block 26,432,798, 2026-11-17) least 328,197, a limit 188 above it; confirmMessageDelivery 0xbf7e...db6 least 118,705, a limit 1,409 above it (gas used 94,116 is after the refund for the deleted message).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: how many are tight (blocks 25,791,000-26,438,999, MessageProcessed and MessageDelivered logs in 2,000-block windows, each transaction's limit and receipt): 2,358 signed transactions, all sent to this address by 0xaefa...8aad (2,298) or 0xea5f...2a16 (60). receiveMessage: 2,035; 2,033 have a limit less than 9,300 above the gas they used, so less than 9,300 above the least that passes; of the other two, 0x854c3119 fails by eth_call 9,300 below its limit and 0xac666283 passes there. confirmMessageDelivery: 323, in five (limit, gas used) pairs from 120,079/94,088 to 120,127/94,126; nine (at least one of each pair, both relayers) fail by eth_call 9,300 below their limits. So 2,357 of 2,358 are tight: 2,034 of 2,035 receiveMessage and the 323 confirmMessageDelivery, 314 of these judged by their probed pair. Last found: 0x9da7a928 (block 26,438,007, 2026-11-17).
- Ruled out: a fixed gas amount: ECDSA.sol 148 is a plain ecrecover; the replays end out of gas at the transaction's own limit.
- Ruled out: a delivery that succeeds while processMessage fails: both replays run out of gas as a whole; every bisect point below the least that passes failed.
- Ruled out: a bundled step checking the same signer: both cited transactions call receiveMessage here directly.
- Ruled out: the oracles' migration notice is the separate card ibc-1bb668d3-rotate-signer-before-migrating; not folded here.
- Ruled out: copies: the study counts 2 addresses on this code; this one holds the family's value.

### Questions

- No eip8151_more_gas replay exists for 0x79cdcdaa...dfc or 0xc181a182...e7c: do they succeed under EIP-8151 with 300,000 more gas? That more gas fixes it rests on the code fixing no gas amount to the recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
