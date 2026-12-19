---
id: preimageoracle-9857e899-fault-proof-precompile
format: 2
title: "PreimageOracle copy would feed a fault-proof game L1's empty recovery answers"
status: candidate
severity: LOW
justification: "No dispute game reads it today, so nothing can be taken; the loader would store a wrong answer once one does."
category: voided-by-migration
pattern: PQ-22
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x9857e89998ab494725f5f78d2228ad73a1105345"
  name: "PreimageOracle"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9857e89998ab494725f5f78d2228ad73a1105345#code
  proxy_of:
  copies: 26
  family: "0x8b26e228dfe0bb4d7dee801d50756792a7f2d63ea5da42ddb120873dfe47f875"
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d: 0
  last:
impact:
action: "Apply the same pre-8151 fix the live oracles need before any dispute game uses this copy."
evidence_level: source
checks:
- id: code
  code: "0x9857e89998ab494725f5f78d2228ad73a1105345"
  is: contract
  bytes: 14384
  says: "the address holds this much runtime code: a deployed contract, not an empty account"
  for: [what, evidence-1]
- id: loader
  selector: "0x9857e89998ab494725f5f78d2228ad73a1105345"
  fn: loadPrecompilePreimagePart(uint256,address,bytes)
  says: "the code has the function that loads a precompile's answer for a caller-chosen precompile"
  for: [what]
sources:
- who: "parithosh:01a25f3a-cd7a"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This copy of OP's PreimageOracle stores a precompile's answer for a caller-chosen key, the answer a fault-proof game later reads. No dispute game reads from it at the block. After EIP-8151 a recovery of an account with real code on L1 stores an empty answer while the migrated chain got the address.

## Evidence

- The [verified source](https://etherscan.io/address/0x9857e89998ab494725f5f78d2228ad73a1105345#code) holds the loader that stores a precompile's answer.

## Reviewer notes

### Mechanism

`loadPrecompilePreimagePart` hashes the precompile address and the input into a type-6 key, static-calls the named precompile with all remaining gas, and stores the status byte and output as the preimage. A fault-proof program on a chain that has migrated its accounts would recover `ecrecover` this way; the on-chain step reads the stored answer through `readPreimage`. The key holds no L1 account state, so after EIP-8151 the stored answer for a recovery of an address with real code on L1 is empty, while the L2 execution, which never saw that code, got the address. No dispute game reads this copy at the block. Rated LOW for that; the carded findings rate the systems that do.

### Checks
- eth_getCode at block 26,650,000: 14,384 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- no DELEGATECALL opcode and no upgrade selector; not a proxy
- owner() and admin() at block 26,650,000: no answer
- Sourcify/Blockscout/Routescan: verified, name PreimageOracle
- value at block 26,650,000: $0
- activity (txs_90d=0) given by the caller
- Found by the task #3541 scan (LPP-era 3-arg loader); the trace index holds no call to this address at any block.
- `tools/find.py` had no card for this address when filed.
- same code at all 26 addresses this card covers (eth_getCode at 26,650,000): 0x9857e89998ab494725f5f78d2228ad73a1105345, 0x0d5e9d0c59e0f1e87f938f4979072d9183db8ed5 0x133790bdae0acfd5288d8974318ce408678e2380 0x1b54115a9adf362c8072ae92cb6a25933a1c3107 0x25cbeda9431863b5df4cba6c3b78dbced3bfb7f1 0x2eca607e5918e37835adc56414f8c074569bf7d4 0x40078986d9e9fca9b420e8b87b0b6a670461dd61 0x431cbfca336d340d9a812e130bb7c3f0e19221f9 0x46b178016832b694aac5a59d37e0a60977fc7452 0x4ce37cebdf1f53118fa23a126f89fa69dd7faf79 0x4ff2261abed29e03690d1c487c8d36457465ccdd 0x67dd132df991ed81400a86bf7f04d557b77943a4 0x7223d166decb64feea6ff71b4548104807d02a17 0x7e0638090523326635df2606f00f13385290e773 0x91dd053027553b9a8dfb6773837e744ca4c999ff 0xa415044878f50fdd7e445e539b460dd62640b9e0 0xb18202e3e4dbf7abcea623a38526aad5a64dcd59 0xb6670785e7d5af5006fa9e9cce6847a0b9264aea 0xbc91c9abc91e6a566e2073dc2aa8912156fd619a 0xbd6dddf52060c703affcebfb3335552effc1ed0a 0xcb4f6c3579ea830c2527976316f7d43690fe8788 0xd326e10b8186e90f4e2adc5c13a2d0c137ee8b34 0xd406841b2160ad3d5a4abb2b5210d30a41f139e1 0xd60fc5425140be28f30b104a0c80535540a7144d 0xe7fd68f6a389de7d7c9cfcfce15486885abedd44 0xfb2e9ac1c6f6fc5c0caeac6b530ab07900bd509c.

### History
- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: judged from the task #3541 scan (reads above).
- 2026-12-18: grouped the 26 same-code copies into this card (parent: the latest-deployed copy; all dormant), per task #3541; copies listed in Checks.

### Questions
- If a dispute game is deployed against it, the impact becomes what the live PreimageOracle findings describe.
- Which team owns this copy is not established (no owner() or admin() answer, no project in its source).
