---
id: contract-31cb660a-fixed-gas-recovery
format: 2
title: A daily Provable random-number game's fixed-gas recovery halts it for good
status: confirmed
severity: CRITICAL
justification: The gas given to the proof check is a literal in code that is no proxy and has no setter or bypass
  for it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31cb660a3dce9d1d702e8aa6e881fc9e5cb2877d'
  code: decompiled
  code_url: code/0xb0f5c1bda6877cb9f2cc3d9a9273d16f9c2fcf1d625f98aa22b3a8c3634bca62.sol
  copies: 1
  upgradeable: 'no'
  admin: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
value:
  usd: 61
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: From 0xb0fd...4077, call withdrawEther(33784138496740500) to take out the 0.0338 ETH; the daily number stays
  dead.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x31cb660a3dce9d1d702e8aa6e881fc9e5cb2877d'
  has: 60208160808360006001610bb8f1
  says: a CALL to address 0x01 with a constant 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: proofrevert
  bytecode: '0x31cb660a3dce9d1d702e8aa6e881fc9e5cb2877d'
  has: 878787610ab7565b60ff161415156103c657600080fd5b612710
  says: the callback requires the proof check to return 0 and reverts otherwise, before it computes the number
  for:
  - evidence-1
  - justification
  - what
- id: cb3
  selector: '0x31cb660a3dce9d1d702e8aa6e881fc9e5cb2877d'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Provable callbacks with a proof
  for:
  - what
- id: wsel
  selector: '0x31cb660a3dce9d1d702e8aa6e881fc9e5cb2877d'
  fn: withdrawEther(uint256)
  says: the contract has withdrawEther
  for:
  - evidence-2
- id: oar
  storage: '0x31cb660a3dce9d1d702e8aa6e881fc9e5cb2877d'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the stored Provable resolver
  for:
  - what
- id: conn
  storage: '0x31cb660a3dce9d1d702e8aa6e881fc9e5cb2877d'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector
  for:
  - what
- id: date
  call: '0x31cb660a3dce9d1d702e8aa6e881fc9e5cb2877d'
  fn: currentDate()(uint256)
  is: '20180808'
  says: the last date for which a number was requested
  for:
  - what
- id: datenum
  call: '0x31cb660a3dce9d1d702e8aa6e881fc9e5cb2877d'
  fn: dateMapNumber(uint256)(uint256)
  args:
  - '20180808'
  is: '0'
  says: that date has no number
  for:
  - what
- id: no-proxy
  storage: '0x31cb660a3dce9d1d702e8aa6e881fc9e5cb2877d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: ownerstorage
  storage: '0x31cb660a3dce9d1d702e8aa6e881fc9e5cb2877d'
  slot: '0x5'
  is: '0x000000000000000000000000b0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  says: the stored owner
  for:
  - whose
- id: ownercode
  code: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - whose
- id: ownernonce
  nonce: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  is: 758
  says: the owner has sent transactions
  for:
  - whose
- id: withdraw-owner
  call: '0x31cb660a3dce9d1d702e8aa6e881fc9e5cb2877d'
  data: '0x3bed33ce0000000000000000000000000000000000000000000000000078067eb6240c94'
  from: '0xb0fd1b4b6adb95e03a6f9a88cd9830db56934077'
  is: 0x
  says: the owner can withdraw the whole balance, 33784138496740500 wei
  for:
  - action
  - evidence-2
  - whose
- id: withdraw-rand
  call: '0x31cb660a3dce9d1d702e8aa6e881fc9e5cb2877d'
  data: '0x3bed33ce0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another caller cannot
  for:
  - evidence-2
  - whose
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x31cb660a3dce9d1d702e8aa6e881fc9e5cb2877d'
  is: '33784138496740500'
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
- id: t-unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x00004242181ac91013ba0201202f623f7240e8c5'
  is: '0x0000000000000000000000000000000000000000'
  says: the third known Provable sender is not registered at the block
  for:
  - what
- id: t-n6m
  nonce: '0x00004242181ac91013ba0201202f623f7240e8c5'
  is: 0
  at: 6000000
  says: the third sender had sent nothing at block 6,000,000
  for:
  - what
- id: t-n62
  nonce: '0x00004242181ac91013ba0201202f623f7240e8c5'
  is: 70
  at: 6200000
  says: the third sender sent 70 transactions by block 6,200,000 (Aug 2018), when the game's last request (currentDate
    20180808) was made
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
- who: r-31cb660a-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified daily Provable game: its callback verifies the randomDS proof with a literal 3,000-gas
    ecrecover, no gas setter or proxy, so every proof reverts under EIP-8151; Provable''s senders, including the
    third one active when the game last ran in 2018, are silent and unregistered (dormant). The live owner withdraws
    the 0.0338 ETH: liveness. Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). The first refuter''s point
    (the third sender) was applied by the author; a second round agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x37da: CALL(3000, 0x01) in the proof check; no DELEGATECALL; node checks hold (EIP-1967 slot empty, currentDate 20180808 maps to 0)"
  claims: "730812a5709320e6eb89070f6334233a7af1da5ad0347476c1cbb732dd62d01b"
related: []
---

## What happens

It stores a Provable random number per date, checking each proof with a fixed 3,000-gas ecrecover; under EIP-8151 every proof fails and the callback reverts. Three known callback senders are unregistered today; two silent since 2022, the third active in 2018 when the game last ran.

## Evidence

- [Runtime code](https://etherscan.io/address/0x31cb660a3dce9d1d702e8aa6e881fc9e5cb2877d#code) calls precompile 0x01 with a constant 3,000 gas and reverts the callback when the proof fails.
- [withdrawEther](https://etherscan.io/address/0x31cb660a3dce9d1d702e8aa6e881fc9e5cb2877d#code) sends ETH to the owner only.

## Reviewer notes

### Mechanism

Unverified. The owner (slot 5) starts a Provable randomDS query for a date (selector 0x3902cd58, owner only, payable); the resolver is in slot 0 and the connector in slot 1, the addresses every Provable consumer on mainnet uses. The proof callback __callback(bytes32,string,bytes) requires the connector's cbAddress as sender, then requires the proof check to return 0 (else REVERT); the proof check recovers the Ledger signer with CALL(0x0bb8, 0x01, ...), a constant 3,000 gas. Under EIP-8151 a recovery costs up to 6,100 gas, so every proof fails and the callback reverts: dateMapNumber is never written again. The last requested date, currentDate 20180808, still maps to 0. The contract is no proxy (EIP-1967 slot empty) and no function sets the recovery's gas or skips the proof, so the feature is dead for good. The 0.0338 ETH (query-fee funding) leaves through withdrawEther, owner only, a transfer to the owner, an account with no code. The path is dormant, not closed for good: the connector's admin can register a callback sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas or the proof check: no proxy slot, no setter for the recovery's gas, no upgrade function in the decompiled code.
- Ruled out: a wrong verdict: a failed proof reverts the callback, so no false number is stored.
- Ruled out: locked funds: withdrawEther lets the live owner take the ETH; only the random-number feature is dead.
- Ruled out: closed for good: the owner can still request numbers and the Provable connector's admin can register a callback sender again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
