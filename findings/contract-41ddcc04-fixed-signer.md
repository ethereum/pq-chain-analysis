---
id: contract-41ddcc04-fixed-signer
format: 2
title: NFT pool refuses deposits and buys if its price key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, depositors and buyers lose the deposit or purchase and can''t make it vouch.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41ddcc0495015186f76065b69881061a92f7906e'
  code: bytecode
  code_url: https://etherscan.io/address/0x41ddcc0495015186f76065b69881061a92f7906e#code
  copies: 2
  family: 7408c6482f670fb509ccc2e0052c1128
  upgradeable: 'no'
  admin: '0x5756326dea5b548ba92a483169d88681a521a245'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the oracle key's account free of real code, or deploy a new pool with a new key before that key migrates.
evidence_level: bytecode
checks:
- id: sig
  bytecode: '0x41ddcc0495015186f76065b69881061a92f7906e'
  has: 855afa158015612131573d6000803e3d6000fd5b5050506020604051035190507f00000000000000000000000032da57e736e05f75aa4fae2e9be60fd90449272673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the ecrecover call gets all gas and its result is compared with the constant key 0x32da57e7...
  for:
  - action
  - evidence-1
  - justification
  - what
- id: typehash
  bytecode: '0x41ddcc0495015186f76065b69881061a92f7906e'
  has: 7f395537e76dcb230984fc10f328a95df716a3205146e2e10a6b1405dc0a670593
  says: the signed message is hashed with the typehash of Message(bytes32 id,bytes payload,uint256 timestamp)
  for:
  - evidence-1
- id: verifyrej
  call: '0x41ddcc0495015186f76065b69881061a92f7906e'
  data: '0xa007a3f600000000000000000000000000000000000000000000000000000000000000207c1ecbe490eb193c45cc72391205f204c683ef40d48a962d051208ca01709ff60000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000006afd0f8700000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000004150f0bb41a66fcebfa896d4854f1563d79ff21cd2fa685c91b139f5488aa0276d31f9d1aad1a183836f968d8880c0098700f84ad90553d2ef3164e0a3e1a37ce61c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x6eca2e4b'
  says: a fresh price message signed by another key is refused with InvalidMessage
  for:
  - evidence-2
  - what
- id: buyrej
  call: '0x41ddcc0495015186f76065b69881061a92f7906e'
  data: '0xe33b6d6800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000017c1ecbe490eb193c45cc72391205f204c683ef40d48a962d051208ca01709ff60000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000006afd0f8700000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000004150f0bb41a66fcebfa896d4854f1563d79ff21cd2fa685c91b139f5488aa0276d31f9d1aad1a183836f968d8880c0098700f84ad90553d2ef3164e0a3e1a37ce61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5756326dea5b548ba92a483169d88681a521a245'
  reverts_with: '0x6eca2e4b'
  says: buy (0xe33b6d68) with that message reverts with InvalidMessage
  for:
  - evidence-2
  - what
- id: deprej
  call: '0x41ddcc0495015186f76065b69881061a92f7906e'
  data: '0xca4ab5600000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000018000000000000000000000000057f1887a8bf19b14fc0df6fd9b2acc9af147ea850000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000017c1ecbe490eb193c45cc72391205f204c683ef40d48a962d051208ca01709ff60000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000006afd0f8700000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000004150f0bb41a66fcebfa896d4854f1563d79ff21cd2fa685c91b139f5488aa0276d31f9d1aad1a183836f968d8880c0098700f84ad90553d2ef3164e0a3e1a37ce61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5756326dea5b548ba92a483169d88681a521a245'
  reverts_with: '0x6eca2e4b'
  says: deposit (0xca4ab560) with that message reverts with InvalidMessage
  for:
  - evidence-2
  - what
- id: signercode
  code: '0x32da57e736e05f75aa4fae2e9be60fd904492726'
  is: delegation
  target: '0x096965cceb716c99256a0fe5994873c184a8b1a6'
  says: the oracle key holds an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - action
  - evidence-3
  - what
- id: eth0
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x41ddcc0495015186f76065b69881061a92f7906e'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: ens0
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: balanceOf(address)(uint256)
  args:
  - '0x41ddcc0495015186f76065b69881061a92f7906e'
  is: 0
  says: the contract holds no .eth names
  for:
  - what
