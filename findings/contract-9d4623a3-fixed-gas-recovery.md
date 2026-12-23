---
id: contract-9d4623a3-fixed-gas-recovery
format: 2
title: 'This dice game: only Provable''s sender could warm its 3,000-gas check'
status: candidate
severity: CRITICAL
justification: Only Provable's callback sender could warm the signer for the fixed 3,000 gas; the players who lose cannot.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  code: decompiled
  code_url: code/0x75cb56c66735a5081cb6793d3431727c9b8f26a9be0bf3e7f2a500faa631af2f.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xe1b63aa81fb3a2a1d8f38e9ef462716bcc75d94d'
value:
  usd: 34
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Stop new bets before the fork with setMaxBetAmount(0) from the owner: their callbacks pay only if Provable warms
  the signer.'
evidence_level: bytecode
checks:
- id: bc-gas
  bytecode: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  has: 6001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cb
  selector: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  fn: __callback(bytes32,string,bytes)
  says: the contract has the Oraclize proof callback
  for:
  - what
- id: cb-sender
  bytecode: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  has: '3314610730576000'
  says: the callback first requires the caller to be Oraclize's callback address, else reverts
  for:
  - evidence-2
  - justification
  - what
- id: fail-return
  bytecode: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  has: 60ff1615610748576109d056
  says: a non-zero proof return code jumps to 0x09d0, past the settlement
  for:
  - evidence-2
  - what
- id: fail-end
  bytecode: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  has: 5050505b505050565b
  says: '0x09d0 is a JUMPDEST that pops and returns: the callback ends without paying or reverting'
  for:
  - evidence-2
  - what
- id: roll
  selector: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  fn: rollDice(uint256,uint256)
  says: players bet with rollDice
  for:
  - what
  - whose
- id: wp-sel
  selector: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  fn: withdrawProfits(uint256)
  says: the contract has withdrawProfits
  for:
  - justification
- id: wp-owner
  call: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  from: '0xe1b63aa81fb3a2a1d8f38e9ef462716bcc75d94d'
  is: 0x
  says: the owner can withdraw the whole balance at the block
  data: '0xff8c94a800000000000000000000000000000000000000000000000000427ed0965e1ba4'
  for:
  - what
  - whose
- id: wp-dead
  call: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: withdrawProfits is owner-only
  data: '0xff8c94a80000000000000000000000000000000000000000000000000000000000000001'
  for:
  - what
  - whose
- id: setmax
  call: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  from: '0xe1b63aa81fb3a2a1d8f38e9ef462716bcc75d94d'
  is: 0x
  says: the owner can set the maximum bet to 0
  data: '0x7cfbc7a50000000000000000000000000000000000000000000000000000000000000000'
  for:
  - action
  - justification
- id: setmax-dead
  call: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: setMaxBetAmount is owner-only
  data: '0x7cfbc7a50000000000000000000000000000000000000000000000000000000000000000'
  for:
  - action
- id: minbet
  call: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  fn: minBetAmount()(uint256)
  is: '10000000000000000'
  says: the minimum bet is 0.01 ETH
  for:
  - action
- id: maxbet
  call: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  fn: maxBetAmount()(uint256)
  is: '10000000000000000'
  says: the maximum bet is 0.01 ETH
  for:
  - notes
- id: rolls
  call: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  fn: numRolls()(uint256)
  is: 29
  says: 29 bets were placed
  for:
  - notes
- id: reserve
  storage: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  slot: '0xb'
  is: '0x00000000000000000000000000000000000000000000000000470de4df820000'
  says: 0.02 ETH of possible payouts is still reserved for unsettled bets
  for:
  - what
  - whose
- id: owner
  call: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  fn: owner()(address)
  is: '0xe1b63aa81fb3a2a1d8f38e9ef462716bcc75d94d'
  says: the owner is 0xe1b6...d94d
  for:
  - action
- id: ownercode
  code: '0xe1b63aa81fb3a2a1d8f38e9ef462716bcc75d94d'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0xe1b63aa81fb3a2a1d8f38e9ef462716bcc75d94d'
  is: 36
  says: the owner account has sent 36 transactions
  for:
  - notes
- id: oar
  storage: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  slot: '0x2'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the game asks the mainnet Provable resolver
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9d4623a3414594f65510126c8fc45595b4f61a06'
  is: '18716782803950500'
  says: the contract holds 0.0187 ETH
  for:
  - what
  - whose
- id: noproxy
  storage: '0x9d4623a3414594f65510126c8fc45595b4f61a06'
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
- id: s4-a
  nonce: '0x00004242d25803b19d2f9f62864ff6d11229a8c0'
  is: 20
  at: 8126169
  says: sender 0x00004242d258...a8c0 before the dice's first recovery
  for:
  - what
- id: s4-b
  nonce: '0x00004242d25803b19d2f9f62864ff6d11229a8c0'
  is: 22
  at: 8232797
  says: it sent during the dice's callback window (the dossier's example tx 0xff56c410 is from it)
  for:
  - what
