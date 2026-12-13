---
id: fortunefiproxy-3fb200cf-rotate-signer-before-migrating
format: 2
title: Validators must rotate their keys before their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A validator that moves to real code stops counting; the upgrader can replace its key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  name: FortuneFiProxy
  code: bytecode
  code_url: https://etherscan.io/address/0x3fb200cfbd2965b72a6210783b0d66051a222cfd#code
  proxy_of: '0xc4d270413b7243cf5afb64b55618ca2ac956699d'
  copies: 2
  family: 443504ce933bbd9b499af113d032b322
  upgradeable: 'yes'
  admin: '0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 59
impact: liveness
action: Replace a validator's key with setValidator before that validator moves its account to real code.
evidence_level: bytecode
checks:
- id: name
  source: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  file: contracts/proxy/FortuneFiProxy.sol
  line: 6
  has: contract FortuneFiProxy is ERC1967Proxy
  says: the verified source at this address names the contract FortuneFiProxy
  for:
  - name
- id: ecdsa
  bytecode: '0xc4d270413b7243cf5afb64b55618ca2ac956699d'
  has: '0x60015afa'
  says: the recovery precompile is called with all remaining gas, not a fixed stipend
  for:
  - justification
  - what
- id: setlookup
  bytecode: '0xc4d270413b7243cf5afb64b55618ca2ac956699d'
  has: '0x8116600052600160205260ff60406000205416'
  says: the recovered address is read from the mapping at storage slot 1
  for:
  - what
- id: no1271
  bytecode: '0xc4d270413b7243cf5afb64b55618ca2ac956699d'
  has: '0x1626ba7e'
  absent: true
  says: there is no ERC-1271 check, so a signer that is a contract is never asked
  for:
  - what
- id: val1
  call: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  fn: isValidator(address)(bool)
  args:
  - '0x66f4384e6c3626b4bf7272dcf36cb8318b22bc05'
  is: true
  says: the first signer of the latest delivery is in the stored validator set
  for:
  - evidence-1
  - what
- id: val2
  call: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  fn: isValidator(address)(bool)
  args:
  - '0x6e1e8ec9cc0af7776d85ac58e76616bc53d2b15a'
  is: true
  says: the second signer of the latest delivery is in the stored validator set
  for:
  - evidence-1
  - what
- id: valslot
  storage: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  slot: '0xd93d6396b6473c2a2a58403dd568c7af17d2c237c82d618b6e23291d5cd9de46'
  is: 1
  says: that signer's entry in the validator mapping at slot 1 is set
  for:
  - what
- id: threshold
  call: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  fn: threshold()(uint256)
  is: 2
  says: a delivery needs two signatures today
  for:
  - what
- id: vcount
  call: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  fn: validatorCount()(uint256)
  is: 2
  says: the set holds two validators, so both must sign
  for:
  - what
- id: minthreshold
  call: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  fn: setThreshold(uint256)
  args:
  - 1
  from: '0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6'
  reverts_with: Bad threshold
  says: the threshold cannot be set below two
  for:
  - what
- id: below
  call: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  data: '0x40b321dea1a1a1a100000000000000000000000000000000000000000000000000000000b2b2b2b200000000000000000000000000000000000000000000000000000000f457313fcbe000eb71ff008d8004ce1562eb4b9b66cd552c299ddc222dfdfe0d0000000000000000000000000000000000000000000000000000000000071176d2d5ac2bb715b10b8c6868c2007b7561e7862df687788ce4146e0f8b51d596e3000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Below threshold
  says: a delivery with no signature is refused as below the threshold
  for:
  - evidence-2
  - what
- id: notval
  call: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  data: '0x40b321dea1a1a1a100000000000000000000000000000000000000000000000000000000b2b2b2b200000000000000000000000000000000000000000000000000000000f457313fcbe000eb71ff008d8004ce1562eb4b9b66cd552c299ddc222dfdfe0d0000000000000000000000000000000000000000000000000000000000071176d2d5ac2bb715b10b8c6868c2007b7561e7862df687788ce4146e0f8b51d596e3000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000417220ca42ceb4f924eaff8f1e1738646adc077e5c50195186f6587c6e30c413152cc4e3b4c968b63cdadcd882057931b80fa41ead13d0e1bf00d878ef8c878ebb1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413726120c8569c07a4347cbeb404b7d780a0442ac4f6830dcb60caeddb7c822c67a7a20c30e4b42617b9d7f919cbd46bd51740d28b973d4ae71c5ff8091b85d4e1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Not a validator
  says: signatures over other data recover addresses outside the set and are refused
  for:
  - evidence-2
  - what
