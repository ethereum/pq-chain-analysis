---
id: lottery-e7fe07e4-fixed-gas-recovery
format: 2
title: Lottery's fixed 3,000-gas proof check stops every future draw for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a literal in code that is not a proxy, and no function changes the proof check.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  name: Lottery
  project: yht-community
  code: verified
  code_url: https://etherscan.io/address/0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1fa7966a0b673c2c6580c12ec605726fc5d982f2'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Tell players not to bet: after EIP-8151 no draw pays and no function returns a bet; withdrawFee reverts
  at the block.'
evidence_level: source
checks:
- id: project
  source: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  file: Lottery.sol
  line: 3
  has: Copyright YHT Community.
  says: the contract's own header names YHT Community as its copyright holder
  for: [notes, project]
- id: gas
  source: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  file: Lottery.sol
  line: 1182
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: every recovery calls the precompile with a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gasbc
  bytecode: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  has: 6001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - justification
- id: setproof
  source: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  file: Lottery.sol
  line: 1529
  has: oraclize_setProof(proofType_Ledger);
  says: the Ledger proof type is set in code; no function changes it
  for:
  - justification
- id: no-proxy
  storage: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: netname
  storage: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  slot: '0x2'
  is: '0x6574685f6d61696e6e6574000000000000000000000000000000000000000016'
  says: the network name the proof is checked against is eth_mainnet, so a proof can pass today
  for:
  - notes
- id: myconn
  storage: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector is 0x3dbd...fcf6
  for:
  - notes
- id: cb
  source: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  file: Lottery.sol
  line: 1475
  has: require(msg.sender == oraclize_cbAddress());
  says: only the Provable callback sender can deliver a draw
  for:
  - what
- id: verify
  source: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  file: Lottery.sol
  line: 1722
  has: oraclize_randomDS_proofVerify__returnCode(callbackId, result, proof) != 0
  says: a failed proof skips the draw
  for:
  - action
  - evidence-1
  - what
- id: retry
  source: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  file: Lottery.sol
  lines:
  - 1726
  - 1734
  has: queryRandom();
  says: a failed proof only queries again, then postpones to the next cycle
  for:
  - action
  - evidence-1
  - what
- id: winsrc
  source: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  file: Lottery.sol
  line: 1828
  has: YHT.transferExtraEarnings.value(win)(winner);
  says: the pool is paid only in luckyWin, after a passing proof
  for:
  - action
  - what
