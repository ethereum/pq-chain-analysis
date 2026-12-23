---
id: contract-ee723a38-fixed-signer
format: 2
title: Hyperlane ISM delivery stops if three of its fixed validators take real code
status: candidate
severity: INFORMATIONAL
justification: Five validators are fixed in the clone with threshold 3; three migrations stop delivery through it.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xee723a3828cd3eb79e205d0bd59c21947c5b7b78"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xee723a3828cd3eb79e205d0bd59c21947c5b7b78#code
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
  bytecode: "0xee723a3828cd3eb79e205d0bd59c21947c5b7b78"
  has: 363d3d373d3d3d3d60368038038091363936013d7375dce5ce0da64c6fd77a10689cd045391388e47c5af43d3d93803e603457fd5bf3
  says: the runtime is a Hyperlane meta-proxy delegating to 0x75dce5ce, with its validator set in the appended code
  for:
  - what
  - evidence-1
  - upgradeable
- id: tail
  bytecode: "0xee723a3828cd3eb79e205d0bd59c21947c5b7b78"
  has: 000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000050000000000000000000000003df4120f3886ddda92974fcb841409ef3fc54bba
  says: the code tail encodes threshold 3, five validators and the first of them
  for:
  - what
  - evidence-1
  - justification
- id: tail-rest
  bytecode: "0xee723a3828cd3eb79e205d0bd59c21947c5b7b78"
  has: 000000000000000000000000f23a0cfed521707285416c4a8213a247cf12b3680000000000000000000000009a13c690e1acf0224a27f4ca936a94866fd066670000000000000000000000001bb1264472ab5299ab9a576af570e5c8fe7a05fc0000000000000000000000000d007f953edc70082388aa8e64b9078400745628
  says: the code tail encodes the other four validators
  for:
  - what
  - evidence-1
- id: vt
  call: "0xee723a3828cd3eb79e205d0bd59c21947c5b7b78"
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - "0x3df4120f3886ddda92974fcb841409ef3fc54bba"
    - "0xf23a0cfed521707285416c4a8213a247cf12b368"
    - "0x9a13c690e1acf0224a27f4ca936a94866fd06667"
    - "0x1bb1264472ab5299ab9a576af570e5c8fe7a05fc"
    - "0x0d007f953edc70082388aa8e64b9078400745628"
  - 3
  says: validatorsAndThreshold returns the five fixed validators and threshold 3
  for:
  - what
  - evidence-1
  - justification
  - action
- id: mod
  call: "0xee723a3828cd3eb79e205d0bd59c21947c5b7b78"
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
  code: "0x3df4120f3886ddda92974fcb841409ef3fc54bba"
  is: empty
  says: the first validator has no code at the block
  for:
  - notes
- id: v1-unused
  nonce: "0x3df4120f3886ddda92974fcb841409ef3fc54bba"
  is: 0
  says: the first validator has never sent a transaction
  for:
  - notes
- id: route-ism
  call: "0x20e2ae0fd98e6506284da95398909c4025c75746"
  fn: interchainSecurityModule()(address)
  is: "0x7b24d80f1a610e2549d196263166915230206575"
  says: the wVTRS route now names the sibling 0x7b24d80f as its ISM, not this clone
  for:
  - evidence-3
  - notes
- id: default-ism
  call: "0x2a100bf6b03f5b63c2850e19d1a106f3ba9cb51a"
  fn: defaultIsm()(address)
  is: "0x7b24d80f1a610e2549d196263166915230206575"
  says: the Mailbox now names the sibling 0x7b24d80f as its default ISM, not this clone
  for:
  - evidence-3
  - notes
sources:
- who: "skylenet:T-01a2a1bc-aad1-765c-ac3e-ee8972b2205b, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This Hyperlane ISM passes a message only when ECDSA signatures recover to 3 of its 5 validators, fixed in its code. Validators that take real code stop counting; with three gone, delivery through it stops, and relayers cannot make them vouch.

## Evidence

- The [clone](https://etherscan.io/address/0xee723a3828cd3eb79e205d0bd59c21947c5b7b78#code) holds 5 validators and threshold 3 in its own code; nothing can change them.
- Its [implementation](https://etherscan.io/address/0x75dce5ce0da64c6fd77a10689cd045391388e47c#code) recovers each signature with ecrecover and has no owner, setter, upgrade or ERC-1271 function.
- The [wVTRS route](https://etherscan.io/address/0x20e2ae0fd98e6506284da95398909c4025c75746) and the [Mailbox](https://etherscan.io/address/0x2a100bf6b03f5b63c2850e19d1a106f3ba9cb51a) now name the sibling [0x7b24d80f](https://etherscan.io/address/0x7b24d80f1a610e2549d196263166915230206575) as their ISM, not this clone.

## Reviewer notes

### Mechanism

The 342-byte code is a Hyperlane meta-proxy: a 54-byte prefix delegatecalls 0x75dce5ce with the code tail, abi.encode(address[] validators, uint8 threshold), appended. validatorsAndThreshold returns 5 validators and threshold 3; moduleType() is 4 (merkle-root multisig). The implementation verifies the message id's merkle proof, then recovers threshold signatures with ecrecover in validator order (!threshold on failure). It has no SSTORE or SLOAD, so nothing at this address can replace the set. A validator whose account takes real code recovers to nothing; only its own code could vouch, which a relayer cannot run first: unfixed third-party. The wVTRS route and the Mailbox's default ISM named this clone from block 25,331,973 until blocks 25,422,897 and 25,422,898, and now name 0x7b24d80f.

### Checks

- eth_getCode at block 26,660,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,660,000: no answer
- Sourcify and Routescan for 0xee723a3828cd3eb79e205d0bd59c21947c5b7b78: not verified
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- The ISM holds nothing; it only verifies messages.
- The wVTRS route and the Mailbox's default ISM name 0x7b24d80f at the block.
- The first validator has no code and has sent no transaction.
- Ruled out: a set that can change: the code tail is part of the runtime and the implementation writes no storage.
- Ruled out: ERC-1271 or another path for a validator with code: none in the implementation.

### Questions

- Is this clone affected at the block? Neither the wVTRS route nor the Mailbox used it: both named it until blocks 25,422,897 and 25,422,898, then named 0x7b24d80f. It still runs the code.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: filed for task #4771 as a third clone of the Hyperlane static multisig ISM family; it was the temporary ISM of the wVTRS route and the Mailbox before 0x7b24d80f.
