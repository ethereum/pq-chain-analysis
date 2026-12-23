---
id: roll100-b117e420-fixed-gas-recovery
format: 2
title: Roll100's fixed 3,000-gas proof check refunds every dice bet for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a literal in code that is not a proxy, and no function changes the proof check.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  name: Roll100
  code: verified
  code_url: https://etherscan.io/address/0xb117e420c331cdca76121a7c2d521d9c44931e10#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe297c44a16e4647cecc1a242dc39ce2958153201'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: From 0xe297...3201, pause bets with ownerPauseGame(true) and withdraw the 174,899,200 wei with withdrawFees;
  draws cannot be fixed.
evidence_level: source
checks:
- id: gas
  source: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  file: Roll100.sol
  line: 1166
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: every recovery calls the precompile with a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gasbc
  bytecode: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  has: 6001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - justification
- id: setproof
  source: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  file: Roll100.sol
  line: 1256
  has: oraclize_setProof(proofType_Ledger);
  says: the Ledger proof type is set in code; no function changes it
  for:
  - justification
- id: no-proxy
  storage: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: netname
  storage: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  slot: '0x2'
  is: '0x6574685f6d61696e6e6574000000000000000000000000000000000000000016'
  says: the network name the proof is checked against is eth_mainnet, so a proof can pass today
  for:
  - notes
- id: myconn
  storage: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector is 0x3dbd...fcf6
  for:
  - notes
- id: cb
  source: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  file: Roll100.sol
  line: 1319
  has: require(msg.sender == oraclize_cbAddress());
  says: only the Provable callback sender can settle a bet
  for:
  - what
- id: verify
  source: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  file: Roll100.sol
  line: 1329
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0) {
  says: the bet is played only when the proof passes
  for:
  - what
- id: refund
  source: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  file: Roll100.sol
  lines:
  - 1343
  - 1345
  has: player.transfer(value);
  says: a failed proof sends the stake back to the player
  for:
  - evidence-1
  - what
- id: betreq
  source: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  file: Roll100.sol
  line: 1306
  has: require(amount <= sub(allShares, lockedShares));
  says: a bet needs free bank shares to cover its payout
  for:
  - what
- id: shares
  call: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  fn: allShares()(uint256)
  is: 0
  says: no bank shares at the block
  for:
  - what
  - whose
- id: locked
  call: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  fn: lockedShares()(uint256)
  is: 0
  says: no bet is open at the block
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  is: '174899200'
  says: ETH held at the block
  for:
  - action
  - whose
- id: wfsrc
  source: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  file: Roll100.sol
  lines:
  - 1434
  - 1438
  has: owner.transfer(amount);
  says: withdrawFees sends the owner any amount above the bank shares
  for:
  - action
  - whose
- id: wf
  call: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  fn: withdrawFees(uint256)(bool)
  args:
  - '174899200'
  from: '0xe297c44a16e4647cecc1a242dc39ce2958153201'
  is: true
  says: a simulated withdrawFees of the whole balance from the owner returns true
  for:
  - action
  - whose
- id: pause
  call: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  fn: ownerPauseGame(bool)()
  args:
  - true
  from: '0xe297c44a16e4647cecc1a242dc39ce2958153201'
  is: ''
  says: the owner can pause bets
  for:
  - action
- id: owner
  call: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  fn: owner()(address)
  is: '0xe297c44a16e4647cecc1a242dc39ce2958153201'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0xe297c44a16e4647cecc1a242dc39ce2958153201'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0xe297c44a16e4647cecc1a242dc39ce2958153201'
  is: 7
  says: the owner has sent transactions
  for:
  - action
- id: cbtx
  tx: '0x3eb5e6684aa99931f65c64e3a2d4c2ca1ab5c2a724732f4ea309f98145d91720'
  to: '0xb117e420c331cdca76121a7c2d521d9c44931e10'
  ok: true
  says: a callback from Provable's sender 0x2658...2d51 at block 5,730,513 succeeded
  for:
  - evidence-2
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
- who: r-b117e420, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Roll100 (verified): verifySig ignores the precompile call''s success and compares the recovered
    word with the fixed Ledger key, so after EIP-8151 every proof fails and __callback refunds each stake unplayed;
    no proxy or setter touches the 3,000 gas (ownerSetGasLimit only sets the callback budget); dormant (the bank
    is unfunded; anyone can fund it). Re-rated MEDIUM to CRITICAL by the PQ-14 rule. Refuter agreed.'
related: []
---

## What happens

Roll100 settles dice bets on a Provable random number whose proof gives ecrecover a fixed 3,000 gas; under EIP-8151 every proof fails and each bet is refunded unplayed. No banker funds it now; Provable's two known senders, silent since early 2022, are unregistered; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xb117e420c331cdca76121a7c2d521d9c44931e10#code) calls address 1 with 3,000 gas; a failed proof sends the stake back.
- Provable's known sender answered a [bet](https://etherscan.io/tx/0x3eb5e6684aa99931f65c64e3a2d4c2ca1ab5c2a724732f4ea309f98145d91720) here in 2018.

## Reviewer notes

### Mechanism

playerBet (line 1300) needs bank shares to cover the bet (line 1306), locks them and sends a Provable random query. __callback (line 1318) requires the connector's cbAddress(), unlocks the shares and runs oraclize_randomDS_proofVerify__returnCode; verifySig recovers the Ledger session signatures with safer_ecrecover, whose assembly gives address 1 a literal 3,000 gas (line 1166). Under EIP-8151 that call fails, the recovered address does not match, the proof check returns 2, and the else branch (lines 1343-1345) marks the bet done and transfers the stake back. So no bet is ever played again. The proof type is set only in the constructor (line 1256); there is no proxy and no setter for the gas. At the block allShares is 0, so no bet can be placed until someone joins as banker (beBanker, 1 ETH); the 174,899,200 wei held is outside the bank shares, which withdrawFees lets the owner take. The game is dormant, not closed for good: anyone can fund the bank, and the connector's admin can register a callback sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path for the gas: no proxy, the gas is a literal in safer_ecrecover, and the proof type is set only in the constructor.
- Ruled out: A wrong verdict or locked stakes: a failed proof refunds the stake in the same callback (lines 1343-1345); no bet is open at the block (lockedShares is 0).
- Ruled out: Not-affected (proof can never pass): slot 2 holds eth_mainnet.
- Ruled out: Not-affected (path closed for good): anyone can fund the bank with beBanker, and the connector's admin can register a callback sender again, so the game is dormant.
- Ruled out: An owner withdrawal as a fix: withdrawFees moves the balance but no bet can be played again; it stays CRITICAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
