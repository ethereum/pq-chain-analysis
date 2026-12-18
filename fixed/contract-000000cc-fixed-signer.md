---
id: contract-000000cc-fixed-signer
format: 2
title: Trading bot's fixed signer keys stop counting once they move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; its signer list has no setter after deployment.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000cce580fb2b76b2d1196c237db199d82505'
  code: bytecode
  code_url: https://etherscan.io/address/0x000000cce580fb2b76b2d1196c237db199d82505#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x000000cce580fb2b76b2d1196c237db199d82505'
  has: 60006001828a8a8a6040
  says: the first signature is recovered through the precompile at address 1
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover2
  bytecode: '0x000000cce580fb2b76b2d1196c237db199d82505'
  has: '60006001838888886040'
  says: a second signature is recovered over the same digest
  for:
  - what
- id: distinct
  bytecode: '0x000000cce580fb2b76b2d1196c237db199d82505'
  has: 8073ffffffffffffffffffffffffffffffffffffffff168273ffffffffffffffffffffffffffffffffffffffff161415
  says: the two recovered signers must differ
  for:
  - evidence-1
  - what
- id: member
  bytecode: '0x000000cce580fb2b76b2d1196c237db199d82505'
  has: 6001602052604090205460ff16
  says: each recovered signer is looked up in the boolean mapping at storage slot 1
  for:
  - evidence-1
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x000000cce580fb2b76b2d1196c237db199d82505'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: signer-1
  storage: '0x000000cce580fb2b76b2d1196c237db199d82505'
  slot: '0x74d901d6f34facdab058139de0ce8a79a949728b2448abcd2770d546cb31d231'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: signer list entry 1, written by the constructor, is set
  for:
  - what
- id: signer-2
  storage: '0x000000cce580fb2b76b2d1196c237db199d82505'
  slot: '0x58bfd53823d2d0aba04841b7710be2f30771fb978b3215d346c275c7fbbe27cb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: signer list entry 2, written by the constructor, is set
  for:
  - what
- id: signer-3
  storage: '0x000000cce580fb2b76b2d1196c237db199d82505'
  slot: '0xb46081f75cf3001a93f432edbc5f609fbb9c50c008093d5948149bff1c5633d6'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: signer list entry 3, written by the constructor, is set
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
- who: reader-20, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified trading contract: its signed functions recover two ECDSA signatures with all remaining
    gas and require two different signers from a slot-1 list that only the constructor writes. Re-rated from MEDIUM
    to INFORMATIONAL PQ-17 (a migration notice); holds no ETH. The refuter was unsure (signer keys not readable).
    Reader addition: the creation tx 0x50ccedee... writes three list entries, all set at the block (checks signer-1
    to -3), and the threshold slot reads 2; the three addresses stay a question (the keys are hashes). Stays a candidate.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show two ecrecover calls, a distinct-signer check and lookups in the slot-1 mapping; three slot-1 entries are set, the balance is 0, and no other card exists."
  claims: "3187e64bc5b895181762d790998ea75fddcb5da3216cf7850e84c2a5b24b43ac"
related: []
---

## What happens

This unverified trading contract has signed functions that each recover two ECDSA signatures over one message. Both signers must differ and be among three on a list set at deployment. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds no ETH.

## Evidence

- The [bytecode](https://etherscan.io/address/0x000000cce580fb2b76b2d1196c237db199d82505#code) recovers two signers and requires both to be distinct members of a stored list.

## Reviewer notes

### Mechanism

Unverified runtime code, read from the disassembly. A function builds an EIP-191 (0x19 0x01) digest over this address and its arguments, then calls the ecrecover precompile twice (offsets 0x1277 and 0x12ca) with all remaining gas and reverts if a call fails. Routine 0x183f requires the two recovered addresses to differ, then 0x18a5 and 0x1904 require each to be marked true in the mapping at storage slot 1. The runtime code writes storage only at slots 0, 4, 5, 6 and the mappings at slots 2 and 3; nothing in it writes the slot-1 mapping, so the list was set at deployment and cannot change. The creation transaction 0x50ccedee0bafdab36695fdd54483567dc538d4ad056c989681855070b6845410 (block 11,271,288, from 0x5ce69e97) writes 1 to three slot-1 mapping entries with precomputed keys and passes no constructor arguments; all three read 1 at the block (checks signer-1 to -3). The keys are hashes, so the three addresses are not readable; neither the deployer nor 0x7226daaf (slot 0) is one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: both precompile calls pass GAS, so the recovery is not fixed-gas.
- Ruled out: an ERC-1271 path or an owner setter for the signer list: no runtime SSTORE targets the slot-1 mapping (8 SSTOREs, slots 0, 2, 3, 4, 5, 6).
- Ruled out: a proxy or upgrade: the tool found no DELEGATECALL and no upgrade selector.

### Questions

- Which three addresses are on the signer list (their mapping keys are known, their addresses are not), and does any hold real code today?
- Who runs this bot and whose funds pass through it?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
