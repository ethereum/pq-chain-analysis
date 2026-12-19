---
id: guessgame-442c5fda-fixed-gas-recovery
format: 2
title: GuessGame's fixed 3,000-gas recovery stops every case draw for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is fixed in code, with no proxy and no function that changes the proof type.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  name: GuessGame
  code: verified
  code_url: https://etherscan.io/address/0x442c5fda097715dd2dd3a026157dbc76d97fd8dd#code
  copies: 2
  family: 0675208310e19f313b26dd32db48d319
  upgradeable: 'no'
  admin: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
value:
  usd: 76
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: From 0xfb35...e8b9, withdraw the 0.042365 ETH held and repay the open case's 0.05 ETH stake, topping up
  0.007635 ETH; no refund path exists.
evidence_level: source
checks:
- id: gas
  source: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  file: GuessGame.sol
  line: 1273
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: every recovery calls the precompile with a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: gasbc
  bytecode: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  has: 60208160808360006001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
- id: key
  source: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  file: GuessGame.sol
  line: 1139
  has: if (address(uint160(uint256(keccak256(_pubkey)))) == signer) {
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: cb
  source: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  file: GuessGame.sol
  line: 1512
  has: require(msg.sender == oraclize_cbAddress());
  says: only the Provable callback sender can settle a case
  for:
  - what
- id: verify
  source: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  file: GuessGame.sol
  line: 1513
  has: require(oraclize_randomDS_proofVerify__returnCode(
  says: a failed proof reverts the callback
  for:
  - evidence-2
  - what
- id: pay
  source: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  file: GuessGame.sol
  line: 1534
  has: query.user.transfer(prize);
  says: only a passing callback pays the player's prize
  for:
  - action
  - evidence-2
  - what
- id: setproof
  source: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  file: GuessGame.sol
  line: 1431
  has: oraclize_setProof(proofType_Ledger);
  says: the Ledger proof type is set once, in the constructor
  for:
  - justification
- id: no-proxy
  storage: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: owner
  call: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  fn: owner()(address)
  is: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
  is: 36
  says: the owner has sent transactions
  for:
  - action
- id: wdsrc
  source: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  file: GuessGame.sol
  line: 1674
  has: msg.sender.transfer(amount);
  says: withdraw sends any amount to the owner
  for:
  - action
- id: wd
  call: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  fn: withdraw(uint256)()
  args:
  - '42365040389450600'
  from: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
  is: ''
  says: a simulated withdraw of the whole balance from the owner succeeds
  for:
  - action
- id: wdx
  call: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  fn: withdraw(uint256)()
  args:
  - '1'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Called by unknown account
  says: anyone else is refused
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  is: '42365040389450600'
  says: ETH held at the block
  for:
  - whose
- id: opened
  call: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  fn: openedCases()(uint256)
  is: 2
  says: two cases were ever opened
  for:
  - action
  - whose
- id: done05
  call: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  fn: caseOpenings(uint256)(uint256)
  args:
  - '50000000000000000'
  is: 1
  says: one 0.05 ETH case was settled
  for:
  - action
  - whose
- id: done1
  call: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  fn: caseOpenings(uint256)(uint256)
  args:
  - '100000000000000000'
  is: 0
  says: no 0.1 ETH case was settled
  for:
  - whose
- id: done2
  call: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  fn: caseOpenings(uint256)(uint256)
  args:
  - '2000000000000000000'
  is: 0
  says: no 2 ETH case was settled
  for:
  - whose
- id: reserved
  storage: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  slot: '0x2c'
  is: 250000000000000000
  says: valueReserved (slot 44) still holds 0.25 ETH, the top prize of one unsettled 0.05 ETH case
  for:
  - action
  - whose
- id: top
  call: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  fn: betsPrizes(uint256,uint256)(uint32)
  args:
  - '50000000000000000'
  - 10
  is: 2500
  says: the top prize of a 0.05 ETH case is 2,500 x 0.0001 ETH = 0.25 ETH
  for:
  - whose
- id: playreq
  source: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  file: GuessGame.sol
  line: 1481
  has: address(this).balance >= maxPrize + valueReserved
  says: a new case needs the balance to cover its top prize plus the reserve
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
- id: wdall
  call: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  fn: withdraw(uint256)()
  args:
  - '42365040389450600'
  from: '0xfb359080c0646c0f522fce38654dc99dad18e8b9'
  is: ''
  says: the owner can withdraw the whole balance today
  for:
  - action
- id: minprize
  call: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  fn: betsPrizes(uint256,uint256)(uint32)
  args:
  - '50000000000000000'
  - 0
  is: 65
  says: the smallest prize of a 0.05 ETH case is 0.0065 ETH, so an empty balance cannot pay any draw
  for:
  - action
- id: cbtx
  tx: '0x8a320b8a8b2542d8795108b5be32805e3e65ae8d19fe70406af8e2a828013841'
  to: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  ok: true
  says: the one settled case's callback
  for:
  - what
- id: opened1
  logs: '0x442c5fda097715dd2dd3a026157dbc76d97fd8dd'
  topic: '0x8156cc39b8c9f35d3d30419723e78993ce8b2ac7f887847d28ed756bd58cc3d6'
  from: 8595652
  to: 8595652
  count: 1
  says: CaseOpened logged once, in that callback
  for:
  - what
- id: s3then
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x00004242181ac91013ba0201202f623f7240e8c5'
  at: 8595651
  is: '0x00004242181ac91013ba0201202f623f7240e8c5'
  says: the sender of that callback, 0x0000...e8c5, was a registered Provable callback address then
  for:
  - what
- id: s3now
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x00004242181ac91013ba0201202f623f7240e8c5'
  is: '0x0000000000000000000000000000000000000000'
  says: it is not registered at the block
  for:
  - what
- id: s3n
  nonce: '0x00004242181ac91013ba0201202f623f7240e8c5'
  is: 2778
  says: its transaction count at the block
  for:
  - what
- id: s3n13m
  nonce: '0x00004242181ac91013ba0201202f623f7240e8c5'
  is: 2778
  at: 13000000
  says: 'unchanged since block 13,000,000: silent too'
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
- who: r-442c5fda-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: withdraw(0.05 ETH) reverts, since the contract holds only 0.042365 ETH; say: withdraw
    the 0.042365 ETH and add 0.007635 ETH of the owner''s own to repay the 0.05 ETH stake (the card was edited after
    this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: GuessGame: the proof check gives ecrecover a fixed 3,000 gas, no update path, so every callback
    reverts under EIP-8151; Provable dormant, including the third sender that answered its one settled case (0x00004242181a...,
    unregistered, silent since block 13,000,000). One 0.05 ETH case is open and no refund path exists; the owner
    withdraws the 0.042365 ETH held and must top up to repay it: liveness, whose mixed. Re-rated MEDIUM to CRITICAL
    by the PQ-14 rule. The refuters'' objections (the third sender; the open stake; the withdraw amount) were applied
    by the author and the reader.'
related: []
---

## What happens

GuessGame pays cases from Provable random numbers whose proof gives ecrecover a fixed 3,000 gas; under EIP-8151 every callback reverts. Provable's two known senders and 0x0000...e8c5, which answered its one settled case, are silent since early 2022 and unregistered; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x442c5fda097715dd2dd3a026157dbc76d97fd8dd#code) calls the precompile with call(3000, 1, ...).
- [__callback](https://etherscan.io/address/0x442c5fda097715dd2dd3a026157dbc76d97fd8dd#code) requires the Ledger proof to pass before it pays a prize.

## Reviewer notes

### Mechanism

play (line 1478) takes a case price, reserves the top prize and sends a Provable random query. __callback (line 1511) requires the Provable sender, then oraclize_randomDS_proofVerify__returnCode must return 0; the Ledger proof's signatures go through verifySig (line 1139 compares the recovered address with the key) and safer_ecrecover, whose call(3000, 1, ...) at line 1273 gives the precompile a constant 3,000 gas. Under EIP-8151 a recovery costs more, no proof verifies and every callback reverts, so no case is ever paid. The proof type is set only in the constructor (line 1431); there is no proxy and no setter. The one settled case was answered by Provable sender 0x0000...e8c5 (tx 0x8a32...3841), now unregistered and silent since block 13,000,000. No CALLER branch skips the proof: the owner's own play returns at line 1479 without a query. At the block one 0.05 ETH case of two is unsettled (openedCases 2, caseOpenings 1; valueReserved 0.25 ETH), and new cases are refused because the 0.042 ETH balance does not cover a top prize plus the reserve (line 1481). The owner, an account with no code, can withdraw any amount (line 1672; simulated).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an update path for the gas: no proxy, the gas is a literal in safer_ecrecover, and the proof type is set only in the constructor.
- Ruled out: locked funds: only withdraw moves ETH, and the owner can withdraw the whole balance without a signature (simulated); no function refunds the open case, so its player depends on the owner.
- Ruled out: a wrong verdict: a failed proof reverts the callback, so no case is paid on a bad number.
- Ruled out: the fixed Ledger key: it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: the second copy of this code: the study lists two addresses with this code; this card is about this address only.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