- id: replayused
  call: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  data: '0x40b321de5ad9ac02a9af8500c5bdd42a423f8eaba02eb8600ce09a5498b33f3aa8dfe09f65d314e3b79958f86ab9d6330b0b477de840f0ce2990f5e85a2b3fb3063a58d3f457313fcbe000eb71ff008d8004ce1562eb4b9b66cd552c299ddc222dfdfe0d0000000000000000000000000000000000000000000000000000000000071176d2d5ac2bb715b10b8c6868c2007b7561e7862df687788ce4146e0f8b51d596e3000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000417220ca42ceb4f924eaff8f1e1738646adc077e5c50195186f6587c6e30c413152cc4e3b4c968b63cdadcd882057931b80fa41ead13d0e1bf00d878ef8c878ebb1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413726120c8569c07a4347cbeb404b7d780a0442ac4f6830dcb60caeddb7c822c67a7a20c30e4b42617b9d7f919cbd46bd51740d28b973d4ae71c5ff8091b85d4e1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Already delivered
  says: the delivery of that transaction is recorded and cannot be sent again
  for:
  - notes
- id: isdelivered
  call: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  fn: isDelivered(bytes32)(bool)
  args:
  - '0x5ad9ac02a9af8500c5bdd42a423f8eaba02eb8600ce09a5498b33f3aa8dfe09f'
  is: true
  says: the delivery id of that transaction is marked delivered
  for:
  - what
- id: tx
  tx: '0xaeee7a903aa348afeb259b24fb77a10b4d753d83653c93e31dda9916c8d53ff4'
  to: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  ok: true
  says: the latest delivery transaction called this address and succeeded
  for:
  - evidence-1
  - what
- id: hash
  call: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  data: '0xf600fa835ad9ac02a9af8500c5bdd42a423f8eaba02eb8600ce09a5498b33f3aa8dfe09f65d314e3b79958f86ab9d6330b0b477de840f0ce2990f5e85a2b3fb3063a58d3f457313fcbe000eb71ff008d8004ce1562eb4b9b66cd552c299ddc222dfdfe0d0000000000000000000000000000000000000000000000000000000000071176d2d5ac2bb715b10b8c6868c2007b7561e7862df687788ce4146e0f8b51d596e30000000000000000000000000000000000000000000000000000000000000002'
  is: '0x20f907ccd4fe891ec3ad631f396457292d8e67c62f57072345f1dfb593b35cb2'
  says: this view returns the message hash of the six delivery arguments
  for:
  - what
- id: recover
  call: '0x0000000000000000000000000000000000000001'
  data: '0x20f907ccd4fe891ec3ad631f396457292d8e67c62f57072345f1dfb593b35cb2000000000000000000000000000000000000000000000000000000000000001c7220ca42ceb4f924eaff8f1e1738646adc077e5c50195186f6587c6e30c413152cc4e3b4c968b63cdadcd882057931b80fa41ead13d0e1bf00d878ef8c878ebb1c'
  is: '0x00000000000000000000000066f4384e6c3626b4bf7272dcf36cb8318b22bc05'
  says: the first signature of that delivery recovers to the validator it is checked against
  for:
  - evidence-1
  - what
- id: setter
  selector: '0xc4d270413b7243cf5afb64b55618ca2ac956699d'
  fn: setValidator(address,bool)
  says: a function adds and removes validators
  for:
  - action
  - evidence-3
  - justification
  - what
- id: upgrader
  call: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  fn: upgrader()(address)
  is: '0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6'
  says: the account that may change the set and the threshold
  for:
  - action
  - evidence-3
  - what
