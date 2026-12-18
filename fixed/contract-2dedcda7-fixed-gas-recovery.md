---
id: contract-2dedcda7-fixed-gas-recovery
format: 2
title: Oracle game's random-number proof check fails for everyone
status: candidate
severity: CRITICAL
justification: Its signature check gets a fixed 3,000 gas, below the new price, and the code has no way to change
  it.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2dedcda70c6724a5833a8e07c0103c0e5face529'
  label: 'deployed by Wise: Deployer'
  code: bytecode
  code_url: https://etherscan.io/address/0x2dedcda70c6724a5833a8e07c0103c0e5face529#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x2dedcda70c6724a5833a8e07c0103c0e5face529'
  has: 60006001610bb8f1
  says: the code CALLs address 0x01 with a constant 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: cb
  selector: '0x2dedcda70c6724a5833a8e07c0103c0e5face529'
  fn: __callback(bytes32,string,bytes)
  says: the proof-taking oracle answer handler is in the code
  for:
  - justification
  - what
- id: cb2
  selector: '0x2dedcda70c6724a5833a8e07c0103c0e5face529'
  fn: __callback(bytes32,string)
  says: the plain oracle answer handler is in the code
  for:
  - justification
- id: docall
  selector: '0x2dedcda70c6724a5833a8e07c0103c0e5face529'
  fn: doCall()
  says: the function that sends the oracle query is in the code
  for:
  - justification
  - what
- id: oar
  storage: '0x2dedcda70c6724a5833a8e07c0103c0e5face529'
  slot: '0x1'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: slot 1 holds the Oraclize address resolver
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2dedcda70c6724a5833a8e07c0103c0e5face529'
  is: '0'
  says: the game holds no ETH
  for:
  - what
- id: o1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: oracle sender count in 2021
  for:
  - what
- id: o1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: o2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: oracle sender count in August 2021
  for:
  - what
- id: o2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: count in January 2022
  for:
  - what
- id: o2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged since January 2022
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-2dedcda7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'moved: Unverified Oraclize game: the fixed key is the oracle''s proof key, checked through the one call
    to the recovery precompile with a constant 3,000 gas; only doCall() and two callbacks (the plain one runs the
    same check), no owner, setter or proxy, and nothing trusts it: moved from fixed-signer MEDIUM to fixed-gas-recovery,
    CRITICAL PQ-14. Holds 0 ETH; the oracle has sent nothing since January 2022. Stays a candidate (bytecode only).
    The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Runtime code has PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL: fixed 3,000 gas to ecrecover; callback, doCall, resolver, zero balance and idle oracle senders all read as stated."
  claims: "7bcf1c2fb0c75bf0a18f7ebee354ff397db89e3dc4cbdede394abf3aef966ad2"
related: []
---

## What happens

This game asks the Oraclize oracle for a random number and pays ETH on its answer. It checks the signed proof with a recovery given a fixed 3,000 gas, so after the change every answer fails. It holds no ETH, and the oracle's known senders have sent nothing since January 2022.

## Evidence

- The [runtime code](https://etherscan.io/address/0x2dedcda70c6724a5833a8e07c0103c0e5face529#code) calls the recovery precompile with a constant 3,000 gas.

## Reviewer notes

### Mechanism

Unverified code; read from the bytecode and a decompiler. Three external functions: doCall (0x205282f0) sends a random-number query to Oraclize through the address resolver in slot 1, and two __callback handlers (0x27dc297e, 0x38bbfa50). The proof-taking __callback(bytes32,string,bytes) requires msg.sender to be the connector's cbAddress, verifies the Ledger proof (Oraclize random-DS: sha256 of the proof parts, then safer_ecrecover), and pays ETH to one of two addresses fixed in slots 5 and 6. safer_ecrecover is CALL(gas 0x0bb8, address 0x01) in the bytecode (PUSH1 0, PUSH1 1, PUSH2 0x0bb8, CALL). Under EIP-8151 a recovery costs more than 3,000, so the call runs out of gas and no recovered address matches: the proof check fails on every answer. No function changes the gas, the code or the slots: no setter selector, no proxy (tool facts).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the old row's fixed signer: the key checked is the Oraclize Ledger proof key carried in the proof, not an Ethereum account that can move to code, so the signer-migration notice does not describe this contract; the fixed gas breaks it by itself.
- Ruled out: an update path: the code exposes only doCall and the two callbacks, and is not a proxy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
