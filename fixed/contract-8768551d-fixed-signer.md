---
id: contract-8768551d-fixed-signer
format: 2
title: Pool admin calls need a fixed co-signer key that must not take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the co-signer moves its own account to real code; no live party can then replace the
  key in this pool.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8768551d4dfc099577c6871e424b0d771c7b2328'
  code: decompiled
  code_url: code/0x1555f0cc0ed054543b552f1310ccb21f6da712c5d1978ea78ecba34872e82e40.sol
  copies: 63
  family: 769a51e1981afcac22ed8c8954ea0f07
value:
  usd: 13360
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Keep the co-signer 0xaa0afc85…8777 free of real code (an EIP-7702 delegation still works): nothing can
  replace it here.'
evidence_level: bytecode
checks:
- id: wcall
  bytecode: '0x8768551d4dfc099577c6871e424b0d771c7b2328'
  has: 73201c56d3c78ea3c4ffb9143870e4896ece6eeaa263148b9557
  says: the pool hands the admin call to the library's function 0x148b9557, run on the pool's own storage
  for:
  - what
- id: gate
  bytecode: '0x201c56d3c78ea3c4ffb9143870e4896ece6eeaa2'
  has: 5b600160a060020a033316600090815260078201602052604090206002015460ff1615156107b557600080fd5b50565b6107c187610789565b6014870154600160a060020a0316158015906107ee5750600083815260158801602052604090205460ff16155b80156107fa5750814311155b80156108b7575060148701546108b790600160a060020a031630
  says: 0x148b9557 requires an admin caller, a set signer, an unused nonce, a live deadline and the signer's signature
  for:
  - evidence-1
  - justification
  - what
- id: issigner
  bytecode: '0x201c56d3c78ea3c4ffb9143870e4896ece6eeaa2'
  has: 5b600080612b27612b21856139ad565b846139f0565b600160a060020a0395861695169490941494935050505056
  says: the signature check recovers the signer of the prefixed hash and compares it with the stored signer
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x201c56d3c78ea3c4ffb9143870e4896ece6eeaa2'
  has: 6020810390808403906000865af115
  says: the recovery calls the precompile with all remaining gas
  for:
  - evidence-1
- id: sigslot
  storage: '0x8768551d4dfc099577c6871e424b0d771c7b2328'
  slot: '0x14'
  is: '0x000000000000000000000000aa0afc85bc509270345bb579e6b3f4dffe4d8777'
  says: the stored signer is 0xaa0afc85bc509270345bb579e6b3f4dffe4d8777
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: empty
  says: the signer is a key with no code at the block
  for:
  - action
  - justification
- id: signernonce
  nonce: '0xaa0afc85bc509270345bb579e6b3f4dffe4d8777'
  is: 223
  says: the signer key has sent 223 transactions
  for:
  - notes
- id: wgate
  bytecode: '0x8768551d4dfc099577c6871e424b0d771c7b2328'
  has: 5b60185433600160a060020a0390811691161461099f57600080fd5b73201c56d3c78ea3c4ffb9143870e4896ece6eeaa263a3fee64b
  says: the signer setter (library 0xa3fee64b) runs only when the caller is the address in slot 0x18
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setterslot
  storage: '0x8768551d4dfc099577c6871e424b0d771c7b2328'
  slot: '0x18'
  is: '0x000000000000000000000000d15a48f4105f68eeb116f07f8415039940a3399a'
  says: slot 0x18 holds the factory 0xd15a48f4105f68eeb116f07f8415039940a3399a
  for:
  - evidence-2
  - justification
  - what
- id: fdisp
  bytecode: '0xd15a48f4105f68eeb116f07f8415039940a3399a'
  has: 6060604052600436106100325763ffffffff60e060020a6000350416636b0755478114610037578063dcc6825e1461009f575b60
  says: the factory's dispatcher has only two functions, 0x6b075547 and 0xdcc6825e
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fcreate
  bytecode: '0xd15a48f4105f68eeb116f07f8415039940a3399a'
  has: f08015156101db57600080fd5b600154909150600160a060020a03808316916356e28135911660
  says: after CREATE, the factory calls the signer setter 0x56e28135 on the pool it just created, with its stored
    signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: state
  storage: '0x8768551d4dfc099577c6871e424b0d771c7b2328'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000003'
  says: the pool is in state 3, the state reached after tokens are set
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8768551d4dfc099577c6871e424b0d771c7b2328'
  is: '7403424165893209292'
  says: the pool holds 7.40 ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-8768551d, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified pool: its admin call needs an admin caller plus co-signer 0xaa0afc85''s ECDSA signature;
    no ERC-1271; only the factory sets the co-signer, and only on a pool it has just created, so no live party replaces
    it. Moved to fixed-signer, PQ-17, INFORMATIONAL (candidate; who holds the admin flag stays open). Refuter agreed
    with no objection.'
related: []
---

## What happens

This pool lets an admin make calls from it only with an ECDSA signature from a co-signer key set at deployment. If that one key's account takes real code, every admin call reverts, and no live party can set another key. The pool holds 7.40 ETH and is in its token-distribution state.

## Evidence

- [0x148b9557](https://etherscan.io/address/0x201c56d3c78ea3c4ffb9143870e4896ece6eeaa2#code) needs an admin caller and the stored signer's recovered signature, with no other branch.
- Only [the factory](https://etherscan.io/address/0xd15a48f4105f68eeb116f07f8415039940a3399a#code) may set the signer, and it does so only on a pool it has just created.

## Reviewer notes

### Mechanism

The pool delegatecalls every entry to the unverified library 0x201c56d3…eaa2 on its own storage. Its admin call (pool 0x1fb75dbf, library 0x148b9557) first checks the caller's admin flag (mapping at slot 7, field +2), then requires signer (slot 0x14) != 0, an unused nonce (mapping at slot 0x15), block.number <= deadline, and that the signer recovered from the prefixed hash of (pool address, target, gas, value fields, nonce, deadline, data) equals the stored signer (library 0x2b12 -> 0x39f0, precompile with all gas). Only then is the nonce marked and the target called. The signer setter (pool 0x56e28135 -> library 0xa3fee64b) runs only for the caller in slot 0x18, the factory 0xd15a…399a, whose two functions each CREATE a new pool and call the setter on that pool. So the signer here can never change; if its account takes real code, recovery returns nothing and the admin call reverts for good.

### Checks

- Header facts: this address alone, at block 26,438,999; 63 addresses run this code.
- Ruled out: ERC-1271 for a signer with code: the check compares the recovered address with the stored signer and asks nothing else (library 0x2b12).
- Ruled out: A direct path for the signer: the only CALLER check in 0x148b9557 is the admin flag; the signature is always required, and an unset signer makes the call revert.
- Ruled out: Signed deposits: the pool's deposit (0xd0e30db0 -> library 0xcc135813) checks a whitelist flag, not a signature; the recovery helper is called from 0x148b9557 alone (one PUSH2 0x2b12 at 0x8b3).
- Ruled out: Rotation through the admin call itself: it calls out from the pool, so the setter sees the pool, not the factory, as caller.
- Ruled out: Fixed gas: the precompile gets all remaining gas.

### Questions

- Which addresses hold the admin flag in this pool (mapping at slot 7, byte 0 of field +2)? The setup transaction from factory 0xd15a48f4105f68eeb116f07f8415039940a3399a or the pool's logs would show whether any admin key is live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
