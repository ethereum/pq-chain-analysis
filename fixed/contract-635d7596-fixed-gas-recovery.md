---
id: contract-635d7596-fixed-gas-recovery
format: 2
title: A Provable random-number example's fixed 3,000-gas proof check stops it for good
status: confirmed
severity: CRITICAL
justification: The gas given to the proof check is a literal; the contract is no proxy and has no owner or setter.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x635d75967707f968101cdc3259461deff3ff0bbe'
  code: decompiled
  code_url: code/0x7121a358d05e131ffa0c611dc217c0cb543cfd575dbc29770b1e22e4846c53d9.sol
  copies: 3
  family: 7954d619cf6c1f40c3e632e6aac31116
  upgradeable: 'no'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Take random numbers from a new deployment whose proof check forwards all gas to the recovery.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x635d75967707f968101cdc3259461deff3ff0bbe'
  has: 60208160808360006001610bb8f1
  says: a CALL to address 0x01 with a constant 3,000 (0x0bb8) gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-other
  bytecode: '0x635d75967707f968101cdc3259461deff3ff0bbe'
  has: 60015afa
  absent: true
  says: no all-gas STATICCALL to 0x01 elsewhere
  for:
  - justification
  - what
- id: no-other-call
  bytecode: '0x635d75967707f968101cdc3259461deff3ff0bbe'
  has: 60015af1
  absent: true
  says: no all-gas CALL to 0x01 elsewhere
  for:
  - justification
  - what
- id: no-proxy
  storage: '0x635d75967707f968101cdc3259461deff3ff0bbe'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: no-owner
  selector: '0x635d75967707f968101cdc3259461deff3ff0bbe'
  fn: owner()
  absent: true
  says: no owner()
  for:
  - notes
- id: no-withdraw
  selector: '0x635d75967707f968101cdc3259461deff3ff0bbe'
  fn: withdraw()
  absent: true
  says: no withdraw()
  for:
  - notes
- id: upd
  selector: '0x635d75967707f968101cdc3259461deff3ff0bbe'
  fn: update()
  says: update() is the public entry that requests a random number
  for:
  - what
- id: cb3
  selector: '0x635d75967707f968101cdc3259461deff3ff0bbe'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Provable callbacks with a proof
  for:
  - what
- id: key
  bytecode: '0x635d75967707f968101cdc3259461deff3ff0bbe'
  has: 7fb956469c5c9b89
  says: the fixed Oraclize Ledger root key is in the code
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x635d75967707f968101cdc3259461deff3ff0bbe'
  is: '1341672152732100'
  says: ETH held at the block
  for:
  - notes
  - whose
- id: disp
  bytecode: '0x635d75967707f968101cdc3259461deff3ff0bbe'
  has: 806327dc297e1461003957806338bbfa501461010b578063a2e6204514610274575b600080fd
  says: the dispatcher knows only the two callbacks and update(); any other call reverts
  for:
  - action
  - justification
- id: oar
  storage: '0x635d75967707f968101cdc3259461deff3ff0bbe'
  slot: '0x1'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the stored Provable resolver
  for:
  - notes
- id: conn
  storage: '0x635d75967707f968101cdc3259461deff3ff0bbe'
  slot: '0x0'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector
  for:
  - notes
- id: callerrevert
  bytecode: '0x635d75967707f968101cdc3259461deff3ff0bbe'
  has: 161461030057600080fd
  says: the only CALLER comparison (with cbAddress) reverts on mismatch and continues at 0x300, into the proof check
  for:
  - notes
- id: cbtx
  tx: '0x68c2b3c183483a44cf6e09275b37559c0d5dd0aa376211143cac03401305dab7'
  to: '0x635d75967707f968101cdc3259461deff3ff0bbe'
  ok: true
  says: a proof callback to this contract, sent by Provable's second known sender 0x0000...324b
  for:
  - evidence-2
  - what
