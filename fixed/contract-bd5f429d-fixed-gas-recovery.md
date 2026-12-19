---
id: contract-bd5f429d-fixed-gas-recovery
format: 2
title: Provable table lottery's fixed 3,000-gas proof check stops its draws for good
status: candidate
severity: CRITICAL
justification: The 3,000 gas given to the signature check is a constant in code with no proxy and no upgrade function.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  code: decompiled
  code_url: code/0xb9d1d7a69e417905fb3a7862154de47a74b9357693ff363b81bd48b21fafec26.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 189
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: 'Creator: sweep the balance with kill (again if bets arrive; it no longer deletes the code) and refund the
  open table bets.'
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  has: 60208160808360006001610bb8f19250
  says: the call to the signature-recovery precompile (address 1) gets a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ledger
  bytecode: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  has: 7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8
  says: the code holds Provable's fixed Ledger public key, checked in the proof
  for:
  - what
- id: no-proxy
  storage: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: conn
  storage: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the contract stores the Provable connector
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  is: '104500000000000000'
  says: ETH held at the block
  for:
  - whose
- id: kill-bytes
  bytecode: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  has: 3373ffffffffffffffffffffffffffffffffffffffff161415610d3f57600560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16ff
  says: 'kill (0x41c0e1b5): when the caller is the address in slot 5, selfdestruct sends the whole balance to it'
  for:
  - action
  - evidence-2
- id: kill-sel
  bytecode: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  has: 6341c0e1b5
  says: kill's selector 0x41c0e1b5 is in the dispatcher
  for:
  - action
- id: creator
  storage: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  slot: '0x5'
  is: '0x000000000000000000000000b878c9cc66f221b00adc9b927b873934bb458724'
  says: slot 5 (the creator) is 0xb878...8724
  for:
  - action
  - evidence-2
- id: ccode
  code: '0xb878c9cc66f221b00adc9b927b873934bb458724'
  is: empty
  says: the creator is an account with no code
  for:
  - action
  - evidence-2
- id: cnonce
  nonce: '0xb878c9cc66f221b00adc9b927b873934bb458724'
  is: 5
  says: the creator has sent transactions
  for:
  - action
  - evidence-2
- id: kill-sim
  call: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  fn: kill()()
  from: '0xb878c9cc66f221b00adc9b927b873934bb458724'
  is: ''
  says: a simulated kill by the creator succeeds
  for:
  - action
  - evidence-2
- id: croupier
  storage: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  slot: '0x6'
  is: '0x00000000000000000000000087186a9e4bf48372f9a58edb71b8393bbd2227f6'
  says: slot 6 holds the account that requests draws (0x6922dab8)
  for:
  - notes
- id: draw-auth
  bytecode: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  has: 636922dab8
  says: the draw request 0x6922dab8 is in the dispatcher
  for:
  - notes
- id: lcount
  call: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  fn: getLotteryCount()(uint256)
  is: '1'
  says: one lottery was created
  for:
  - notes
- id: lottery0
  call: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  data: '0x76b3c8a80000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000341b0c551782092e89b403d3df7affa29545f25c6859dd502513d3b910c10e787000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000b1a2bc2ec50000000000000000000000000000000000000000000000000000000000005bfbf321000000000000000000000000c71a7433cb685e196476908fcd7622f43cc91797'
  says: lottery 0 (a 3-seat, 0.05 ETH table, November 2018) is drawn, with a winner
  for:
  - notes
- id: table1
  call: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  data: '0x90dee8dc0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000b1a2bc2ec50000'
  says: 'table 1: one seat of three taken, at 0.05 ETH'
  for:
  - action
  - what
  - whose
- id: table2
  call: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  data: '0x90dee8dc0000000000000000000000000000000000000000000000000000000000000002'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000b1a2bc2ec50000'
  says: 'table 2: one seat of five taken, at 0.05 ETH'
  for:
  - action
  - what
  - whose
- id: cb-fail
  call: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  fn: __callback(bytes32,string,bytes)()
  args:
  - '0x41b0c551782092e89b403d3df7affa29545f25c6859dd502513d3b910c10e787'
  - '1234'
  - '0x4c5001111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x0000000000000000000000000000000000000000'
  is: ''
  says: a callback from the address the connector names today (zero) with a proof that fails returns without reverting
  for:
  - what
- id: cb-plain
  call: '0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b'
  fn: __callback(bytes32,string,bytes)()
  args:
  - '0x41b0c551782092e89b403d3df7affa29545f25c6859dd502513d3b910c10e787'
  - '1234'
  - '0x4c5001111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: a callback from any other address reverts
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
reviews:
- who: r-bd5f429d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: since EIP-6780, kill only sends the balance to the creator; the code stays and join keeps
    taking bets. Say: kill sweeps the balance (repeat it if new bets arrive) and refund the players (the card was
    edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified table lottery: the join that fills a table sends the Provable query; the proof''s
    one recovery gets a fixed 3,000 gas, no upgrade or repoint, so under EIP-8151 no draw lands (a failed proof
    returns without writing); Provable dormant. The live creator''s kill sends the 0.1045 ETH to the creator but,
    since EIP-6780, leaves the code taking bets: liveness. Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate).
    The refuter''s objection (kill does not stop the game) was applied by the reader.'
related: []
---

## What happens

This lottery draws full tables with a Provable random number whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 no draw lands. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- The [runtime code](https://etherscan.io/address/0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b#code) calls precompile 1 with PUSH2 0x0bb8 (3,000 gas).
- [kill](https://etherscan.io/address/0xbd5f429d2eaef0215dfc886b596bd99ee8ad626b#code) sends the whole balance to the creator, an account with no code; a simulated call by it succeeds.

## Reviewer notes

### Mechanism

Unverified code. Players buy seats with 0xf733a79a (table price 0.05 ETH). The draw request 0x6922dab8, open only to the account in slot 6 (0x8718...27f6), sends a Provable random query for a lottery; both callback selectors (0x27dc297e, 0x38bbfa50) require the connector's cbAddress as sender and verify the Ledger proof through Oraclize's verifySig, whose safer_ecrecover makes the code's one call to precompile 1 with a constant 3,000 gas (6001610bb8f1). Under EIP-8151 a recovery costs up to 6,100 gas, the call fails and no proof verifies. A simulated callback with a failing proof returns without reverting, so the lottery stays undrawn. At the block one lottery exists and is drawn (November 2018); tables 1 and 2 each hold one 0.05 ETH seat; the contract holds 0.1045 ETH. Exits: kill (creator only) selfdestructs to the creator; withdrawFunds (0xc1075329) pays an address its bonus balance with a 2,300-gas transfer. No proxy, no upgrade function, no setter for the oracle or the proof type was found in the dispatcher.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second recovery call: the 3,000-gas call occurs once in the runtime code.
- Ruled out: locked funds: the creator's kill sends the whole balance to the creator (simulated), so the impact is liveness.
- Ruled out: an update path: no proxy slot, no upgradeTo, and no selector in the dispatcher sets the oracle, the proof type or the gas.
- Ruled out: the fixed-signer row on this address: the Ledger key is checked only after this same fixed-gas call; it is covered by this card.
- Ruled out: The draw path is dormant, not closed for good: the connector's admin can register a callback sender again.

### Questions

- Does filling a table create a new lottery that the slot-6 account can then draw (decompiled 0xf733a79a is cut short)? The card claims only that no draw lands under EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
