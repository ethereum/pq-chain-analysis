---
id: contract-fdb988de-fixed-gas-recovery
format: 2
title: 'Provable random-number contract stops at EIP-8151: fixed 3,000-gas proof check'
status: confirmed
severity: CRITICAL
justification: 'The 3,000 gas is a constant: no proxy, no upgrade function, and the bet always asks for a Ledger
  proof.'
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfdb988de142cb0bb7eaaff108846007ba88e9f8c'
  code: decompiled
  code_url: code/0xf5bbb2b0396962a0255119700727ca1ab26eea8e810086578fa30d561d1c0606.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xb67ef49d226d6d951c36da713ea882a47d19d1ff'
value:
  usd: 424
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Request randomness from a new contract before EIP-8151; this one's gas is fixed and no function pays out
  its 0.2349 ETH.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xfdb988de142cb0bb7eaaff108846007ba88e9f8c'
  has: 60006001610bb8f1
  says: the deployed code calls address 0x01 with a constant 0x0bb8 (3,000) gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ledger
  bytecode: '0xfdb988de142cb0bb7eaaff108846007ba88e9f8c'
  has: 7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8
  says: the code holds Provable's fixed Ledger public key, checked in the proof
  for:
  - evidence-1
  - what
- id: prooftype
  bytecode: '0xfdb988de142cb0bb7eaaff108846007ba88e9f8c'
  has: 7f3000000000000000000000000000000000000000000000000000000000000000
  says: the bet asks for proof type 0x30 (Ledger), a constant in the code
  for:
  - justification
  - what
- id: cbsel
  bytecode: '0xfdb988de142cb0bb7eaaff108846007ba88e9f8c'
  has: 63c281d19e
  says: the callbacks ask the connector for cbAddress() and accept only that sender
  for:
  - what
- id: oar
  storage: '0xfdb988de142cb0bb7eaaff108846007ba88e9f8c'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the contract uses Provable's mainnet resolver 0x1d3b...06ed
  for:
  - what
- id: owner
  call: '0xfdb988de142cb0bb7eaaff108846007ba88e9f8c'
  fn: owner()(address)
  is: '0xb67ef49d226d6d951c36da713ea882a47d19d1ff'
  says: the owner is 0xb67e...d1ff
  for:
  - whose
- id: ownerslot
  storage: '0xfdb988de142cb0bb7eaaff108846007ba88e9f8c'
  slot: '0x5'
  is: '0x000000000000000000000000b67ef49d226d6d951c36da713ea882a47d19d1ff'
  says: the owner is stored in slot 5, the slot the owner checks read
  for:
  - whose
- id: ownercode
  code: '0xb67ef49d226d6d951c36da713ea882a47d19d1ff'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: ownernonce
  nonce: '0xb67ef49d226d6d951c36da713ea882a47d19d1ff'
  is: 15
  says: the owner has sent 15 transactions
  for:
  - notes
- id: betplain
  call: '0xfdb988de142cb0bb7eaaff108846007ba88e9f8c'
  data: '0x11610c25'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: a plain address cannot place a bet; the bet function checks the owner
  for:
  - what
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfdb988de142cb0bb7eaaff108846007ba88e9f8c'
  is: '234915241307996100'
  says: the contract holds 0.2349 ETH
  for:
  - action
- id: no-transfer
  bytecode: '0xfdb988de142cb0bb7eaaff108846007ba88e9f8c'
  has: 6108fc
  absent: true
  says: the code has no 2,300-gas transfer or send
  for:
  - action
- id: no-proxy
  storage: '0xfdb988de142cb0bb7eaaff108846007ba88e9f8c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xfdb988de142cb0bb7eaaff108846007ba88e9f8c'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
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
- who: r-fdb988de, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Provable game (only the owner bets): the proof check gives the recovery a fixed 3,000
    gas, no update path; Provable dormant (senders silent since early 2022, unregistered). The 0.2349 ETH leaves
    only as Provable fees, today too: liveness. Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate: decompiled
    code). Refuter agreed.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytes 60006001610bb8f1 are the only call to 0x01, a literal 3,000 gas in the Ledger proof check, and the bet always sets proof type 0x30; no proxy, upgrade or proof setter."
  claims: "bdcd75e3e3ae0b4d2529ad8d413c719f75d611478a5b0e695330ef4a1d408001"
related: []
---

## What happens

Each owner bet asks Provable for random bytes; the proof's signature check gets a fixed 3,000 gas, so under EIP-8151 every proof fails and no result is emitted. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- The [deployed code](https://etherscan.io/address/0xfdb988de142cb0bb7eaaff108846007ba88e9f8c#code) calls the ecrecover precompile with a constant 3,000 gas inside the Ledger proof check.

## Reviewer notes

### Mechanism

Unverified code (Oraclize randomDS consumer, read from the decompiler and the disassembly). The bet function (0x11610c25) requires the owner (slot 5), sets proof type 0x30 (Ledger, constant) and sends a random query. The callbacks (0x27dc297e, 0x38bbfa50) require msg.sender to equal the connector's cbAddress(), then verify the Ledger proof; a passed proof emits newRandomValue and a result event, a failed one emits proofFailed. The proof check recovers signatures through the only call to address 0x01 in the code, PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL (byte 10,904). Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so that call fails for every proof. The owner can change the bet limits, fees and owner (updateGameSpecifics, updateMaxMinComparables, updateOwner, setGasPrice), none of which touches the gas or the proof type.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: 0x0bb8 is a literal, the EIP-1967 slot is empty, the code has no upgradeTo and no DELEGATECALL, and the proof type is a constant pushed in the bet function.
- Ruled out: a direct path past the proof: every CALLER comparison is with the owner (slot 5) or with the connector's cbAddress; none skips the proof check.
- Ruled out: funds locked by EIP-8151: the code has no ETH exit besides Provable query fees (no 2,300-gas transfer, no value call to the owner, no SELFDESTRUCT), so the 0.2349 ETH cannot leave today either; impact stays liveness.
- Ruled out: the fixed-signer row on this address: the fixed Ledger key is checked only inside this 3,000-gas recovery, so this card covers it.
- Ruled out: The path is dormant, not closed for good: the connector's admin can register a callback sender again; no call reached the contract in the 90 days to the block. A bet from the owner also reverts in a call at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
