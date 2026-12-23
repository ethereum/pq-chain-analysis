---
id: contract-cb957a52-fixed-signer
format: 2
title: Hyperlane ISM delivery stops if three of its fixed validators take real code
status: candidate
severity: INFORMATIONAL
justification: Five validators are fixed in the clone with threshold 3; three migrations stop delivery through it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0xcb957a52ebe95ab8e956709bd31d32d5266df9b1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xcb957a52ebe95ab8e956709bd31d32d5266df9b1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Deploy a new ISM with post-quantum or rotatable validators and repoint the routes that use this one before they migrate.
evidence_level: bytecode
checks:
- id: clone
  bytecode: "0xcb957a52ebe95ab8e956709bd31d32d5266df9b1"
  has: 363d3d373d3d3d3d60368038038091363936013d7375dce5ce0da64c6fd77a10689cd045391388e47c5af43d3d93803e603457fd5bf3
  says: the runtime is a Hyperlane meta-proxy delegating to 0x75dce5ce, with its validator set in the appended code
  for:
  - what
  - evidence-1
  - upgradeable
- id: tail
  bytecode: "0xcb957a52ebe95ab8e956709bd31d32d5266df9b1"
  has: 000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000050000000000000000000000003fdd3f6d5c0831243bdff0434a563737a3f960aa
  says: the code tail encodes threshold 3, five validators and the first of them
  for:
  - what
  - evidence-1
  - justification
- id: tail-rest
  bytecode: "0xcb957a52ebe95ab8e956709bd31d32d5266df9b1"
  has: 0000000000000000000000005419896b6ba8e5aed296e35f6fdd52fef588588e000000000000000000000000802c65e6791eeb54f97c8286bb68f282a01aec75000000000000000000000000cd5819d1deba89be2c14c2bd2c4f876b6d46c2c0000000000000000000000000b12947532429341c277a0f422ebb553c47ea4314
  says: the code tail encodes the other four validators
  for:
  - what
  - evidence-1
- id: vt
  call: "0xcb957a52ebe95ab8e956709bd31d32d5266df9b1"
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - "0x3fdd3f6d5c0831243bdff0434a563737a3f960aa"
    - "0x5419896b6ba8e5aed296e35f6fdd52fef588588e"
    - "0x802c65e6791eeb54f97c8286bb68f282a01aec75"
    - "0xcd5819d1deba89be2c14c2bd2c4f876b6d46c2c0"
    - "0xb12947532429341c277a0f422ebb553c47ea4314"
  - 3
  says: validatorsAndThreshold returns the five fixed validators and threshold 3
  for:
  - what
  - evidence-1
  - justification
  - action
- id: mod
  call: "0xcb957a52ebe95ab8e956709bd31d32d5266df9b1"
  fn: moduleType()(uint8)
  is: 4
  says: the ISM reports module type 4
  for:
  - notes
- id: recover
  bytecode: "0x75dce5ce0da64c6fd77a10689cd045391388e47c"
  has: 60408301526060820152600093849182805260015afa15
  says: the implementation calls ecrecover
  for:
  - what
  - evidence-2
  - justification
- id: threshold
  bytecode: "0x75dce5ce0da64c6fd77a10689cd045391388e47c"
  has: 217468726573686f6c64
  says: the implementation holds the !threshold revert string
  for:
  - what
  - evidence-2
  - justification
- id: noowner
  selector: "0x75dce5ce0da64c6fd77a10689cd045391388e47c"
  fn: owner()
  absent: true
  says: the implementation has no owner function
  for:
  - evidence-2
- id: noset
  selector: "0x75dce5ce0da64c6fd77a10689cd045391388e47c"
  fn: setValidators(address[],uint8)
  absent: true
  says: the implementation has no validator setter
  for:
  - evidence-2
  - action
- id: noupgrade
  selector: "0x75dce5ce0da64c6fd77a10689cd045391388e47c"
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgrade function
  for:
  - evidence-2
  - upgradeable
- id: no1271
  selector: "0x75dce5ce0da64c6fd77a10689cd045391388e47c"
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 function
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code that has not vouched, and only the signer's own code can vouch
  for:
  - what
  - justification
- id: v1-empty
  code: "0x3fdd3f6d5c0831243bdff0434a563737a3f960aa"
  is: empty
  says: the first validator has no code at the block
  for:
  - notes
- id: v1-unused
  nonce: "0x3fdd3f6d5c0831243bdff0434a563737a3f960aa"
  is: 0
  says: the first validator has never sent a transaction
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: "skylenet:T-01a2a021-e907-7568-ab1b-066251840959"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Hyperlane ISM passes a message only when ECDSA signatures recover to 3 of its 5 validators, fixed in its code. Validators that take real code stop counting; with three gone, delivery through it stops, and relayers cannot make them vouch.

## Evidence

- [The clone](https://etherscan.io/address/0xcb957a52ebe95ab8e956709bd31d32d5266df9b1#code) holds 5 validators and threshold 3 in its own code; nothing can change them.
- [Its implementation](https://etherscan.io/address/0x75dce5ce0da64c6fd77a10689cd045391388e47c#code) recovers each signature with ecrecover and has no owner, setter, upgrade or ERC-1271 function.

## Reviewer notes

### Mechanism

The 342-byte code is a Hyperlane meta-proxy: a 54-byte prefix delegatecalls 0x75dce5ce with the code tail, abi.encode(address[] validators, uint8 threshold), appended. validatorsAndThreshold returns 5 validators and threshold 3; moduleType() is 4 (merkle-root multisig). The implementation verifies the message id's merkle proof, then recovers threshold signatures with ecrecover in validator order (!threshold on failure). It has no SSTORE or SLOAD, so nothing at this address can replace the set. Relayers call the Mailbox's process, not the validators. A validator whose account takes real code recovers to nothing; only its own code could vouch, which a relayer cannot run first: unfixed third-party. Whoever routes through it can point elsewhere, which moves the remedy and keeps the rating at INFORMATIONAL.

### Checks


- eth_getCode at block 26,680,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0xcb957a52ebe95ab8e956709bd31d32d5266df9b1: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- The ISM holds nothing; it only verifies messages.
- Ruled out: a set that can change: the code tail is part of the runtime and the implementation writes no storage.
- Ruled out: ERC-1271 or another path for a validator with code: none in the implementation.
- The census row stands for a family of clones of 0x75dce5ce; its sample ran through the sibling 0x7b24d80f, which has its own card.

### Questions

- Which route or Mailbox uses this clone was not established: the wVTRS route and the Mailbox's default ISM are the sibling 0x7b24d80f. If nothing uses it, it is not affected here.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: filed for task #4674 on the lead's ruling for fixed validator sets (Hyperlane static multisig ISM clone).