- id: badproof
  call: '0x635d75967707f968101cdc3259461deff3ff0bbe'
  data: '0x38bbfa50f674a7fd8f55a7e57f4617a0e06428da6964ab19ba081b0d44a3b576e7f57750000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000007ccd9943a68cd310000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c14c50010498c36fc999f7a37ffffe7e4207142d9f708b96f190cfaed75133dba388ac694c2f6db039f926344c918a1d96142a95c332a5403b21e94953a9c75bc27d4290a33044022003bd07a86cb31b9beabbeefa55f9343fdff77afd840da1a43a7149483c2e70d1022004f86513ff6689c5553599ccc60da62e063411e484e250545f844a0ba3d1e57ffd94fa71bc0ba10d39d464d0d8f465efeef0a2764e3887fcc9df41ded20f505cc89c37976568937155f49a60fff69fe562787e69154dfd3e20f2fa844a07d7910000000000000000072abf363460fd30150b657af0f5c4e831c896b422266c4fbf050ff8f0baf2e10031440220216329ff587031618e0d62b81228e6f97d357fe64332d5ea11768ee949203a5102202c9061250dc928498724721e7b3f3fac620bc458668464d878212c211a256f8004745d645715d370fdcaf3bdd2ecdbd8efbcfb51e033dea17f3296ab066b524c0b958d8293c0113d0753bb964cd4eaaf38b88dbeac0ffc3059b4ea3ffd36a32c8030450221008950c8f7422eeacde4a5904c0d02add9678d99c0691c0f5989d11ffe0596db2b022053f4edb33cdfd88f74b882fa83ce68d99014c6a63f78e11fa1852653bd2c99fc00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 8986100
  is: 0x
  says: a corrupted proof, replayed a block earlier when the sender was registered, returns without reverting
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
  says: the same count at block 12,000,000 (2021-03-08)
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
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-635d7596, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Provable example (a family of 3 copies): the proof recovers with a fixed 3,000 gas,
    no update path; answered in 2019 by the second known sender (dormant). Re-rated MEDIUM to CRITICAL by the PQ-14
    rule (candidate). Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x2e2c: the only call to 0x01 is CALL(3000); no owner or DELEGATECALL; node checks hold"
  claims: "0a50bd8505593d75b007eb5e220256fa0c7ac22606559f0575e11dc884023000"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=operator holds: ETH held at the block, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "d85581b5c88e41e2ffa91f02045768bc2f548820f399a182d9cc8d9b339271de"
related: []
---

## What happens

This unverified code requests Provable randomness via update() and checks each proof with a fixed 3,000-gas ecrecover; under EIP-8151 every proof fails and no number arrives. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0x635d75967707f968101cdc3259461deff3ff0bbe#code) calls precompile 0x01 with a constant 3,000 gas.
- [A 2019 proof callback](https://etherscan.io/tx/0x68c2b3c183483a44cf6e09275b37559c0d5dd0aa376211143cac03401305dab7) came from Provable's second known sender.

## Reviewer notes

### Mechanism

Unverified; the dispatcher knows three selectors: update() (0xa2e62045, payable) and the two Provable __callback variants; any other call reverts, so ETH arrives only through update(). update() reads the connector through the resolver and sends a randomDS query whose fee goes to the connector; an eth_call of update() from a plain address with 1 ETH succeeds at the block, without ETH it reverts (the contract's balance does not cover the fee). The proof callback (0x38bbfa50) requires msg.sender == cbAddress() (revert on mismatch, the only CALLER comparison, landing at 0x300, a JUMPDEST), then verifies the Ledger proof with the return-code check: a failed proof returns without emitting the number (an eth_call of the real callback with one proof byte flipped, a block before it was mined, returns without reverting). Every recovery in the proof goes through one CALL(0x0bb8, 0x01, ...), a constant 3,000 gas; there is no all-gas CALL or STATICCALL to 0x01. Under EIP-8151 a recovery costs up to 6,100 gas, so the call fails and every proof is rejected. The callbacks came from Provable's second known sender, which is not registered on the connector at the block; its admin can register one again, so the path is dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an update path: no EIP-1967 slot, no owner(), and the dispatcher has only update() and the two callbacks.
- Ruled out: a direct path past the recovery: the callback's only CALLER comparison is against the connector's cbAddress(), and the recovery follows it.
- Ruled out: locked funds of other parties: the 0.00134 ETH can only pay Provable query fees through update(); no withdraw(), no owner, no bet, stake or deposit is held.
- Ruled out: the filed format-1 fixed-signer card on this address (635d7596-fixed-signer): its Ledger key is checked only inside this fixed-gas recovery.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
- 2026-12-12: value.whose set to operator and backed by the call of the query-fee balance, with no owner or withdraw (task #2225).
