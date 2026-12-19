---
id: dice-67df3e46-fixed-gas-recovery
format: 2
title: Dice checks its Provable random proof with a fixed 3,000-gas ecrecover
status: confirmed
severity: CRITICAL
justification: The recovery gas is a constant in code with no setter or upgrade, so once EIP-8151 is live no proof
  can pass.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67df3e4661ab79ec8570aa7af86d5bc4de687490'
  name: Dice
  code: verified
  code_url: https://etherscan.io/address/0x67df3e4661ab79ec8570aa7af86d5bc4de687490#code
  copies: 2
  family: 80807afc28e6e3b906526197a747b9b2
  upgradeable: 'no'
  admin: '0x2945513e52ddb4c807817719ab4a4048a6149aaa'
value:
  usd: 100
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: From the owner account, call stopContract() so no new bets are taken, and move players to a game whose proof
  check forwards enough gas.
evidence_level: source
checks:
- id: gas
  source: '0x67df3e4661ab79ec8570aa7af86d5bc4de687490'
  file: Dice.sol
  line: 1006
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: every recovery calls the precompile with a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gasbc
  bytecode: '0x67df3e4661ab79ec8570aa7af86d5bc4de687490'
  has: 60208160808360006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas, 128 bytes in, 32 out
  for:
  - evidence-1
  - justification
- id: key
  source: '0x67df3e4661ab79ec8570aa7af86d5bc4de687490'
  file: Dice.sol
  line: 879
  has: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
  says: the Ledger proof is checked through verifySig, which uses that recovery
  for:
  - what
- id: query
  source: '0x67df3e4661ab79ec8570aa7af86d5bc4de687490'
  file: Dice.sol
  line: 1268
  has: oraclize_newRandomDSQuery(0, 2, oraclizeCallbackGasLimit)
  says: a matched bet asks Provable for a random number with a Ledger proof
  for:
  - what
- id: fail
  source: '0x67df3e4661ab79ec8570aa7af86d5bc4de687490'
  file: Dice.sol
  lines:
  - 1339
  - 1341
  has: cancelBet(betid,false,BET_STATE_CANCEL_BY_ORACLIZE_ERROR_RANDOM_NUMBER);
  says: a proof that fails cancels the bet instead of paying a winner
  for:
  - evidence-2
  - what
- id: refund
  source: '0x67df3e4661ab79ec8570aa7af86d5bc4de687490'
  file: Dice.sol
  line: 1486
  has: '- bets[betid].oraclizeFee / 2;'
  says: each player of a cancelled bet gets the stake back less half the oracle fee
  for:
  - what
- id: gaslim
  source: '0x67df3e4661ab79ec8570aa7af86d5bc4de687490'
  file: Dice.sol
  line: 1156
  has: oraclizeCallbackGasLimit = newgaslimit;
  says: the owner's gas setter changes only the callback gas, not the recovery's
  for:
  - justification
- id: running
  call: '0x67df3e4661ab79ec8570aa7af86d5bc4de687490'
  fn: isStopped()(bool)
  is: 'false'
  says: 'the game is not stopped at the block: bet() is open'
  for:
  - notes
- id: pending
  call: '0x67df3e4661ab79ec8570aa7af86d5bc4de687490'
  fn: getBetWaitEndEther()(uint256)
  is: '0'
  says: no bet is pending at the block
  for:
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x67df3e4661ab79ec8570aa7af86d5bc4de687490'
  is: '55599999999999990'
  says: ETH held at the block
  for:
  - whose
- id: profit
  source: '0x67df3e4661ab79ec8570aa7af86d5bc4de687490'
  file: Dice.sol
  line: 1181
  has: owner.transfer(this.balance - getBetWaitEndEther());
  says: everything above pending bets is the owner's profit
  for:
  - whose
- id: owner
  call: '0x67df3e4661ab79ec8570aa7af86d5bc4de687490'
  fn: owner()(address)
  is: '0x2945513e52ddb4c807817719ab4a4048a6149aaa'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0x2945513e52ddb4c807817719ab4a4048a6149aaa'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x2945513e52ddb4c807817719ab4a4048a6149aaa'
  is: 17
  says: the owner has sent transactions
  for:
  - action
- id: stopok
  call: '0x67df3e4661ab79ec8570aa7af86d5bc4de687490'
  fn: stopContract()()
  from: '0x2945513e52ddb4c807817719ab4a4048a6149aaa'
  is: 0x
  says: the owner can stop the game
  for:
  - action
- id: stopfail
  call: '0x67df3e4661ab79ec8570aa7af86d5bc4de687490'
  fn: stopContract()()
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a plain address cannot
  for:
  - action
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
- who: r-67df3e46, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Dice: the random-number proof recovers with a fixed 3,000 gas, no setter or upgrade, so under
    EIP-8151 every matched bet is cancelled and refunded less the oracle fee; Provable dormant; the game is open;
    the 0.0556 ETH is the owner''s profit, which the owner withdraws. Re-rated MEDIUM to CRITICAL by the PQ-14 rule.
    Refuter agreed.'
related: []
---

## What happens

Matched bets wait for a Provable random number; its Ledger proof uses a fixed 3,000-gas ecrecover. Under EIP-8151 the proof fails: bets are refunded less the oracle fee, never won. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x67df3e4661ab79ec8570aa7af86d5bc4de687490#code) calls the precompile with call(3000, 1, ...).
- [__callback](https://etherscan.io/address/0x67df3e4661ab79ec8570aa7af86d5bc4de687490#code) cancels the bet when the proof check returns non-zero.

## Reviewer notes

### Mechanism

bet() (open: isStopped is false) pairs two players; doBet then calls oraclize_newRandomDSQuery (line 1268). __callback (line 1324) requires the registered Provable sender, then oraclize_randomDS_proofVerify__returnCode (line 894) runs the Ledger proof, whose session-key and Ledger-key steps call verifySig (lines 821-847), which recovers with safer_ecrecover: call(3000, 1, ...) at line 1006. Under EIP-8151 the recovery costs more than 3,000 gas, the call fails, the signer never matches, the return code is 2 and the bet is cancelled (lines 1339-1341): each player gets the stake less half the oracle fee through send (line 1486). The contract is not a proxy and no function changes the 3,000; setOraclizeCallbackGasLimit only sets the callback gas. No bet is pending at the block and the 0.0556 ETH is the owner's profit, which getProfit sends to the owner. The path is dormant, not closed for good: the connector's admin can register a callback sender.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: LOW (an update path exists): no owner function changes the recovery gas or the random source; the only gas setter is the callback gas limit.
- Ruled out: not-affected (closed for good): the game is not stopped and the Provable connector's admin, an account with no code, can register a callback sender again.
- Ruled out: A fault that pays the wrong player: a failed recovery leaves no match, so the proof fails and the bet is refunded, never settled.
- Ruled out: The fixed Ledger key: checked only inside this recovery, so its own row is covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
