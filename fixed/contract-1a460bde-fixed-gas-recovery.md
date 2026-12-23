---
id: contract-1a460bde-fixed-gas-recovery
format: 2
title: A dice game's fixed 3,000-gas proof check stops every roll from paying for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a constant; no proxy, and the owner's gas setter touches a separate field, not this
  one.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a460bde3f373f64c101c72857ba77994241843e'
  code: decompiled
  code_url: code/0x99b63500c3f52dbffa7a6d4a5f8348f91bda53bb20384487233450e3bb3b5409.sol
  copies: 1
  admin: '0x907f0819ea4d874bbef36e87eba407f92bc4cbd0'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Owner 0x907f...4cbd0: call ownerTransferEther to sweep the 0.00000975 ETH; draws cannot be fixed.'
evidence_level: bytecode
checks:
- id: gascall
  bytecode: '0x1a460bde3f373f64c101c72857ba77994241843e'
  has: 60208160808360006001610bb8f19250805192
  says: the callback CALLs the ecrecover precompile with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: callback
  selector: '0x1a460bde3f373f64c101c72857ba77994241843e'
  fn: __callback(bytes32,string,bytes)
  says: the Oraclize 3-argument __callback selector 0x38bbfa50 is in the dispatcher
  for:
  - what
- id: safegas
  selector: '0x1a460bde3f373f64c101c72857ba77994241843e'
  fn: ownerSetOraclizeSafeGas(uint32)
  says: the owner's only gas-related setter is ownerSetOraclizeSafeGas
  for:
  - justification
- id: ownertransfer
  call: '0x1a460bde3f373f64c101c72857ba77994241843e'
  fn: ownerTransferEther(address,uint256)()
  args:
  - '0x907f0819ea4d874bbef36e87eba407f92bc4cbd0'
  - '9754196998195'
  from: '0x907f0819ea4d874bbef36e87eba407f92bc4cbd0'
  is: 0x
  says: the owner can withdraw the full real ETH balance with ownerTransferEther
  for:
  - action
  - what
  - whose
- id: owner
  call: '0x1a460bde3f373f64c101c72857ba77994241843e'
  fn: owner()(address)
  is: '0x907f0819EA4D874bbef36e87EBa407F92bC4CBD0'
  says: the live owner is 0x907f...4cbd0
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a460bde3f373f64c101c72857ba77994241843e'
  is: '9754196998195'
  says: the contract holds 0.00000975 ETH
  for:
  - action
  - what
  - whose
- id: resolverslot
  storage: '0x1a460bde3f373f64c101c72857ba77994241843e'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: slot 0 holds the mainnet Provable resolver
  for:
  - notes
- id: connectorslot
  storage: '0x1a460bde3f373f64c101c72857ba77994241843e'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: slot 1 holds the Provable connector
  for:
  - notes
- id: pasttx
  tx: '0x743633150d3494bd301d15e5a0c73c5e071ce96ea51bdd67cfa71ca139a0a6d0'
  to: '0x1a460bde3f373f64c101c72857ba77994241843e'
  ok: true
  says: a past callback from the known sender succeeded
  for:
  - evidence-2
- id: sender1nonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: Oraclize's first known sender's count at block 12,000,000
  for:
  - what
- id: sender1noncenow
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - notes
- id: sender2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: Oraclize's second known sender's count at block 14,000,000 (January 2022)
  for:
  - what
- id: sender2noncenow
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - notes
- id: unreg1
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: the first known sender is not registered at the block
  for:
  - what
- id: unreg2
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-1a460bde, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Dice2Win-style game: the Provable proof recovers with a fixed 3,000 gas, no update
    path; the owner''s ownerTransferEther is a direct exit (named in the action), not an update path; answered by
    a known sender (dormant). Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x3a30: CALL(3000, 0x01) in the Oraclize callback's proof check; the DELEGATECALL bytes are in metadata, not code; node checks hold"
  claims: "d0ef9a92f7c3c580020e7062ff140484a4329ea1e13da40e8250e3935853aa87"
related: []
---

## What happens

A dice game pays a roll after its Oraclize callback checks a proof with a 3000-gas ecrecover. EIP-8151 fails every callback for good; the owner can sweep its 0.00000975 ETH with ownerTransferEther. Both of Oraclize's known senders, silent since 2022, are unregistered; the admin could reregister one.

## Evidence

- The [runtime code](https://etherscan.io/address/0x1a460bde3f373f64c101c72857ba77994241843e#code) calls address 1 with a constant 3,000 gas inside the Oraclize callback.
- A [past callback](https://etherscan.io/tx/0x743633150d3494bd301d15e5a0c73c5e071ce96ea51bdd67cfa71ca139a0a6d0) from Oraclize's known sender succeeded here in 2018.

## Reviewer notes

### Mechanism

Unverified code; function names from the matching selectors (ownerkill, ownerSetHouseEdge, ownerTransferEther, playerRollDice, playerWithdrawPendingTransactions, and others) match the published Dice2Win/Etheroll contract family. The __callback function (selector 0x38bbfa50) builds the ecrecover input and CALLs address 1 with a literal 3,000 gas (606082015260208160808360006001610bb8f1...), checks msg.sender against the connector's cbAddress() and that payouts are not paused, then settles the roll. Slot 0 holds the mainnet Provable resolver and slot 1 its connector, the same ones the study's other games use; a real callback from Oraclize's known sender 0x26588a93...2d51 succeeded here at block 5,930,355. Under EIP-8151 the recovery costs over 3,000 gas, so every callback fails for good; no proxy and no setter touches the 3,000, and ownerSetOraclizeSafeGas (0xd207e757) writes a separate query-gas field, not this constant. ownerTransferEther(address,uint256) checks only an internal, stale accounting counter (101 ETH tracked, far above the real balance) before transferring, so the owner can still sweep the contract's real 0.00000975 ETH balance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path for the 3,000 gas: no proxy; ownerSetOraclizeSafeGas writes a different storage field (confirmed in the decompiled source), and no other setter touches the ecrecover call.
- Ruled out: Not-affected (path closed for good): the connector's admin can still register a callback sender (addCbAddress), so the oracle side stays dormant rather than closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
