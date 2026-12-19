---
id: dice-895b5685-fixed-gas-recovery
format: 2
title: Dice checks its Provable random proof with a fixed 3,000-gas ecrecover
status: candidate
severity: CRITICAL
justification: The recovery gas is a constant in code with no setter or upgrade, so once EIP-8151 is live no proof
  can pass.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x895b56859690a859d201e5f716bf5f209c4dd9a9'
  name: Dice
  code: verified
  code_url: https://etherscan.io/address/0x895b56859690a859d201e5f716bf5f209c4dd9a9#code
  copies: 2
  family: 80807afc28e6e3b906526197a747b9b2
  upgradeable: 'no'
  admin: '0xb3d683e98615dc1d141d53b16979e79a49334564'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: null
evidence_level: source
checks:
- id: gas
  source: '0x895b56859690a859d201e5f716bf5f209c4dd9a9'
  file: Dice.sol
  line: 1006
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: every recovery calls the precompile with a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gasbc
  bytecode: '0x895b56859690a859d201e5f716bf5f209c4dd9a9'
  has: 60208160808360006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas, 128 bytes in, 32 out
  for:
  - evidence-1
  - justification
- id: key
  source: '0x895b56859690a859d201e5f716bf5f209c4dd9a9'
  file: Dice.sol
  line: 879
  has: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
  says: the Ledger proof is checked through verifySig, which uses that recovery
  for:
  - what
- id: query
  source: '0x895b56859690a859d201e5f716bf5f209c4dd9a9'
  file: Dice.sol
  line: 1268
  has: oraclize_newRandomDSQuery(0, 2, oraclizeCallbackGasLimit)
  says: a matched bet asks Provable for a random number with a Ledger proof
  for:
  - what
- id: fail
  source: '0x895b56859690a859d201e5f716bf5f209c4dd9a9'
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
  source: '0x895b56859690a859d201e5f716bf5f209c4dd9a9'
  file: Dice.sol
  line: 1486
  has: '- bets[betid].oraclizeFee / 2;'
  says: each player of a cancelled bet gets the stake back less half the oracle fee
  for:
  - what
- id: gaslim
  source: '0x895b56859690a859d201e5f716bf5f209c4dd9a9'
  file: Dice.sol
  line: 1156
  has: oraclizeCallbackGasLimit = newgaslimit;
  says: the owner's gas setter changes only the callback gas, not the recovery's
  for:
  - justification
- id: running
  call: '0x895b56859690a859d201e5f716bf5f209c4dd9a9'
  fn: isStopped()(bool)
  is: 'false'
  says: 'the game is not stopped at the block: bet() is open'
  for:
  - notes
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
reviews: []
related:
- dice-67df3e46-fixed-gas-recovery
---

## What happens

Matched bets wait for a Provable random number; its Ledger proof uses a fixed 3,000-gas ecrecover. Under EIP-8151 the proof fails: bets are refunded less the oracle fee, never won. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x895b56859690a859d201e5f716bf5f209c4dd9a9#code) calls the precompile with call(3000, 1, ...).
- [__callback](https://etherscan.io/address/0x895b56859690a859d201e5f716bf5f209c4dd9a9#code) cancels the bet when the proof check returns non-zero.

## Reviewer notes

### Mechanism

The same code family as 0x67df3e4661ab79ec8570aa7af86d5bc4de687490 (the same code), whose reviewed card (dice-67df3e46-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: whose, because its balance, 0 ETH, is not the card's, on which whose money it is was judged.
- Left out here: check ownernonce and what rests on it (action), because it gives FAIL: 22.
- Left out with those parts: check pending.
- Left out with those parts: check bal.
- Left out with those parts: check profit.
- Left out with those parts: check owner.
- Left out with those parts: check ownercode.
- Left out with those parts: check stopok.
- Left out with those parts: check stopfail.

### History

- 2026-12-09: Written by script from the reviewed card of the same code (dice-67df3e46-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
