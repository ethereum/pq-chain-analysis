---
id: contract-336f3198-fixed-gas-recovery
format: 2
title: An unnamed Provable game's fixed 3,000-gas proof check stops its draws for good
status: confirmed
severity: CRITICAL
justification: The gas given to the proof's recovery is a literal in code that is no proxy and has no setter for
  it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x336f319875cac0677602ae46202e91f00fdf27c4'
  code: decompiled
  code_url: code/0xaebc02f44af9ff37be5fa4b612f1b29bb7f0b3c0c811331dfa0f71dc5844ca26.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xa161cf71682a3fe6bde042695af12cc0c0e5dcc7'
value:
  usd: 172
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call 0x41c0e1b5 from the owner account to send the 0.096 ETH to the owner; draws can no longer get a Provable
  random number.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x336f319875cac0677602ae46202e91f00fdf27c4'
  has: 60208160808360006001610bb8f1
  says: a CALL to address 0x01 with a constant 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: cb
  bytecode: '0x336f319875cac0677602ae46202e91f00fdf27c4'
  has: 38bbfa50
  says: the Provable proof callback selector __callback(bytes32,string,bytes)
  for:
  - what
- id: no-proxy
  storage: '0x336f319875cac0677602ae46202e91f00fdf27c4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0'
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: closed
  call: '0x336f319875cac0677602ae46202e91f00fdf27c4'
  data: '0x722fed7e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no game is open at the block
  for:
  - whose
- id: kill-owner
  call: '0x336f319875cac0677602ae46202e91f00fdf27c4'
  data: '0x41c0e1b5'
  from: '0xa161cf71682a3fe6bde042695af12cc0c0e5dcc7'
  is: 0x
  says: the owner can self-destruct the contract to itself
  for:
  - action
  - evidence-2
  - whose
- id: kill-rand
  call: '0x336f319875cac0677602ae46202e91f00fdf27c4'
  data: '0x41c0e1b5'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: sender is not owner
  says: another caller cannot
  for:
  - evidence-2
  - whose
- id: owner
  storage: '0x336f319875cac0677602ae46202e91f00fdf27c4'
  slot: '0x0'
  is: '0x000000000000000000000000a161cf71682a3fe6bde042695af12cc0c0e5dcc7'
  says: the stored owner
  for:
  - notes
- id: owner-code
  code: '0xa161cf71682a3fe6bde042695af12cc0c0e5dcc7'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: owner-nonce
  nonce: '0xa161cf71682a3fe6bde042695af12cc0c0e5dcc7'
  is: 141
  says: the owner has sent transactions
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x336f319875cac0677602ae46202e91f00fdf27c4'
  is: '95566873580620750'
  says: ETH held at the block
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
- who: r-336f3198, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: 'agree: action (not wrong, incomplete): the owner can also pay chosen tickets of the current game without
    any proof through 0x324556ab; it is no update path and restores no draw, so the CRITICAL rating stands'
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Provable game: the proof''s recovery gets a fixed 3,000 gas, no proxy or gas setter,
    so no draw gets a number under EIP-8151; Provable dormant; no game open at the block; the owner takes the 0.096
    ETH with 0x41c0e1b5. The owner-only payout 0x324556ab pays tickets the owner picks without a proof; it brings
    no draw back, so it is not an update path. Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). Refuter
    agreed (it noted the action could also name that payout).'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x5ae9: CALL(3000, 0x01) in the proof check; one SELFDESTRUCT behind the owner (0x41c0e1b5), as the card says; node checks hold"
  claims: "453c5a4c7b6272343b69d2e5a1e1764bff2033a1314715a69dfb769cd003cf29"
related: []
---

## What happens

This unverified game checks each Provable random proof with a fixed 3,000-gas ecrecover; under EIP-8151 every proof fails and no draw gets a number. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0x336f319875cac0677602ae46202e91f00fdf27c4#code) calls precompile 0x01 with a constant 3,000 gas.
- [0x41c0e1b5](https://etherscan.io/address/0x336f319875cac0677602ae46202e91f00fdf27c4#code) self-destructs to the owner and reverts for anyone else.

## Reviewer notes

### Mechanism

Unverified, read from decompiled code and bytecode. The owner (slot 0, also drawer and fee receiver) starts a game, players buy tickets, endGame asks Provable for randomDS randomness; the proof callback (0x38bbfa50) checks the sender through the connector's cbAddress, then verifies the proof, recovering signers with CALL(0x0bb8, 0x01, ...), a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, so every proof fails and the game gets no winning numbers. No proxy slot, no setter for the gas or the proof check, no other randomness source. At the block no game is open (0x722fed7e returns false). The owner, an account with no code that has sent 141 transactions, can self-destruct the contract to itself (0x41c0e1b5), which moves the whole balance. Provable's callback path is dormant, not closed for good: the connector's admin can register a callback sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas or the proof: no EIP-1967 slot, no setter around the recovery in the decompiled code.
- Ruled out: locked funds: the owner's 0x41c0e1b5 moves the whole balance.
- Ruled out: owner payout 0x324556ab pays winners the owner names; it does not supply random numbers, so it is no switch away from the proof check.
- Ruled out: the format-1 card 336f3198-fixed-gas-recovery on this address is the old claim this card replaces.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