- id: betfb
  source: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  file: Lottery.sol
  line: 1853
  has: function() isActivated isHuman isBetValueLimits(msg.value) public payable {
  says: any account without code can bet by sending ETH
  for:
  - action
- id: yht
  call: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  fn: YHT()(address)
  is: '0x2d04c7051112c47ee74a41c723f791b499aa6b1a'
  says: the game is activated
  for:
  - notes
- id: betamt
  call: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  fn: betAmount_()(uint256)
  is: 1
  says: no bet is open in the current cycle (1 is the empty value)
  for:
  - notes
- id: init
  call: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  fn: initAmount_()(uint256)
  is: '2442824007957181'
  says: the pool carried into the next cycle is 2,442,824,007,957,181 wei
  for:
  - whose
- id: initsrc
  source: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  file: Lottery.sol
  line: 1441
  has: prize pool initial amount, from 15% of previous cycle
  says: initAmount_ is the players' prize pool carried over
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  is: '33416067584355'
  says: ETH held at the block, below the pool
  for:
  - whose
- id: wfsrc
  source: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  file: Lottery.sol
  lines:
  - 2048
  - 2052
  has: address(this).balance.sub(amount).sub(remain);
  says: withdrawFee leaves the pool and a reserve in the contract
  for:
  - whose
- id: wfx
  call: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  fn: withdrawFee()()
  from: '0x1fa7966a0b673c2c6580c12ec605726fc5d982f2'
  reverts: true
  says: withdrawFee from the owner reverts at the block
  for:
  - action
- id: owner
  call: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  fn: owner()(address)
  is: '0x1fa7966a0b673c2c6580c12ec605726fc5d982f2'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0x1fa7966a0b673c2c6580c12ec605726fc5d982f2'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x1fa7966a0b673c2c6580c12ec605726fc5d982f2'
  is: 7
  says: the owner has sent transactions
  for:
  - action
- id: cbtx
  tx: '0x058f1b29187164963dd181431193029e8d5bfbea304688ce8ec394d71a8f0367'
  to: '0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8'
  ok: true
  says: a callback from Provable's sender 0x0000...69ab at block 6,279,110 succeeded
  for:
  - evidence-2
  - what
- id: s6unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x00004242712d0fa9e44533f7c836b2024bcb69ab'
  is: '0x0000000000000000000000000000000000000000'
  says: that sender is not registered at the block
  for:
  - what
- id: s6n
  nonce: '0x00004242712d0fa9e44533f7c836b2024bcb69ab'
  is: 22237
  says: its transaction count at the block
  for:
  - what
- id: s6n13m
  nonce: '0x00004242712d0fa9e44533f7c836b2024bcb69ab'
  is: 22237
  at: 13000000
  says: the same at block 13,000,000
  for:
  - what
- id: s6n14m
  nonce: '0x00004242712d0fa9e44533f7c836b2024bcb69ab'
  is: 22237
  at: 14000000
  says: 'the same at block 14,000,000: silent since 2021'
  for:
  - what
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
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
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-e7fe07e4, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: ''funds-locked'' misattributes a pre-existing, unrelated condition to EIP-8151. withdrawFee
    already reverts today (wfx) purely because the recorded pool exceeds the actual balance (a SafeMath underflow
    with no ecrecover call); no bet is even open right now (betamt). EIP-8151''s actual, caused effect is liveness:
    every future cycle''s draw dies for good because the only payout path (luckyWin) is proof-gated. impact should
    read ''liveness'', not ''funds-locked'' (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Lottery (verified, YHT-based): every draw''s proof recovers with a fixed 3,000 gas, no update
    path, so after EIP-8151 no draw can pay a winner and future cycles die for good (liveness; no bet is open now,
    and withdrawFee already reverts today from a recorded-pool underflow, independent of the change); answered by
    the sixth Provable sender (dormant). Re-rated MEDIUM to CRITICAL by the PQ-14 rule. The refuter''s objection
    (impact liveness, not funds-locked) was applied by the reader.'
- who: "parithosh:01a257b2-4e96, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Lottery.sol:3 names YHT Community; 1182 fixes recovery gas, 1718-1738 retries instead of drawing on proof failure, and pinned reads confirm activation and the failed fee withdrawal."
  claims: "9b1215a9eea97abb6b85152e4e0271f78f5aa7726bd1efefc1604fbcd1d7b9ac"
- who: "casparschwa:T-01a25d1e-2567-76fe-9250-6f5f49b6f7cb, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: yht-community: Lottery.sol:3 reads \"Copyright YHT Community.\"; all 38 checks and the header facts hold on the node"
  claims: "e3d0e35eaa6907a1a2fe0d4b86206133bdcc1cc13996f5b0a6dfda3ebbacb0b3"
related: []
---

## What happens

Lottery pays a cycle's pool to a winner drawn from a Provable random number whose proof gives ecrecover a fixed 3,000 gas; under EIP-8151 every proof fails. Provable's two known senders and 0x0000...69ab, which answered it, are silent since early 2022 and unregistered; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xe7fe07e428a1fa4cdebacd6f5df8dd053966c4a8#code) calls address 1 with 3,000 gas; a failed proof only queries again.
- Provable's sender 0x0000...69ab answered a [query](https://etherscan.io/tx/0x058f1b29187164963dd181431193029e8d5bfbea304688ce8ec394d71a8f0367) here in 2018.

## Reviewer notes

### Mechanism

Anyone sends a bet (fallback, line 1853, or betWithReferrer); bet() adds it to betAmount_ and check() schedules Provable queries. __callback (line 1675, onlyOraclize at line 1475) hands the random answer to queryRandomCallback, which runs oraclize_randomDS_proofVerify__returnCode (line 1722); verifySig recovers the Ledger session signatures with safer_ecrecover, giving address 1 a literal 3,000 gas (line 1182). Under EIP-8151 that recovery fails, the proof fails, and the contract queries again up to three times, then postpones to the next cycle (lines 1726-1734): luckyWin, the only path that pays the pool (line 1828), is never reached. The proof type is set once in activate (line 1529); no proxy, no gas setter. Besides luckyWin, ETH leaves only by a referrer's cut (checkReferrerEarnings, called by the YHT token) and withdrawFee, which keeps the pool plus a reserve (lines 2048-2052) and reverts at the block because the 33,416,067,584,355 wei held is below initAmount_ (2,442,824,007,957,181 wei). No bet is open (betAmount_ is 1, the empty value). The path is dormant, not closed: anyone can bet or deposit, and the connector's admin can register a callback sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Team attribution: Lottery.sol:3 names YHT Community as the contract's copyright holder.
- Ruled out: An update path for the gas: no proxy, the gas is a literal in safer_ecrecover, and the proof type is set only in activate, which runs once.
- Ruled out: Not-affected (proof can never pass): slot 2 holds eth_mainnet.
- Ruled out: Not-affected (path closed for good): anyone can bet or deposit, and the connector's admin can register a callback sender again, so the game is dormant.
- Ruled out: An owner withdrawal as a fix: withdrawFee keeps the pool and reverts at the block's balance; draws stay dead either way.
- Ruled out: Open bets at the block: betAmount_ is 1, the contract's empty value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
