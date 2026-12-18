---
id: contract-79e1e61b-wallets-fixed-signers
format: 2
title: Two-owner wallet locks if an owner's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner moves its account to real code; the owners cannot be replaced, so they must
  act first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79e1e61b62aa1d21488eedd1602611e7eae6384d'
  code: bytecode
  code_url: https://etherscan.io/address/0x79e1e61b62aa1d21488eedd1602611e7eae6384d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Move any funds out of this wallet before either owner's account takes real code.
evidence_level: bytecode
checks:
- id: owners
  call: '0x79e1e61b62aa1d21488eedd1602611e7eae6384d'
  fn: getOwners()(address[])
  is:
  - '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  - '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  says: the wallet has two owners
  for:
  - action
  - evidence-1
  - justification
  - what
- id: required
  call: '0x79e1e61b62aa1d21488eedd1602611e7eae6384d'
  fn: getRequired()(uint256)
  is: '2'
  says: two owner signatures are required
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0x79e1e61b62aa1d21488eedd1602611e7eae6384d'
  has: 6000865af1
  says: the signature check calls the recovery with all remaining gas
  for:
  - what
- id: nosetter
  bytecode: '0x79e1e61b62aa1d21488eedd1602611e7eae6384d'
  has: '6003819055'
  says: the runtime writes storage only at slot 3, the spend nonce
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x79e1e61b62aa1d21488eedd1602611e7eae6384d'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: owner1
  code: '0x02c63d0b7ef23407128ea7e7acd93377f0fd72b2'
  is: empty
  says: the first owner has no code
  for:
  - notes
- id: owner2
  code: '0xa8a0802224769a61d950ee70419fad07cba27ecd'
  is: empty
  says: the second owner has no code
  for:
  - notes
- id: owner-map-1
  storage: '0x79e1e61b62aa1d21488eedd1602611e7eae6384d'
  slot: '0x8cadd419363facf21d9e51462c063b82d7e55a443dc7694543a2d892559ca076'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 0x02c63d0b is set in the owner mapping at slot 0
  for:
  - notes
- id: owner-map-2
  storage: '0x79e1e61b62aa1d21488eedd1602611e7eae6384d'
  slot: '0x5864f60902030fbde48eb2421cf3ed3996fddeb6e62aa9a6df2388dd8bdc9662'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: owner 0xa8a08022 is set in the owner mapping at slot 0
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-79e1e61b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-20, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Older Ownbit-style 2-of-2 multisig (unverified), same owners as 0x2ae6d53f and 0x47d90914; re-rated
    from HIGH to INFORMATIONAL (PQ-17) as a migration notice, since no function replaces an owner. The refuter agreed.
    Reader correction: the author''s questions answered: a heimdall decompile requires each recovered address to
    be set in the owner mapping at slot 0, and two storage checks show both owners set there; who holds the keys
    stays empty (not established). Stays a candidate: unverified code.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node: getOwners gives two EOA owners, getRequired 2, owners set in slot-0 mapping, no ETH; bytecode writes only slot 3, so owners cannot be replaced."
  claims: "48003e027f730dd133705021e3d633fbd8332e51a9363882b6d8121b40cca0cf"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owners lose; any owner can send the transaction (no caller check approves a spend) and first calls each migrated owner's wallet, which vouches for its own signature."
related: []
---

## What happens

This wallet spends only when both of its two owners sign with ECDSA. Its code has no function that replaces an owner, so an owner whose account takes real code can no longer sign and the wallet locks; an EIP-7702 delegation keeps working. It holds no ETH today.

## Evidence

- [getOwners](https://etherscan.io/address/0x79e1e61b62aa1d21488eedd1602611e7eae6384d#readContract) returns two owners and getRequired returns 2.

## Reviewer notes

### Mechanism

Unverified bytecode (2,773 bytes), Ownbit-style multisig: selectors getOwners, getRequired, getSpendNonce, generateMessageToSign(address,uint256), MAX_OWNER_COUNT and one unnamed spend selector (0x98ad68a7). The spend path (0x6d7 check routine) recovers each signature by CALL with all gas (0x81d: PUSH1 0, DUP7, GAS, CALL) and compares the recovered addresses with the stored owners; on success it bumps the spend nonce (slot 3, the only SSTORE besides the second path's same slot 3 write at 0x4a2) and sends ETH. The runtime has two SSTOREs, both to slot 3, so the owner list and required count are fixed after construction. A heimdall 0.9.2 decompile of the code shows the spend function requiring each recovered address to be set in the mapping at slot 0 (require(storage_map_d[address(var_c)].field_0)); both owners are set there (checks owner-map-1 and -2).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for owners with code: the runtime has no STATICCALL and only two CALLs (the ETH transfer at 0x3f8 and the recovery at 0x821).
- Ruled out: a fixed gas amount for the recovery: the call at 0x821 forwards GAS.
- Ruled out: an owner setter or upgrade: only slot 3 (the spend nonce) is ever written; no DELEGATECALL.
- Ruled out: the owners already have code: both have no code and nonce 0 at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
