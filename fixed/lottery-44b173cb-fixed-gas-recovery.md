---
id: lottery-44b173cb-fixed-gas-recovery
format: 2
title: The lottery's fixed 3,000-gas recovery stops every draw for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas given to the proof's signature check is fixed in code, with no proxy and no setting
  that skips the proof.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  name: lottery
  code: verified
  code_url: https://etherscan.io/address/0x44b173cbdfc9946963d871c3f8b680d6a7085e2c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa161cf71682a3fe6bde042695af12cc0c0e5dcc7'
value:
  usd: 914
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Take the balance with kill before EIP-8151, and draw on new code that gives the recovery all gas; keep ticket
  sales closed.
evidence_level: source
checks:
- id: gas
  source: '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  file: lottery.sol
  line: 1176
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  file: lottery.sol
  line: 1015
  has: if (address(keccak256(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: skip
  source: '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  file: lottery.sol
  line: 1686
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) == 0) {
  says: the callback sets a draw only when the Ledger proof passes
  for:
  - evidence-2
  - justification
  - what
- id: draw
  source: '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  file: lottery.sol
  line: 1696
  has: games[gameNumber].winningNumbers = generateRandom(games[gameNumber].hashString, numbersCount, numbersCountMax);
  says: a passed proof sets the winning numbers
  for:
  - evidence-2
  - what
- id: fail
  source: '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  file: lottery.sol
  line: 1705
  has: emit LogEndGameFail(false);
  says: a failed proof only logs a failure
  for:
  - evidence-2
  - what
- id: drawer
  source: '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  file: lottery.sol
  line: 1338
  has: require(msg.sender == drawerAddress || msg.sender == owner, "sender is not drawerAddress");
  says: the drawer or the owner runs draws and payouts
  for:
  - action
  - what
- id: closesale
  source: '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  file: lottery.sol
  line: 1475
  has: gameStatus = false;
  says: endGame closes ticket sales before the draw
  for:
  - what
- id: opensale
  source: '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  file: lottery.sol
  line: 1468
  has: gameStatus = true;
  says: startGame opens sales for a new game
  for:
  - what
- id: pay
  source: '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  file: lottery.sol
  line: 1803
  has: games[gameNumber].tickets[_winnerIndex[i]].player.transfer(_winReward[i]);
  says: the drawer pays the amounts it chooses to ticket holders
  for:
  - action
- id: kill
  source: '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  file: lottery.sol
  line: 1451
  has: selfdestruct(owner);
  says: the owner can destroy the contract and take the balance
  for:
  - action
  - whose
- id: status
  call: '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  fn: gameStatus()(bool)
  is: false
  says: ticket sales are closed at the block
  for:
  - what
- id: carry
  call: '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  fn: getGameDrawInfos()(uint256)
  is: '394560000000000000'
  says: the jackpot carried over from earlier ticket sales is 0.39456 ETH
  for:
  - action
  - whose
- id: owner
  call: '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  fn: owner()(address)
  is: '0xa161cf71682a3fe6bde042695af12cc0c0e5dcc7'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0xa161cf71682a3fe6bde042695af12cc0c0e5dcc7'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0xa161cf71682a3fe6bde042695af12cc0c0e5dcc7'
  is: 141
  says: the owner has sent transactions
  for:
  - action
- id: draweraddr
  call: '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  fn: drawerAddress()(address)
  is: '0xd36c57086c9fc2d06c3009207f0d4d818cac4f63'
  says: the drawer
  for:
  - what
- id: drawercode
  code: '0xd36c57086c9fc2d06c3009207f0d4d818cac4f63'
  is: empty
  says: the drawer is an account with no code
  for:
  - what
- id: drawernonce
  nonce: '0xd36c57086c9fc2d06c3009207f0d4d818cac4f63'
  is: 118
  says: the drawer has sent transactions
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  is: '506518602332364200'
  says: ETH held at the block
  for:
  - whose
- id: no-proxy
  storage: '0x44b173cbdfc9946963d871c3f8b680d6a7085e2c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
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
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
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
- who: r-44b173cb, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: sendRewardToPlayers cannot pay the 0.39 ETH: game 37 has no tickets and the call reverts;
    the action should say kill (or a new game) is the only way out; whose: the 0.39 ETH is a carried prize pool
    no ticket holder can claim at the block; with kill to the owner it is the operator''s money (the card was edited
    after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Lottery: the draw callback gives ecrecover a fixed 3,000 gas, no update path, so no draw passes
    under EIP-8151; Provable dormant (senders silent since early 2022, unregistered); ticket sales closed (the drawer
    can reopen); the 0.5065 ETH, 0.39 of it a carried jackpot with no ticket holder, goes to the owner only with
    kill: whose operator. Re-rated MEDIUM to CRITICAL by the PQ-14 rule. The refuter''s objections (sendRewardToPlayers
    cannot pay it; whose operator) were applied by the reader.'
related: []
---

## What happens

Its draw callback gives ecrecover a fixed 3,000 gas; under EIP-8151 no draw passes its proof, so no winning numbers are set. Ticket sales are closed; the drawer can reopen them. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x44b173cbdfc9946963d871c3f8b680d6a7085e2c#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x44b173cbdfc9946963d871c3f8b680d6a7085e2c#code) sets winning numbers only when the Ledger proof passes; otherwise it logs a failure.

## Reviewer notes

### Mechanism

endGame (drawer or owner) closes sales and sends a Provable random query. __callback checks the Provable sender, then oraclize_randomDS_proofVerify__returnCode; verifySig compares the recovered address with the Ledger key, recovering through safer_ecrecover, call(3000, 1, ...), a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, no proof verifies, and the callback only emits LogEndGameFail, so no game gets winning numbers. Prizes are paid by the drawer with sendRewardToPlayers, amounts it chooses, and the owner can take the whole balance with kill, so the ETH is not locked. At the block gameStatus is false (game 37 drawn, sales closed); startGame reopens sales. The balance (0.5065 ETH) includes a carried-over jackpot of 0.39456 ETH from earlier ticket sales.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: the contract is no proxy, the gas is a literal in safer_ecrecover, and no setter changes the proof type.
- Ruled out: locked funds: the owner (an account with no code that has sent transactions) can take the balance with kill; the drawer can pay winners directly.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
