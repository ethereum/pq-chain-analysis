---
id: contract-6a64f8fc-fixed-gas-recovery
format: 2
title: Bonfire random source's fixed 3,000-gas Provable proof check fails
status: candidate
severity: LOW
justification: The gas is a literal here, but the Bonfire main contract's live owner can switch its random source
  in one call.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  code: decompiled
  code_url: code/0x1a7169df14fcbc8db5a4f22fe7b660a596e98277c11edac9022a8f1c630ad07f.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
value:
  usd: 17
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: From the owner account, point the Bonfire main contract at a random source whose proof check forwards all
  gas, with 0x9b4ecae4.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  has: 60808360006001610bb8f1
  says: a CALL to address 0x01 with a constant 3,000 (0x0bb8) gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-other
  bytecode: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  has: 60015afa
  absent: true
  says: no all-gas STATICCALL to 0x01 elsewhere
  for:
  - evidence-1
  - what
- id: ledger
  bytecode: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  has: 7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8
  says: the code holds Provable's Ledger root public key
  for:
  - what
- id: proofrevert
  bytecode: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  has: 50726f6f66204e4f5420736174697366696564
  says: the code carries the revert reason 'Proof NOT satisfied'
  for:
  - evidence-1
  - what
- id: bonfire
  bytecode: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  has: 426f6e66697265206d61696e
  says: its revert reasons name the 'Bonfire main' contract
  for:
  - what
- id: cb3
  selector: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Provable callbacks with a proof
  for:
  - what
- id: oar
  storage: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the stored Provable resolver
  for:
  - what
- id: conn
  storage: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector
  for:
  - what
- id: no-proxy
  storage: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: cbtx
  tx: '0x0ad61cfe9e6d04e41da02344c3cb99d7a4ce41dd427450977f7945581fa3b93c'
  ok: true
  says: a proof callback (0x38bbfa50) to this contract in 2018
  to: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  is: '9478377898174700'
  says: about 0.0095 ETH held at the block
  for:
  - evidence-3
  - whose
- id: owner
  call: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  data: '0x8da5cb5b'
  is: '0x00000000000000000000000063a2fa3d59c37683c779302d82efe8bf46ee29b1'
  says: the owner
  for:
  - evidence-2
  - justification
  - whose
- id: ownercode
  code: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
- id: ownernonce
  nonce: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  is: 67
  says: the owner has sent transactions
  for:
  - justification
- id: wd-owner
  call: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  data: '0x3ccfd60b'
  from: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  is: 0x
  says: the owner can withdraw the balance with 0x3ccfd60b
  for:
  - evidence-3
  - whose
- id: wd-plain
  call: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  data: '0x3ccfd60b'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: sender is not the owner
  says: another caller cannot
  for:
  - evidence-3
  - whose
- id: locked
  call: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  data: '0xe6810798'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the random-number getter is locked at the block
  for:
  - evidence-3
- id: grn-owner
  call: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  data: '0xdbdff2c1'
  from: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  reverts_with: Random number getter is NOT unlocked
  says: a new request reverts at the block until the getter is unlocked
  for:
  - evidence-3
- id: main
  call: '0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  fn: mainContractAddress()(address)
  is: '0x600714d86f71b8810c397c451c6b78900300f10e'
  says: the Bonfire main contract this address delivers to
  for:
  - evidence-2
  - justification
- id: mcsrc16
  storage: '0x600714d86f71b8810c397c451c6b78900300f10e'
  slot: '0x10'
  is: '0x0000000000000000000000006a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  says: the main contract stores this address as its random source
  for:
  - evidence-2
  - justification
- id: mcsrc17
  storage: '0x600714d86f71b8810c397c451c6b78900300f10e'
  slot: '0x11'
  is: '0x0000000000000000000000006a64f8fc5d2afa0dbacee0716dff1a1d62875ff8'
  says: and again in slot 0x11
  for:
  - justification
- id: mcread
  bytecode: '0x600714d86f71b8810c397c451c6b78900300f10e'
  has: 639bad2b95
  says: the main contract calls getRandomNumberArray on its source
  for:
  - evidence-2