- id: gate
  call: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  fn: setValidator(address,bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - true
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Not upgrader
  says: an account that is not the upgrader cannot change the set
  for:
  - action
  - evidence-3
  - justification
  - what
- id: open
  call: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  fn: setValidator(address,bool)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - true
  from: '0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6'
  is: 0x
  says: a call that adds a validator from the upgrader succeeds at the block
  for:
  - action
  - justification
  - what
- id: initused
  call: '0x3fb200cfbd2965b72a6210783b0d66051a222cfd'
  fn: initialize(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  reverts_with: '0xf92ee8a9'
  says: initialization is spent and cannot be run again
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3fb200cf-2, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-69, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FortuneFiProxy 0x3fb200cf, unverified implementation read from bytecode through the EIP-1967 proxy
    at the block: a delivery is recorded only when two signatures recover to addresses in the stored validator set
    (threshold 2, and setThreshold refuses 1), so a validator whose account takes real code stops counting until
    the upgrader 0x4b7ccecc adds a replacement with setValidator and removes the old key. The upgrader has no code
    and nonce 21 and a setValidator call from it succeeds. INFORMATIONAL, PQ-17, impact liveness. Correction after
    the first refuter: the justification said nothing breaks unless a validator moves, but the real deliveries leave
    only 2,814 gas under their sender''s limit (210,360 limit, 207,546 used) while the change adds 6,200 for the
    two recoveries, so they run out of gas at activation with nobody migrating. I rewrote the justification, named
    the gas issue in the reviewer notes and added a sender-gas row for this address (ord 49369) so the two issues
    are filed separately. A fresh refuter then agreed, and a model check accepted the corrected card. Filed as a
    candidate because the implementation has no verified source.'
- who: "reader-69"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The delivery's two signatures recover to the validators stored in slot 1 (threshold 2 of 2), the code has no ERC-1271 path, and setValidator is open to the upgrader at the block: the notice holds."
  claims: "e2a1d80c69d43854ad81301b332289a2f2283cf098222d1f8bf75e5506718112"
related: []
---

## What happens

A delivery is recorded once two validators sign the same receipt. Each signature is recovered with ECDSA and must come from the stored validator set. A validator whose account takes real code stops counting, so deliveries stop until the upgrader replaces its key; a delegation still signs.

## Evidence

- The [latest delivery](https://etherscan.io/tx/0xaeee7a903aa348afeb259b24fb77a10b4d753d83653c93e31dda9916c8d53ff4) carries two signatures that recover to two addresses the contract lists as validators.
- A delivery with no signature, and one whose signatures are over other data, are [refused](https://etherscan.io/address/0x3fb200cfbd2965b72a6210783b0d66051a222cfd#code) as below the threshold and as not a validator.
- setValidator changes the set, and only the [upgrader](https://etherscan.io/address/0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6) can call it.

## Reviewer notes

### Mechanism

Deliveries enter at 0x40b321de: six static arguments, then an array of 65-byte signatures. The six arguments are hashed (0xf600fa83 returns that hash for them). For each signature the code calls ecrecover with all remaining gas, requires the recovered address to be greater than the previous one, so no duplicates, and set in the validators mapping at storage slot 1, else "Not a validator"; the count must then reach threshold() (2), else "Below threshold". On success it sets delivered[arg0], which isDelivered reads, and marks arg1 used. setValidator(address,bool) writes that mapping and validatorCount; setThreshold, setUpgrader and upgradeToAndCall carry the same gate, msg.sender == upgrader in storage slot 6, 0x4b7c...d7D6, an account with no code and nonce 21 at the block. initialize now reverts "InvalidInitialization".

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount on the recovery: the precompile is called with GAS, not a constant (bytes 60015afa, once in the runtime code), so a stipend cannot run out.
- Ruled out: an ERC-1271 path for a validator with real code: the runtime code has no 0x1626ba7e selector, so a contract account cannot sign here today either.
- Ruled out: a signature another party holds and the contract re-checks later: the signatures are checked in the call that records the delivery; nothing re-reads them.
- Ruled out: another function that records a delivery: the delivered mapping at slot 4 is written only inside 0x40b321de; the batch function 0x51f19e6c requires a delivery to exist and writes slot 8.
- Ruled out: the upgrader being unable to act: it has no code and nonce 21 at the block, and a setValidator call from it succeeds.
- Ruled out: the threshold falling to one: setThreshold refuses 1 with "Bad threshold".
- Ruled out: the other address that runs this code: 2 addresses do; this card is this address's own, which had 59 calls in the 90 days to the block.
- Ruled out: value: the proxy holds 0 ETH at the block; the card makes no claim about tokens held.
- Ruled out: re-initialisation: initialize reverts "InvalidInitialization".
- Ruled out: a delivery that fails with nobody migrating: the real deliveries leave 2,814 gas under their sender's limit (210,360 limit, 207,546 used), while the change adds 6,200 for their two recoveries, so they run out of gas at activation; that is a rated sender-gas issue of its own, and a sender-gas row is added for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
