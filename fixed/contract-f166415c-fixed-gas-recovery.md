---
id: contract-f166415c-fixed-gas-recovery
format: 2
title: Round game's fixed 3,000-gas recovery stops every draw for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is fixed in code, with no proxy and no function that changes the proof check.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  code: decompiled
  code_url: code/0x1e0c8c879ee3f2067f78e96ccb9fab672101b2c48ea7dd80834ff7a91506dd31.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 74
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: From 0x2deb...84ce, deposit the 0.059241 ETH shortfall (0xa26759cb), then run shutdown 0x092a5cce to repay
  the 0.1 ETH of bets.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  has: 606082015260208160808360006001610bb8f1
  says: the call to the ecrecover precompile (address 1) gets a fixed 3,000 gas (PUSH1 1, PUSH2 0x0bb8, CALL)
  for:
  - evidence-1
  - justification
  - what
- id: key
  bytecode: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  has: 7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8
  says: the fixed Ledger key is in the code, checked through the proof's signature recovery
  for:
  - what
- id: cbsel
  selector: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  fn: __callback(bytes32,string,bytes)
  says: the contract has the Provable proof callback
  for:
  - what
- id: cbcaller
  bytecode: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  has: 61126c565b600160a060020a031633600160a060020a03161415156108e257
  says: the callback reverts unless the caller is the Provable callback address
  for:
  - notes
- id: proof
  bytecode: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  has: 61140c565b60ff16151561098f57
  says: the callback runs the proof check and jumps to 0x98f when it fails
  for:
  - evidence-2
  - justification
  - what
- id: retry
  bytecode: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  has: 600e54600361010090910460ff1610156109ad5761091160016118e5565b6007805460ff19169055
  says: on a failed proof it asks again while fewer than 3 tries were made, then clears the game's running flag
  for:
  - evidence-2
  - what
- id: no-proxy
  storage: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: owner
  storage: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  slot: '0x5'
  is: '0x0000000000000000000000002debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  says: the owner (slot 5), checked by every owner function
  for:
  - action
- id: ownercode
  code: '0x2debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x2debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  is: 134
  says: the owner has sent transactions
  for:
  - action
- id: stopped
  call: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  data: '0x2014e5d1'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the game's running flag is off at the block
  for:
  - action
  - what
- id: betx
  call: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  data: '0xfef5ae43'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a bet from a plain address is refused
  for:
  - what
- id: start
  call: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  data: '0xe66dde380000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  is: 0x
  says: a simulated restart from the owner succeeds
  for:
  - action
- id: startx
  call: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  data: '0xe66dde380000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: anyone else is refused
  for:
  - action
- id: kill
  call: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  data: '0x092a5cce'
  from: '0x2debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  reverts: true
  says: the owner's shutdown, which ends in selfdestruct to the owner, reverts at the block (simulated)
  for:
  - action
  - whose
- id: fund
  call: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  data: '0x4d9b3735'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the owner's own deposit counter is zero
  for:
  - action
  - whose
- id: fundwd
  call: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  data: '0x155dd5ee0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  reverts: true
  says: the owner cannot withdraw from it
  for:
  - action
  - whose
- id: round
  call: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  data: '0x90835848'
  is: '0x000000000000000000000000000000000000000000000000016345785d8a0000'
  says: the current round records 0.1 ETH of bets
  for:
  - action
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  is: '40759000000000000'
  says: ETH held at the block
  for:
  - action
  - whose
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
- id: s3now
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x00004242181ac91013ba0201202f623f7240e8c5'
  is: '0x0000000000000000000000000000000000000000'
  says: a third Provable sender, 0x0000...e8c5, is unregistered too
  for:
  - notes
- id: snonce14m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 14000000
  says: first sender silent since before 2022
  for:
  - notes
- id: cbstop
  bytecode: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  has: 5b6007805461ff0019811690915560ff16156109b857
  says: at 0x8e2 the callback clears the queued flag and returns at once while the running flag (slot 7, low byte)
    is off
  for:
  - what
- id: slot7
  storage: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000100'
  says: not running, one Provable query still queued
  for:
  - what
- id: deposit
  bytecode: '0xf166415ca68929b315b25b0ada069fe317e39a0c'
  has: 63a26759cb
  says: the code has the owner's payable deposit function 0xa26759cb
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-f166415c-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified dice game: its only recovery gets a fixed 3,000 gas, no update path; a failed proof
    retries up to three times, then stops the game; play is stopped at the block (the owner can restart); Provable
    dormant. No ETH leaves today: the shutdown must repay 0.1 ETH of bets from 0.040759 ETH; the action has the
    owner add the 0.059241 ETH shortfall and run it: liveness. Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate).
    The first refuter''s objection (the action) was applied by the author; a second round agreed.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytes 606082015260208160808360006001610bb8f1 are the only call to 0x01 (3,000 gas); a failed proof (61140c565b60ff16151561098f57) retries thrice then stops play; no proxy or setter."
  claims: "632b1e65d31bc16f5b9bc159fed3875b5cc9f782471152457b78764838f7aeec"
related: []
---

## What happens

This round game draws winners from Provable random numbers whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 every proof fails. Play is stopped. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Bytecode](https://etherscan.io/address/0xf166415ca68929b315b25b0ada069fe317e39a0c#code) calls the ecrecover precompile with a constant 3,000 gas.
- [Bytecode](https://etherscan.io/address/0xf166415ca68929b315b25b0ada069fe317e39a0c#code): a failed proof re-queries up to three times, then stops the game; no winner is paid.

## Reviewer notes

### Mechanism

Unverified code (Oraclize randomDS API). __callback(bytes32,string,bytes) requires CALLER to equal the Provable callback address (revert at 0x8e1; target 0x8e2 is a JUMPDEST), clears the queued flag and, when the game runs, calls the proof check at 0x140c; a non-zero result jumps to 0x98f (a JUMPDEST), which re-queries while fewer than 3 tries were made and otherwise clears the running flag (slot 7, low byte). No CALLER branch skips the proof. The proof's signatures go through the only call to address 1 (offset 0x35dc: PUSH1 1, PUSH2 0x0bb8, CALL), a constant 3,000 gas, so under EIP-8151 no proof verifies and no round is drawn. No proxy and no setter change the gas or the proof check. At the block the running flag is off, bets are refused, and the owner (no code, 134 transactions) can restart play (simulated). No ETH leaves today: the owner's withdraw is capped by its zero deposit counter, and the shutdown 0x092a5cce, which repays the round's 0.1 ETH of recorded bets and then selfdestructs to the owner, reverts on the 0.040759 ETH balance; simulated with the balance raised to 0.1 ETH it succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: funds-locked by EIP-8151: the ETH is already stuck today, because the shutdown cannot repay 0.1 ETH of bets from 0.040759 ETH; the owner can cover the shortfall, so impact stays liveness.
- Ruled out: an update path for the gas: no proxy, the gas is a literal in the only recovery call, and no owner function changes the proof check.
- Ruled out: a wrong verdict: a failed proof re-queries or stops the game; no round is drawn on a bad number.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
