---
id: abclottocontroller-b3030869-fixed-gas-recovery
format: 2
title: abcLotto's retired controller fails every draw proof on its fixed 3,000 gas
status: confirmed
severity: LOW
justification: The lotto's resolver owner, a live account, picks its controller in one call; today not this one.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb3030869cb6f67502ce592be2419bb948448bf56'
  name: abcLottoController
  code: verified
  code_url: https://etherscan.io/address/0xb3030869cb6f67502ce592be2419bb948448bf56#code
  copies: 1
  admin: '0x13882253f57002f620e00bce7ed5a6382398bb0d'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: From 0x15eb...8f0f, keep the lotto's controller off this contract, or name one that gives ecrecover enough
  gas, before EIP-8151.
evidence_level: source
checks:
- id: gas
  source: '0xb3030869cb6f67502ce592be2419bb948448bf56'
  file: abcLottoController.sol
  line: 1185
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: every recovery calls the precompile with a fixed 3,000 gas
  for:
  - evidence-1
  - what
- id: gasbc
  bytecode: '0xb3030869cb6f67502ce592be2419bb948448bf56'
  has: 6001610bb8f1
  says: the runtime code calls address 1 with a constant 3,000 gas
  for:
  - notes
- id: setproof
  source: '0xb3030869cb6f67502ce592be2419bb948448bf56'
  file: abcLottoController.sol
  line: 1397
  has: oraclize_setProof(proofType_Ledger);
  says: the Ledger proof type is set in code; no function changes it
  for:
  - notes
- id: no-proxy
  storage: '0xb3030869cb6f67502ce592be2419bb948448bf56'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: netname
  storage: '0xb3030869cb6f67502ce592be2419bb948448bf56'
  slot: '0x2'
  is: '0x6574685f6d61696e6e6574000000000000000000000000000000000000000016'
  says: the network name the proof is checked against is eth_mainnet, so a proof can pass today
  for:
  - notes
- id: myconn
  storage: '0xb3030869cb6f67502ce592be2419bb948448bf56'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector is 0x3dbd...fcf6
  for:
  - notes
- id: cb
  source: '0xb3030869cb6f67502ce592be2419bb948448bf56'
  file: abcLottoController.sol
  line: 1412
  has: if (msg.sender != oraclize_cbAddress()) revert();
  says: only the Provable callback sender can deliver a draw
  for:
  - what
- id: verify
  source: '0xb3030869cb6f67502ce592be2419bb948448bf56'
  file: abcLottoController.sol
  line: 1422
  has: if (oraclize_randomDS_proofVerify__returnCode(_queryId, _result, _proof) != 0)
  says: the proof is checked before the numbers are used
  for:
  - evidence-1
  - what
- id: retry
  source: '0xb3030869cb6f67502ce592be2419bb948448bf56'
  file: abcLottoController.sol
  lines:
  - 1425
  - 1426
  has: drawCore();
  says: a failed proof starts another paid query instead of setting the jackpot
  for:
  - evidence-1
  - what
- id: drawsrc
  source: '0xb3030869cb6f67502ce592be2419bb948448bf56'
  file: abcLottoController.sol
  lines:
  - 1383
  - 1384
  has: lotto.draw();
  says: draw moves the lotto to its draw period and queries Provable
  for:
  - what
  - whose
- id: lotres
  call: '0xad4769638175f3737ce994d9df9636df8ac80432'
  fn: resolver()(address)
  is: '0xde4413799c73a356d83ace2dc9055957c0a5c335'
  says: the lotto's resolver
  for:
  - notes
- id: lotctl
  call: '0xad4769638175f3737ce994d9df9636df8ac80432'
  fn: controller()(address)
  is: '0x15ebb02f39563675fd255d34b8c03650373a8f0f'
  says: the lotto's controller at the block is 0x15eb...8f0f, not this contract
  for:
  - action
  - justification
  - what
- id: resctl
  call: '0xde4413799c73a356d83ace2dc9055957c0a5c335'
  fn: getControllerAddress()(address)
  is: '0x15ebb02f39563675fd255d34b8c03650373a8f0f'
  says: the resolver names 0x15eb...8f0f as controller
  for:
  - action
  - justification
  - what
- id: resaddr
  call: '0xde4413799c73a356d83ace2dc9055957c0a5c335'
  fn: getAddress()(address)
  is: '0xad4769638175f3737ce994d9df9636df8ac80432'
  says: the resolver names the lotto this controller drives
  for:
  - notes
- id: resowner
  call: '0xde4413799c73a356d83ace2dc9055957c0a5c335'
  fn: getOwner()(address)
  is: '0x15ebb02f39563675fd255d34b8c03650373a8f0f'
  says: the resolver's owner is 0x15eb...8f0f
  for:
  - action
  - justification
- id: rocode
  code: '0x15ebb02f39563675fd255d34b8c03650373a8f0f'
  is: empty
  says: the resolver's owner is an account with no code
  for:
  - action
  - justification
- id: ronoce
  nonce: '0x15ebb02f39563675fd255d34b8c03650373a8f0f'
  is: 117
  says: the resolver's owner has sent transactions
  for:
  - action
  - justification
