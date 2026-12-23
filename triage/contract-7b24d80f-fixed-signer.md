---
id: contract-7b24d80f-fixed-signer
format: 2
title: Hyperlane ISM delivery stops if three of its fixed validators take real code
status: candidate
severity: INFORMATIONAL
justification: Five validators are fixed in the clone with threshold 3; three migrations stop the route's inbound messages.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: "0x7b24d80f1a610e2549d196263166915230206575"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7b24d80f1a610e2549d196263166915230206575#code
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
  bytecode: "0x7b24d80f1a610e2549d196263166915230206575"
  has: 363d3d373d3d3d3d60368038038091363936013d7375dce5ce0da64c6fd77a10689cd045391388e47c5af43d3d93803e603457fd5bf3
  says: the runtime is a Hyperlane meta-proxy delegating to 0x75dce5ce, with its validator set in the appended code
  for:
  - what
  - evidence-1
  - upgradeable
- id: tail
  bytecode: "0x7b24d80f1a610e2549d196263166915230206575"
  has: 000000000000000000000000000000000000000000000000000000000000000300000000000000000000000000000000000000000000000000000000000000050000000000000000000000006f173fd479df968314d55ea7f53ea883235a6cfc
  says: the code tail encodes threshold 3, five validators and the first of them
  for:
  - what
  - evidence-1
  - justification
- id: tail-rest
  bytecode: "0x7b24d80f1a610e2549d196263166915230206575"
  has: 000000000000000000000000334d60ffdef4e3b5b4b99a5311fa89fd37aa682300000000000000000000000067891a75654761b513188b835234e32f45b9269d000000000000000000000000657b019b19578d8a3ef30b88c4d3873d1b5acd80000000000000000000000000ab15c194a1cf7d09587be2ec7adf39a2014a415f
  says: the code tail encodes the other four validators
  for:
  - what
  - evidence-1
- id: vt
  call: "0x7b24d80f1a610e2549d196263166915230206575"
  fn: validatorsAndThreshold(bytes)(address[],uint8)
  args:
  - 0x
  is:
  - - "0x6f173fd479df968314d55ea7f53ea883235a6cfc"
    - "0x334d60ffdef4e3b5b4b99a5311fa89fd37aa6823"
    - "0x67891a75654761b513188b835234e32f45b9269d"
    - "0x657b019b19578d8a3ef30b88c4d3873d1b5acd80"
    - "0xab15c194a1cf7d09587be2ec7adf39a2014a415f"
  - 3
  says: validatorsAndThreshold returns the five fixed validators and threshold 3
  for:
  - what
  - evidence-1
  - justification
  - action
- id: mod
  call: "0x7b24d80f1a610e2549d196263166915230206575"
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
- id: route-ism
  call: "0x20e2ae0fd98e6506284da95398909c4025c75746"
  fn: interchainSecurityModule()(address)
  is: "0x7b24d80f1a610e2549d196263166915230206575"
  says: the wVTRS warp route checks its inbound messages with this ISM
  for:
  - what
  - evidence-3
  - action
  - notes
- id: default-ism
  call: "0x2a100bf6b03f5b63c2850e19d1a106f3ba9cb51a"
  fn: defaultIsm()(address)
  is: "0x7b24d80f1a610e2549d196263166915230206575"
  says: the Mailbox also uses it as its default ISM
  for:
  - notes
- id: route-holds
  call: "0x74950fc112473caba58193c6bf6412a6f1e4d7d2"
  fn: balanceOf(address)(uint256)
  args:
  - "0x20e2ae0fd98e6506284da95398909c4025c75746"
  is: "5983334141890942936311228"
  says: the route holds 5,983,334.14 wVTRS of collateral
  for:
  - evidence-3
  - notes
- id: sample
  tx: "0xc88709d585557271b9f00657ad76b6d24cafeab4964d540d621d600442f9c097"
  to: "0x2a100bf6b03f5b63c2850e19d1a106f3ba9cb51a"
  ok: true
  says: a relayer delivered a message to the route through the Mailbox, checked by this ISM
  for:
  - what
  - evidence-3
  - notes
- id: v1-empty
  code: "0x6f173fd479df968314d55ea7f53ea883235a6cfc"
  is: empty
  says: the first validator has no code at the block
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

This Hyperlane ISM passes a message only when ECDSA signatures recover to 3 of its 5 validators, fixed in its code. A wVTRS route uses it. Validators that take real code stop counting; with three gone, messages stop and relayers cannot make them vouch.

## Evidence

- [The clone](https://etherscan.io/address/0x7b24d80f1a610e2549d196263166915230206575#code) holds 5 validators and threshold 3 in its own code; nothing can change them.
- [Its implementation](https://etherscan.io/address/0x75dce5ce0da64c6fd77a10689cd045391388e47c#code) recovers each signature with ecrecover and has no owner, setter, upgrade or ERC-1271 function.
- A [relayer's delivery](https://etherscan.io/tx/0xc88709d585557271b9f00657ad76b6d24cafeab4964d540d621d600442f9c097) to the wVTRS route, which holds 5,983,334 wVTRS, ran through it.

## Reviewer notes

### Mechanism

The 342-byte code is a Hyperlane meta-proxy: a 54-byte prefix delegatecalls 0x75dce5ce with the code tail, abi.encode(address[] validators, uint8 threshold), appended. validatorsAndThreshold returns 5 validators and threshold 3; moduleType() is 4 (merkle-root multisig). The implementation verifies the message id's merkle proof, then recovers threshold signatures with ecrecover in validator order (!threshold on failure). It has no SSTORE or SLOAD, so nothing at this address can replace the set. It is the ISM of warp route 0x20e2ae0f and the default ISM of Mailbox 0x2a100bf6; relayers call process, not the validators. A validator whose account takes real code recovers to nothing; only its own code could vouch, which a relayer cannot run first: unfixed third-party. The route owner 0x88999248 can point the route at another ISM, which moves the remedy elsewhere and keeps the rating at INFORMATIONAL: delivery stops, nothing is lost for good.

### Checks


- eth_getCode at block 26,680,000: 342 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0x7b24d80f1a610e2549d196263166915230206575: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- The route's collateral is wVTRS, unpriced: not in value.usd. Bridgers from domain 1943 wait on this ISM.
- Ruled out: a set that can change: the code tail is part of the runtime and the implementation writes no storage.
- Ruled out: ERC-1271 or another path for a validator with code: none in the implementation.
- The five validators have no code at the block (the first is checked; the others were read the same way).

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: filed for task #4674 on the lead's ruling for fixed validator sets: it is the family member the census sample ran through.