- id: s4-13m
  nonce: '0x00004242d25803b19d2f9f62864ff6d11229a8c0'
  is: 46
  at: 13000000
  says: its count at 13,000,000
  for:
  - what
- id: s4-14m
  nonce: '0x00004242d25803b19d2f9f62864ff6d11229a8c0'
  is: 47
  at: 14000000
  says: its count at 14,000,000
  for:
  - what
- id: s4-now
  nonce: '0x00004242d25803b19d2f9f62864ff6d11229a8c0'
  is: 47
  says: 'unchanged since 14,000,000: silent since early 2022'
  for:
  - what
- id: s4unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x00004242d25803b19d2f9f62864ff6d11229a8c0'
  is: '0x0000000000000000000000000000000000000000'
  says: the dice's own callback sender is not registered at the block
  for:
  - what
- id: s1-dice
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 8126169
  says: 0x2658 had already sent its last transaction before the dice's callbacks, so it did not answer them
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
- who: r-9d4623a3-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: 0x00004242d258 sent only 2 txs in the dice''s window but the dice had 46 recoveries (at
    most 6 per callback), so other senders answered too (0x000042425e06 and 0x00004242181a were active then, both
    unregistered); say ''its Provable senders'' rather than naming one as its sender (the card was edited after
    this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Oraclize dice game: the callback gives ecrecover a fixed 3,000 gas and a failed proof
    returns without paying or refunding, so under EIP-8151 players'' stakes stay stuck; only the owner''s withdrawProfits
    moves ETH (the 0.02 ETH reserve exceeds the 0.0187 ETH held): funds-locked, whose mixed. Its Provable senders,
    the fourth one 0x00004242d258 among them, are silent and unregistered (dormant). Re-rated MEDIUM to CRITICAL
    by the PQ-14 rule (candidate). The refuters'' points (the sender, stuck stakes, ''senders'' plural) were applied
    by the author and the reader.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cb-sender (bytecode at 0x0727) limits callbacks to Provable's sender while bettors' unsettled bets lose; all checks pass and failure is stated only for a cold signer"
  claims: "abb7a6f0b026f42ec12c8ed1de99d9e841431585134d34c5f3efb799649dbc99"
related: []
---

## What happens

This dice game's draw callback gives ecrecover a fixed 3,000 gas: enough only if the signer is warm, and only Provable's callback sender, not a player, can warm it. Left cold, the proof fails and bets are neither paid nor refunded. Provable's known senders are silent since early 2022.

## Evidence

- [Runtime code](https://etherscan.io/address/0x9d4623a3414594f65510126c8fc45595b4f61a06#code) calls the precompile with a constant 3,000 gas.
- [The callback](https://etherscan.io/address/0x9d4623a3414594f65510126c8fc45595b4f61a06#code) jumps past the payout when the proof check returns a failure code, and returns.

## Reviewer notes

### Mechanism

Unverified code (Oraclize randomDS dice game, read from the bytecode and the decompiler). The callback requires the caller to be the connector's cbAddress (offset 0x0727), then calls the proof routine at 0x124f, which returns 1 for a bad prefix, 2 when the signature check fails and 0 when it passes; a non-zero code jumps to 0x09d0, a JUMPDEST that returns, so the bet is neither paid nor refunded and its reserve stays. The signature check recovers through call(3000, 1, ...) (bytes 6001610bb8f1). Under the amended EIP-8151 a recovery costs 5,900 gas while the signer is cold and 3,000 once the callback's sender warms it; left cold, the call fails and every callback returns unpaid. The owner (0xe1b6...d94d, an account with no code) has setBankAddress, setMin/MaxBetAmount, a house-edge setter, setCustomGasPrice, an Oraclize gas-limit setter, transferOwnership and withdrawProfits (any amount, to the owner); none changes the proof check. At block 26,438,999 the contract holds 0.0187 ETH, 29 bets were placed, and storage slot 0xb, the payout reserve that rollDice adds to and the callback subtracts, is 0.02 ETH: bets from 2019 remain unsettled. The dice's callbacks (blocks 8.13M-8.23M) came from Provable sender 0x00004242d25803b19d2f9f62864ff6d11229a8c0, unregistered and silent since block 14,000,000. The connector's admin can register a callback sender again, so the game is dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: the EIP-1967 slot is empty and no owner function replaces the proof check or the gas.
- Ruled out: a refund path for an unsettled bet: the code has no refund function and no refund event; withdrawProfits pays only the owner.
- Ruled out: The game is dormant, not closed for good: the connector's admin can register a callback sender again.
- Ruled out: A player's own exit for an unsettled bet: there is none; the reserve (0.02 ETH) exceeds the 0.0187 ETH held, and only the owner's withdrawProfits moves ETH.
- Amended EIP-8151 (3,000 gas warm, 5,900 cold): only the transaction's sender can warm the signer, and only Provable's callback sender delivers the proof; no player can, and Provable is silent.

### Questions

- Do the unsettled bets behind the 0.02 ETH reserve (slot 0xb) still wait on a query the connector logged for this address in 2019? The connector's query logs for 0x9d4623a3 would show which bets were never answered.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; only someone other than the loser could warm the signer.