- id: setctl
  call: '0xde4413799c73a356d83ace2dc9055957c0a5c335'
  fn: setControllerAddress(address)()
  args:
  - '0xb3030869cb6f67502ce592be2419bb948448bf56'
  from: '0x15ebb02f39563675fd255d34b8c03650373a8f0f'
  is: ''
  says: the resolver's owner can name any controller, this contract included, with one call
  for:
  - action
  - justification
- id: setctlx
  call: '0xde4413799c73a356d83ace2dc9055957c0a5c335'
  fn: setControllerAddress(address)()
  args:
  - '0xb3030869cb6f67502ce592be2419bb948448bf56'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: anyone else is refused
  for:
  - notes
- id: freeze15
  call: '0xad4769638175f3737ce994d9df9636df8ac80432'
  fn: freeze()()
  from: '0x15ebb02f39563675fd255d34b8c03650373a8f0f'
  is: ''
  says: the lotto accepts controller calls from 0x15eb...8f0f
  for:
  - justification
  - what
- id: drawx
  call: '0xb3030869cb6f67502ce592be2419bb948448bf56'
  fn: draw()()
  from: '0x13882253f57002f620e00bce7ed5a6382398bb0d'
  reverts: true
  says: this contract's draw, called by its owner, reverts at the block
  for:
  - what
- id: lotbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xad4769638175f3737ce994d9df9636df8ac80432'
  is: '286551764820000000'
  says: the lotto holds 0.28655 ETH
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb3030869cb6f67502ce592be2419bb948448bf56'
  is: '109923963917900'
  says: this contract holds 0.0001099 ETH for Provable fees
  for:
  - whose
- id: xfersrc
  source: '0xb3030869cb6f67502ce592be2419bb948448bf56'
  file: abcLottoController.sol
  lines:
  - 1514
  - 1515
  has: to.transfer(amount);
  says: the owner's transfer sends ETH below the balance anywhere
  for:
  - whose
- id: xfer
  call: '0xb3030869cb6f67502ce592be2419bb948448bf56'
  fn: transfer(address,uint256)()
  args:
  - '0x13882253f57002f620e00bce7ed5a6382398bb0d'
  - '109923963917899'
  from: '0x13882253f57002f620e00bce7ed5a6382398bb0d'
  is: ''
  says: the owner can take all but 1 wei
  for:
  - whose
- id: cbtx
  tx: '0x770af54ef94447435e87399a0842db6cafdb20e13b37062ef5051cc6e266f31b'
  to: '0xb3030869cb6f67502ce592be2419bb948448bf56'
  ok: true
  says: a callback from Provable's sender 0x0000...324b at block 6,590,704 succeeded
  for:
  - evidence-2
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
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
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
- who: r-b3030869, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: abcLottoController (verified): its draws recover with a fixed 3,000 gas, but the lotto now takes
    draws from the resolver''s owner 0x15eb...8f0f (a plain account) directly, so the same act stays open by another
    path; that owner could reinstate this controller with setControllerAddress (dormant): LOW by the PQ-14 rule.
    Re-rated MEDIUM to LOW. Refuter agreed.'
related: []
---

## What happens

This controller draws abcLotto's numbers from a Provable random number whose proof gives ecrecover a fixed 3,000 gas; under EIP-8151 every proof fails and it only re-queries. The lotto now takes draws from 0x15eb...8f0f directly; Provable's known senders, silent since early 2022, are unregistered.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xb3030869cb6f67502ce592be2419bb948448bf56#code) calls address 1 with 3,000 gas; a failed proof starts a new paid query.
- Provable's known sender answered a [draw](https://etherscan.io/tx/0x770af54ef94447435e87399a0842db6cafdb20e13b37062ef5051cc6e266f31b) here in 2018.

## Reviewer notes

### Mechanism

draw (line 1377) calls lotto.draw() and drawCore, which sends a Provable random query paid from this contract's balance. __callback (line 1410) requires the connector's cbAddress(); callbackCore1 runs oraclize_randomDS_proofVerify__returnCode, whose verifySig recovers the Ledger session signatures with safer_ecrecover, giving address 1 a literal 3,000 gas (line 1185). Under EIP-8151 the proof fails, VerifyRandomProofFail is emitted and drawCore queries again (lines 1422-1426) until the balance cannot pay; the jackpot is never set. No proxy, no gas setter. The lotto 0xad47...0432 reads its controller from resolver 0xde44...c335 on every controller call (abcInterface); at the block both name 0x15eb...8f0f, the resolver's owner, so lotto.draw() from this contract reverts and the draws run without it. setControllerAddress, called by that live owner, would route the lotto back here: the path is dormant, not closed, and the same owner can name a controller that works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: CRITICAL (no update path): the lotto trusts whichever controller its resolver names, and the resolver's live owner sets it with one call (simulated); today it names 0x15eb...8f0f itself.
- Ruled out: Not-affected (closed for good): setControllerAddress can route the lotto back to this contract, and the connector's admin can register a callback sender.
- Ruled out: Not-affected (proof can never pass): slot 2 holds eth_mainnet.
- Ruled out: Locked player funds here: this contract holds only its Provable fee balance; the players' 0.28655 ETH pool sits in the lotto, which another controller can draw.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