- id: mcowner
  storage: '0x600714d86f71b8810c397c451c6b78900300f10e'
  slot: '0xe'
  is: '0x00000000000000000000000063a2fa3d59c37683c779302d82efe8bf46ee29b1'
  says: 'the main contract''s owner check reads slot 0x0e: the same owner'
  for:
  - action
  - evidence-2
  - justification
- id: mcset-code
  bytecode: '0x600714d86f71b8810c397c451c6b78900300f10e'
  has: 5b80601160006101000a81548173ffffffffffffffffffffffffffffffffffffffff0219169083
  says: after the owner check, the setter writes the new source address to slot 0x11 (then copies it to slot 0x10)
  for:
  - action
  - justification
- id: mcset-owner
  call: '0x600714d86f71b8810c397c451c6b78900300f10e'
  data: '0x9b4ecae40000000000000000000000002222222222222222222222222222222222222222'
  from: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  is: 0x
  says: the owner can call the setter 0x9b4ecae4 with a new source address
  for:
  - action
  - evidence-2
  - justification
- id: mcset-plain
  call: '0x600714d86f71b8810c397c451c6b78900300f10e'
  data: '0x9b4ecae40000000000000000000000002222222222222222222222222222222222222222'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: sender is not the owner
  says: another caller cannot
  for:
  - action
  - evidence-2
  - justification
- id: mcbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x600714d86f71b8810c397c451c6b78900300f10e'
  is: '0'
  says: the main contract holds no ETH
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
- who: r-6a64f8fc, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Bonfire''s random source: the proof recovers with a fixed 3,000 gas and a failed proof reverts;
    the live owner of the Bonfire main contract can point it at another source with 0x9b4ecae4 (any address), a
    path without the recovery: LOW by the PQ-14 rule. Re-rated MEDIUM to LOW. Refuter agreed.'
related: []
---

## What happens

Bonfire's random-number contract checks each Provable proof with a fixed 3,000-gas ecrecover; under EIP-8151 every proof fails and the callback reverts, so no number is delivered. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8#code) calls precompile 0x01 with a constant 3,000 gas and reverts with 'Proof NOT satisfied'.
- [The Bonfire main contract](https://etherscan.io/address/0x600714d86f71b8810c397c451c6b78900300f10e#code) reads numbers from this address; its owner, also this one's, can switch the source.
- [The contract](https://etherscan.io/address/0x6a64f8fc5d2afa0dbacee0716dff1a1d62875ff8#code) is idle: its getter is locked, and its 0.0095 ETH pays query fees that the owner alone can withdraw.

## Reviewer notes

### Mechanism

Unverified. Slot 0 holds the Provable resolver, slot 1 the connector, slot 5 the owner, slot 6 the Bonfire main contract. getRandomNumber (0xdbdff2c1, owner only, payable) sends a randomDS query once the getter is unlocked; the main contract unlocks a clearing step (0xaa44ea00) and the owner's clearMapping re-opens the getter. The proof callback (0x38bbfa50) requires msg.sender == cbAddress() and the unlocked getter, verifies the Ledger proof and reverts with 'Proof NOT satisfied' when it fails. Every recovery goes through one CALL(0x0bb8, 0x01, ...), a constant 3,000 gas; no all-gas STATICCALL to 0x01. Under EIP-8151 that call fails, so every proof callback reverts and no number reaches getRandomNumberArray, which the main contract reads. This contract has no proxy slot and no setter for the gas. The main contract keeps its source in slots 0x10 and 0x11; its function 0x9b4ecae4 checks msg.sender against slot 0x0e (the same owner, an account with no code that has sent transactions) and writes a new source address there, so one owner call moves the consumer off this check. The owner can also withdraw this contract's ETH (0x3ccfd60b).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: CRITICAL for want of an update path: the consumer's owner can replace this source with 0x9b4ecae4 on the main contract.
- Ruled out: a direct path past the recovery: the callback's only CALLER comparison is against the connector's cbAddress(); the rest are owner and main-contract checks.
- Ruled out: others' funds: no deposit or bet here; the ETH pays the owner's query fees and the main contract holds no ETH.
- Ruled out: a third or fourth Provable sender: the 2018 callback came from 0x000042425e06b0b1e8e20a811c91d6864608324b, one of the two known senders.
- Ruled out: the fixed Ledger key as its own issue: it is checked only inside this fixed-gas recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