- id: ensreg
  call: '0x57f1887a8bf19b14fc0df6fd9b2acc9af147ea85'
  fn: ens()(address)
  is: '0x00000000000C2E074eC69A0dFb2997BA6C7d2e1e'
  says: the token contract is the .eth registrar of the ENS registry
  for:
  - what
- id: last
  call: '0x41ddcc0495015186f76065b69881061a92f7906e'
  fn: lastUpdatedAt()(uint256)
  is: 1664829671
  says: the last update was at 1664829671, 2022-10-03
  for:
  - what
- id: "who-sends"
  tx: "0xb9858c6c121fffc949eb7541443d11bed327f91eb64ae6923b902f8263e40652"
  to: "0x41ddcc0495015186f76065b69881061a92f7906e"
  ok: true
  says: "an account other than the key sent this signed call, and it succeeded"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-41ddcc04, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but a notice must say what to do first; it should read e.g. ''Keep the oracle
    key''s account free of real code, or deploy a new pool with a new key before it migrates.'' (the card was edited
    after this answer)'
- who: reader-25, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified .eth-name pool: deposits and buys need a price message signed by the oracle key 0x32da57e7...,
    a constant with no setter. PQ-17 notice, INFORMATIONAL from MEDIUM: breaks only if that key moves to real code
    (it holds an EIP-7702 delegation today); holds nothing, last updated 2022-10-03. Reader correction from the
    refuter''s objection: the empty action now says to keep the key free of real code or deploy a new pool with
    a new key. Candidate at bytecode level.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit and buy require a price message from constant oracle 0x32da57e7; no setter; holds nothing"
  claims: "ba79f7e30c6e9eac167abaf26de23c2b4d3ec7a89ec20b4798729f676101d6e3"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Oracle key is a code constant; deposits and buys are refused atomically. The contract holds 0 ETH and no .eth names (checked), and the key holds a 7702 delegation."
  claims: "4a1f95aad6a543af83d89f32b1d3a320b490b6dd156d01f7d3ffdfa218714cf9"
related: []
---

## What happens

Deposits and buys here need a price message signed by one oracle key, a constant in the code. If that key's account takes real code, every deposit and buy is refused. Depositors and buyers cannot make it vouch. It holds no ETH or .eth names and was last updated in October 2022.

## Evidence

- [The code](https://etherscan.io/address/0x41ddcc0495015186f76065b69881061a92f7906e#code) compares the signer of each price message with 0x32da57e736e05f75aa4fae2e9be60fd904492726, a constant.
- [A deposit or a buy](https://etherscan.io/address/0x41ddcc0495015186f76065b69881061a92f7906e#code) with a message signed by another key reverts with InvalidMessage.
- [The oracle key](https://etherscan.io/address/0x32da57e736e05f75aa4fae2e9be60fd904492726) holds an EIP-7702 delegation, not real code.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. Function 0xa007a3f6 (taking a message of id, payload, timestamp, signature) checks the id against a constant (0x7c1ecbe4...) with a 300-second validity, hashes the message with the typehash of Message(bytes32 id,bytes payload,uint256 timestamp) under the Ethereum signed-message prefix, calls the ecrecover precompile with all gas and compares the result with the PUSH32 constant 0x32da57e7..., reverting InvalidMessage otherwise. Deposit (0xca4ab560) and buy (0xe33b6d68) call 0xa007a3f6 on the contract itself first. The key is in the code, not in storage; the contract has no proxy or upgrade path, so nothing replaces it. With an eth_call state override replacing the constant with a test key, the same test message is accepted (price returned) and buy and deposit get past the check to later reverts; without it all three revert InvalidMessage. withdrawAll takes no signature and returns a caller's deposited names, but the contract holds none at the block. Amended text: depositors and buyers need the key's signature and lose the deposit or purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or second path for the oracle key: the only STATICCALL in the code is the recovery, and the result is compared with the constant directly.
- Ruled out: a fixed gas amount: the recovery is called with GAS (all remaining gas), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a direct path for users: deposit and buy both refuse a message from another key; the owner functions (transferOwnership, renounceOwnership, updateRescuer, rescueETH) do not deposit or buy.
- Ruled out: locked funds: the contract holds 0 ETH and no .eth names at the block, so a dead oracle key locks nothing; withdrawAll needs no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
