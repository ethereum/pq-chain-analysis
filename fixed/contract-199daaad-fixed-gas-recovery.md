---
id: contract-199daaad-fixed-gas-recovery
format: 2
title: A Provable helper's fixed 3,000-gas recovery kills its randomness for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is a literal in runtime code; the dispatcher has only 3 selectors, none a setter or
  a withdraw.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x199daaadd0033078e57c6e266d7e3528ec6bc390'
  code: decompiled
  code_url: code/0xe36bdae8d8f096629a131ded136bd978daa197c2d2e5a76e23bdad01dad94d64.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Redeploy with a gas-forwarding ecrecover or another randomness source; its 0.00087 ETH can only be spent
  on Provable fees, never returned.
evidence_level: bytecode
checks:
- id: gascall
  bytecode: '0x199daaadd0033078e57c6e266d7e3528ec6bc390'
  has: 60006001610bb8f1
  says: the code calls the ecrecover precompile with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dispatch
  bytecode: '0x199daaadd0033078e57c6e266d7e3528ec6bc390'
  has: 6327dc297e811461003757806338bbfa5014610090578063a2e6204514610126575bfe
  says: the dispatcher checks only three selectors, then any other falls through to an INVALID opcode
  for:
  - evidence-2
  - justification
  - whose
- id: callbacksel
  bytecode: '0x199daaadd0033078e57c6e266d7e3528ec6bc390'
  has: 6338bbfa50146100905780
  says: the usingOraclize 3-argument __callback selector 0x38bbfa50 is in the dispatcher
  for:
  - what
- id: nogetfund
  call: '0x199daaadd0033078e57c6e266d7e3528ec6bc390'
  data: '0x52c8df640000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: 'there is no getFund(uint256): the selector falls to the revert fallback'
  for:
  - justification
- id: nowithdraw
  call: '0x199daaadd0033078e57c6e266d7e3528ec6bc390'
  data: '0x3ccfd60b'
  reverts: true
  says: 'there is no withdraw(): the selector falls to the revert fallback'
  for:
  - justification
- id: nokill
  call: '0x199daaadd0033078e57c6e266d7e3528ec6bc390'
  data: '0x41c0e1b5'
  reverts: true
  says: 'there is no kill(): the selector falls to the revert fallback'
  for:
  - justification
- id: resolverslot
  storage: '0x199daaadd0033078e57c6e266d7e3528ec6bc390'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: slot 0 holds the mainnet Provable resolver
  for:
  - notes
- id: connectorslot
  storage: '0x199daaadd0033078e57c6e266d7e3528ec6bc390'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: slot 1 holds the Provable connector
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x199daaadd0033078e57c6e266d7e3528ec6bc390'
  is: '866641265459200'
  says: the contract holds 0.000867 ETH
  for:
  - action
  - what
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
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known sender's count at block 12,000,000
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: the second known sender's count at block 14,000,000 (January 2022)
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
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
- id: updsel
  selector: '0x199daaadd0033078e57c6e266d7e3528ec6bc390'
  fn: update()
  says: 'update() is in the dispatcher: payable, with no caller check'
  for:
  - action
  - what
- id: price
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: getPrice(string,uint256)(uint256)
  args:
  - random
  - 200000
  from: '0x199daaadd0033078e57c6e266d7e3528ec6bc390'
  is: '4042379346001950'
  says: the price of this contract's random query, 0.004042 ETH, is above the 0.000867 ETH balance
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-199daaad-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Provable example: the 3,000-gas recovery is in the raw bytecode, no owner, setter
    or proxy; the dispatcher has only the two callbacks and update(), which is payable and open to anyone, so the
    0.00087 ETH prepaid fee can leave only bundled into a Provable query fee, never returned (liveness). Re-rated
    MEDIUM to CRITICAL by the PQ-14 rule (candidate). The first refuter''s objection was applied; a second round
    agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x21d0: CALL(3000, 0x01) in the safer_ecrecover idiom; no proxy slot or setter; node checks hold for the three-selector dispatcher and the balance"
  claims: "6df9a1be6d3a66e1a4c65341a9e571f4e8c1aae3c2e21c1ec0d299896aae3e98"
related: []
---

## What happens

A randomness helper's callback checks Provable's proof with a 3,000-gas ecrecover; EIP-8151 fails it, so its 0.00087 ETH can only be spent on Provable fees, never returned. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- The [runtime code](https://etherscan.io/address/0x199daaadd0033078e57c6e266d7e3528ec6bc390#code) calls address 1 with a constant 3,000 gas.
- The [dispatcher](https://etherscan.io/address/0x199daaadd0033078e57c6e266d7e3528ec6bc390#code) recognises only the two Provable callbacks and update().

## Reviewer notes

### Mechanism

Runtime bytecode at offset 0x21c9 reads `PUSH1 0x00 PUSH1 0x01 PUSH2 0x0bb8 CALL` (60006001610bb8f1): a constant 3,000 gas forwarded to the ecrecover precompile, the same Oraclize safer_ecrecover idiom used in the verified Game contracts of this family. The dispatcher recognises exactly three selectors: 0x27dc297e and 0x38bbfa50 (the usingOraclize __callback entry points) and 0xa2e62045 (update(), forwarding a query fee to the Provable connector); any other call reverts, confirmed on chain for getFund(uint256), withdraw() and kill(). Slot 0 holds the mainnet Provable resolver and slot 1 its connector, the same ones this study's Game contracts use; the 3-arg callback checks msg.sender against the connector's cbAddress() before relying on the proof. No proxy, no owner slot, no setter for the proof type or the gas: once EIP-8151 is active the proof check fails for good, the randomness service dead. update() is payable with no caller check; the connector's price for this query, 0.004042 ETH, is above the 0.000867 ETH balance, so anyone topping it up with the roughly 0.00318 ETH shortfall makes the contract spend its whole balance as the rest of that fee (confirmed by an eth_call at the block): the prefund can leave only that way, never back to the operator. Not in use (0 calls in 90 days); dormant, not closed: the connector's admin, codeless, can still register a callback sender.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An update path: no proxy, no owner slot, no setter for the proof type or the gas; the dispatcher has no fourth selector.
- Ruled out: A withdraw path: getFund(uint256), withdraw() and kill() all hit the fallback INVALID opcode; only update(), topped up with the rest of Provable's 0.004042 ETH price, spends the balance, and only as a query fee.
- Ruled out: Not-affected (path closed for good): the connector's admin can still register a callback sender, so the oracle path is dormant, not closed.
- Ruled out: PQ-17 as a separate finding: the Ledger proof key this helper compares against is checked only inside this same fixed-gas recovery (same code as the filed fixed-signer card on this address); the PQ-14 card covers it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
