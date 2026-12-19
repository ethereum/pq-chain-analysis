---
id: contract-d768bca1-fixed-gas-recovery
format: 2
title: Pot game's fixed 3,000-gas recovery stops every draw for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is fixed in code, with no proxy and no function that changes the proof check.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  code: decompiled
  code_url: code/0x097b542efb2e7c68c10a4d7538beffa819ddc2e0cb6091603735b5b5ba39a0d9.sol
  copies: 2
  family: fb873e3412bd9b0ae139e7a22d12c18d
  upgradeable: 'no'
  admin: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
value:
  usd: 90
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call Kill from the owner account to take back the 0.05 ETH pot; no draw can pay under EIP-8151.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  has: 6001610bb8f1
  says: the only call to the ecrecover precompile (address 1) gets a fixed 3,000 gas (PUSH1 1, PUSH2 0x0bb8, CALL)
  for:
  - evidence-1
  - justification
  - what
- id: key
  bytecode: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  has: 7f7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8
  says: the fixed Ledger key is in the code, checked through the proof's signature recovery
  for:
  - notes
- id: lp
  bytecode: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  has: 7f4c00000000000000000000000000000000000000000000000000000000000000
  says: the callback first requires the proof to start with the Ledger marker 'L', 'P', 1
  for:
  - evidence-2
  - what
- id: revert
  bytecode: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  has: 8015156108625760006000fd
  says: when the proof check returns false, the callback reverts (offset 0x856)
  for:
  - evidence-2
  - justification
  - what
- id: cbsel
  selector: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  fn: __callback(bytes32,string,bytes)
  says: the contract has the Provable proof callback
  for:
  - what
- id: no-proxy
  storage: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: owner
  call: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  fn: owner()(address)
  is: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
  is: 53
  says: the owner has sent transactions
  for:
  - action
- id: killcode
  bytecode: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  has: 5b60055433600160a060020a0390811691161415610b0457600554600160a060020a0316ff
  says: Kill selfdestructs to the owner (slot 5) when the caller is the owner, and does nothing otherwise
  for:
  - action
- id: kill
  call: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  data: '0xbe26733c'
  from: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
  is: 0x
  says: a simulated Kill from the owner succeeds
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  is: '50000000000000000'
  says: ETH held at the block
  for:
  - action
  - whose
- id: entries
  storage: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  slot: '0x6'
  is: 3
  says: the pot has three entries
  for:
  - whose
- id: e0
  call: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  fn: addresses(uint256)(address)
  args:
  - 0
  is: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
  says: entry 0 is the owner
  for:
  - whose
- id: e1
  call: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  fn: addresses(uint256)(address)
  args:
  - 1
  is: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
  says: entry 1 is the owner
  for:
  - whose
- id: e2
  call: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  fn: addresses(uint256)(address)
  args:
  - 2
  is: '0x14ce9458ab56fe70d228dad98a4b9a49a60558df'
  says: entry 2 is the owner
  for:
  - whose
- id: price
  storage: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  slot: '0xa'
  is: 10000000000000000
  says: one slot costs 0.01 ETH (joinPot counts msg.value in units of this)
  for:
  - whose
- id: potsize
  call: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  fn: potSize()(uint256)
  is: 5
  says: five slots in the pot, 0.05 ETH, the whole balance
  for:
  - whose
- id: endtime
  call: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  fn: getEndTime()(uint256)
  is: 1497141762
  says: the pot closed for entries in June 2017
  for:
  - what
- id: locked
  call: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  data: '0xcf309012'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no draw is pending
  for:
  - what
- id: winner
  call: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  fn: winnerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no winner has been drawn
  for:
  - what
- id: endpot
  call: '0xd768bca1ca5e5deff16274be27e24552ac08d2f2'
  data: '0xfebdb9b8'
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: a simulated end-of-pot call from any address succeeds and requests the draw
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
- who: r-d768bca1, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified pot game: its only ecrecover call gets a fixed 3,000 gas, no update path, so under
    EIP-8151 the proof callback reverts and no pot is drawn; Provable dormant. The owner (EOA) takes the 0.05 ETH,
    all its own entries, with Kill (which since EIP-6780 leaves the code): liveness. Re-rated MEDIUM to CRITICAL
    by the PQ-14 rule (candidate). Refuter agreed.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytes 6001610bb8f1 are the only recovery call, a literal 3,000 gas; on a failed proof 8015156108625760006000fd reverts; no proxy or setter for the proof, gas or owner."
  claims: "fd9cb858f13fdcc9532a684ebc20fb616ee365bda36a8d55b5e8f46b01f03c16"
related: []
---

## What happens

This pot game draws its winner in a Provable callback whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 every callback reverts. Its pot closed undrawn in 2017. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Bytecode](https://etherscan.io/address/0xd768bca1ca5e5deff16274be27e24552ac08d2f2#code) calls the ecrecover precompile with a constant 3,000 gas.
- [Bytecode](https://etherscan.io/address/0xd768bca1ca5e5deff16274be27e24552ac08d2f2#code): the callback reverts when the Ledger proof fails; nothing is paid.

## Reviewer notes

### Mechanism

Unverified code (Oraclize randomDS API, 2017). The callback __callback(bytes32,string,bytes) at 0x237 jumps to 0x73d: it requires the proof to begin 'L','P',1 (revert at 0x83f), runs the proof check (0xd4c) and reverts at 0x861 when it returns false, then requires CALLER to equal the Provable callback address (revert at 0x889; the jump target 0x88a is a JUMPDEST). No CALLER branch skips the proof. The proof's signatures go through the only recovery call, at 0x21bb-0x21ec: PUSH1 1, PUSH2 0x0bb8, CALL, a constant 3,000 gas, called twice (v 27 and 28) from 0x165f and 0x16f7. Under EIP-8151 the call fails, no proof verifies and every callback reverts, so no pot can be drawn. No proxy; the dispatcher has no setter for the proof, the gas or the owner. State: three entries (slot 6), all the owner's, 5 slots of 0.01 ETH = the 0.05 ETH balance; entry window ended 2017-06-11; no draw pending, no winner. Anyone can call the end-of-pot function (0xfebdb9b8, simulated) to request a draw. Kill (0xbe26733c) selfdestructs to the owner when the owner calls it; since EIP-6780 it only sends the balance. withdrawBalance pays only credited winnings, all zero.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an update path for the gas: no proxy, the gas is a literal in the only recovery call, no setter in the dispatcher.
- Ruled out: locked funds: the owner, an account with no code that has sent transactions, can take the balance with Kill (simulated).
- Ruled out: other parties' money: all three pot entries are the owner's, and their 5 slots account for the whole balance.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
