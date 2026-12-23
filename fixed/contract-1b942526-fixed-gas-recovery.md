---
id: contract-1b942526-fixed-gas-recovery
format: 2
title: A Provable random-number helper's fixed 3,000-gas recovery stops it for good
status: confirmed
severity: CRITICAL
justification: The gas given to the proof check is a literal, with no proxy and no bypass.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b9425267798105071e5f53c1358192be0eeff02'
  code: decompiled
  code_url: code/0xe5a5184da995efd8491156cdc3ab18a602775167e7ba96815a3ce8b3a9b1b17e.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 202
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Withdraw the 0.112 ETH query-fee balance now; the random-number feature stays dead.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x1b9425267798105071e5f53c1358192be0eeff02'
  has: 60208160808360006001610bb8f1
  says: a CALL to address 0x01 with a constant 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: cb3
  selector: '0x1b9425267798105071e5f53c1358192be0eeff02'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Provable callbacks with a proof
  for:
  - what
- id: conn
  storage: '0x1b9425267798105071e5f53c1358192be0eeff02'
  slot: '0x0'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector
  for:
  - what
- id: oar
  storage: '0x1b9425267798105071e5f53c1358192be0eeff02'
  slot: '0x1'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the stored Provable resolver
  for:
  - what
- id: sessionpubkey
  selector: '0x1b9425267798105071e5f53c1358192be0eeff02'
  fn: update(uint256,uint256)
  says: update is the public entry that starts a randomDS query
  for:
  - what
- id: no-proxy
  storage: '0x1b9425267798105071e5f53c1358192be0eeff02'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: ownerstorage
  storage: '0x1b9425267798105071e5f53c1358192be0eeff02'
  slot: '0x6'
  is: '0x000000000000000000000000b67ef49d226d6d951c36da713ea882a47d19d1ff'
  says: the stored owner
  for:
  - whose
- id: ownercode
  code: '0xb67ef49d226d6d951c36da713ea882a47d19d1ff'
  is: empty
  says: the owner is an account with no code
  for:
  - whose
- id: ownernonce
  nonce: '0xb67ef49d226d6d951c36da713ea882a47d19d1ff'
  is: 15
  says: the owner has sent transactions
  for:
  - whose
- id: withdraw-owner
  call: '0x1b9425267798105071e5f53c1358192be0eeff02'
  data: '0xefa7b74a'
  from: '0xb67ef49d226d6d951c36da713ea882a47d19d1ff'
  is: 0x
  says: the owner can withdraw the whole balance
  for:
  - action
  - evidence-2
  - whose
- id: withdraw-rand
  call: '0x1b9425267798105071e5f53c1358192be0eeff02'
  data: '0xefa7b74a'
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
  - '0x1b9425267798105071e5f53c1358192be0eeff02'
  is: '111957620653998050'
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
- who: r-1b942526, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''can only revert'' is false; a failed proof makes __callback return without a number
    (returnCode variant). Say ''every callback ends without a random number''. Severity CRITICAL and the rest hold.
    (the card was edited after this answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified standalone Provable consumer: each proof recovers with a fixed 3,000 gas, no proxy
    and no setter around the proof check, so under EIP-8151 every proof fails and no random number is delivered
    (the callback returns without reverting); Provable dormant. The owner withdraws the 0.112 ETH. Re-rated MEDIUM
    to CRITICAL by the PQ-14 rule (candidate). The refuter''s objection (a failed proof returns, not reverts) was
    applied by the reader.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x26b2: CALL(3000, 0x01) in the proof check; no DELEGATECALL or SELFDESTRUCT; node checks hold for owner-only efa7b74a"
  claims: "9bd664b01ca1db6861943f45614800f021684e2cd5b5bba2305f211f7ea5c45c"
related: []
---

## What happens

This unverified contract requests Provable randomness and checks each proof with a fixed 3,000-gas ecrecover; under EIP-8151 every proof fails and no random number is delivered. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0x1b9425267798105071e5f53c1358192be0eeff02#code) calls precompile 0x01 with a constant 3,000 gas.
- [efa7b74a](https://etherscan.io/address/0x1b9425267798105071e5f53c1358192be0eeff02#code) sends the whole balance to the owner only.

## Reviewer notes

### Mechanism

Unverified. setGasPrice and update let the owner (store_a, slot 6) fund and size a Provable randomDS query; update stores the connector (slot 0) and resolver (slot 1), the same addresses every Provable consumer on mainnet uses. The proof callback (selector 0x38bbfa50) checks the Provable sender through cbAddress(), then recovers the proof's signer with CALL(0x0bb8, 0x01, ...), a constant 3,000 gas, before it will emit generatedRandomNumber. Under EIP-8151 a recovery costs up to 6,100 gas, so that call always fails and the callback can no longer produce a number; this contract is no proxy, has no proxy slot and no setter for the recovery's gas or for skipping the proof, so the feature is dead for good, whatever Provable's callback sender does. The only ETH-moving function besides the query itself is efa7b74a, a plain transfer of the whole balance, gated to the owner, an EOA that has sent transactions; so the 0.112 ETH, the operator's own query-fee prefund, is not locked even though the randomness feature is.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas or the proof check: no proxy slot, no setter for the recovery's gas, no selfdestruct/upgrade function in the decompiled code.
- Ruled out: locked funds: efa7b74a lets the live owner withdraw the whole balance; only the randomness feature, not the money, is dead.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.
- Ruled out: the filed format-1 fixed-signer card on this address (1b942526-fixed-signer): a different row (the stored Oraclize key), not this fixed-gas row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
