---
id: line-2a7f996c-fixed-gas-recovery
format: 2
title: Line's fixed 3,000-gas proof check stops every spin from paying for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is fixed in code, with no proxy and no setting that changes the proof type.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  name: Line
  code: verified
  code_url: https://etherscan.io/address/0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b#code
  copies: 3
  family: dff94c2a6246d4f784fb55b68c6f26f7
  upgradeable: 'no'
value:
  usd: 11
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: From the owner account, withdraw the pot with reset() and move the game to a contract that gives the signature
  check all gas.
evidence_level: source
checks:
- id: gas
  source: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  file: Line.sol
  line: 1183
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  file: Line.sol
  line: 1019
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: key
  source: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  file: Line.sol
  line: 1056
  has: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
  says: the fixed Ledger key is checked through the same verifySig and recovery call
  for:
  - notes
- id: cb
  source: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  file: Line.sol
  line: 1371
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) public {
  says: the oracle callback settles each spin
  for:
  - what
- id: skip
  source: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  file: Line.sol
  lines:
  - 1374
  - 1376
  has: '// TODO:'
  says: 'a failed Ledger proof takes an empty branch: the callback returns without paying'
  for:
  - evidence-2
  - what
- id: pay
  source: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  file: Line.sol
  line: 1381
  has: revealResult(randomNumber%345 + 100, _queryId);
  says: only a passed proof reveals and pays a spin
  for:
  - evidence-2
  - what
- id: spin
  source: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  file: Line.sol
  lines:
  - 1356
  - 1362
  has: bytes32 queryId = requestRandom();
  says: any ETH sent to the contract is a spin that sends a random query; no pause exists
  for:
  - what
- id: setproof
  source: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  file: Line.sol
  line: 1396
  has: oraclize_setProof(proofType_Ledger);
  says: the Ledger proof type is set once, in the constructor
  for:
  - justification
- id: resetsrc
  source: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  file: Line.sol
  lines:
  - 1351
  - 1353
  has: owner.transfer(this.balance);
  says: reset sends the whole balance to the owner
  for:
  - action
  - whose
- id: no-proxy
  storage: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: owner
  storage: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  slot: '0x5'
  is: '0x00000000000000000000000031dcbe3bb4bdbf6c0787d57afb00aea2f0c4bdbb'
  says: the private owner variable
  for:
  - action
- id: ownercode
  code: '0x31dcbe3bb4bdbf6c0787d57afb00aea2f0c4bdbb'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x31dcbe3bb4bdbf6c0787d57afb00aea2f0c4bdbb'
  is: 55
  says: the owner has sent transactions
  for:
  - action
- id: reset-owner
  call: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  data: '0xd826f88f'
  from: '0x31dcbe3bb4bdbf6c0787d57afb00aea2f0c4bdbb'
  is: 0x
  says: the owner can withdraw the balance with reset()
  for:
  - action
  - evidence-3
  - whose
- id: reset-plain
  call: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  data: '0xd826f88f'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another caller cannot
  for:
  - action
  - evidence-3
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  is: '6331622383040168'
  says: about 0.0063 ETH held at the block
  for:
  - evidence-3
  - whose
- id: players
  storage: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the player list has two entries after the empty first slot
  for:
  - notes
- id: tok1
  call: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  fn: getToken()(uint256)
  from: '0x31dcbe3bb4bdbf6c0787d57afb00aea2f0c4bdbb'
  is: '129'
  says: the first player's (the owner's) latest spin has its result
  for:
  - evidence-3
  - whose
- id: tok2
  call: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  fn: getToken()(uint256)
  from: '0x605bc916f1a4d8ff503e7196a5df98b46842181b'
  is: '443'
  says: the second player's latest spin has its result
  for:
  - evidence-3
  - whose
- id: cbtx
  tx: '0x9b62fa380194cde39010bc736a9daa53e82fc730dab2fdc22bffe0f6ddeeb69d'
  to: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  ok: true
  says: a proof callback (0x38bbfa50) to this contract in 2019, sent by 0x000042425e06b0b1e8e20a811c91d6864608324b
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
- id: s5tx
  tx: '0xa1bd7124967b79938cff017f37167b4d0a93ff0221e6e99d2c86acb1197cdaa9'
  to: '0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b'
  ok: true
  says: the proof callback (0x38bbfa50) for the second spin, block 7,265,428, sent by 0x00004242f4449d49ec9c64ad6f9385a56b2a6297
  for:
  - what
- id: s5n0
  nonce: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: 39419
  at: 7265427
  says: that sender's count before the block
  for:
  - what
- id: s5n1
  nonce: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: 39420
  at: 7265428
  says: it sent one transaction in block 7,265,428
  for:
  - what
- id: s5unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: '0x0000000000000000000000000000000000000000'
  says: that sender is not registered at the block
  for:
  - what
- id: s5n12m
  nonce: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: 62156
  at: 12000000
  says: count at block 12,000,000 (2021-03)
  for:
  - what
- id: s5n13m
  nonce: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: 62191
  at: 13000000
  says: count at block 13,000,000 (2021-08)
  for:
  - what
- id: s5nonce
  nonce: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: 62191
  says: 'unchanged at the block: silent since 2021'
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
- who: r-2a7f996c-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Line: the proof recovers with a fixed 3,000 gas written into the code, no proxy or setter; a
    failed proof returns without paying and the bet stays in the pot; both spins have results; the owner takes the
    0.0063 ETH with reset(). Its last spin was answered by a fifth Provable sender, unregistered and silent since
    2021 (dormant). Re-rated MEDIUM to CRITICAL by the PQ-14 rule. The first refuter''s objection (name the sender)
    was applied; a second round agreed.'
related: []
---

## What happens

Line pays spins in a Provable callback that gives ecrecover a fixed 3,000 gas; under EIP-8151 no proof passes and no spin pays. Its last spin's sender, 0x00004242f444...6297 (silent since 2021), and Provable's two known senders (since early 2022) are unregistered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b#code) does nothing when the Ledger proof fails; only a passed proof reveals and pays a spin.
- [The contract](https://etherscan.io/address/0x2a7f996cb706031cc2784d9d14c1ab05bc85a88b#code) holds 0.0063 ETH, which its owner alone can take with reset(); both players' latest spins have results.

## Reviewer notes

### Mechanism

Any payment above 10 wei to the fallback (line 1356, no pause) is a spin: it sends a Provable randomDS query and records the bet. __callback (line 1371) checks the Provable sender, then oraclize_randomDS_proofVerify__returnCode. Every Ledger proof signature goes through verifySig (line 1019 compares the recovered address with the key), which calls safer_ecrecover: call(3000, 1, ...) at line 1183, a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, no proof verifies, and the callback takes the empty branch (line 1374-1376): the spin is never revealed or paid and its bet stays in the pot. The proof type is set only in the constructor (line 1396); no proxy. The owner (slot 5, an account with no code that has sent transactions) can take the whole balance with reset(). The path is dormant, not closed for good: the connector's admin can register a callback sender.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an update path for the gas: no proxy, the gas is a literal in safer_ecrecover, and no function changes the proof type.
- Ruled out: locked funds: the owner can withdraw the whole balance with reset() (simulated), without a signature.
- Ruled out: unpaid bets: the player list holds two players, and each one's latest spin has a result at the block.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.
- Ruled out: one answering sender: the first spin's 2019 callback came from known sender 0x000042425e06b0b1e8e20a811c91d6864608324b, the second spin's (block 7,265,428) from a fifth sender, 0x00004242f4449d49ec9c64ad6f9385a56b2a6297, unregistered and silent since 2021.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
