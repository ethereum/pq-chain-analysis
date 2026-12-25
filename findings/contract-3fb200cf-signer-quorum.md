---
id: contract-3fb200cf-signer-quorum
format: 2
title: "Delivery receipts pass on two validators' ECDSA keys"
status: confirmed
severity: LOW
justification: "Two forged validator keys record a false delivery; the upgrader can change the code or the validators."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3fb200cfbd2965b72a6210783b0d66051a222cfd"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3fb200cfbd2965b72a6210783b0d66051a222cfd#code
  proxy_of: "0xc4d270413b7243cf5afb64b55618ca2ac956699d"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the contract to check post-quantum validator signatures."
evidence_level: bytecode
checks:
- id: "val1"
  call: "0x3fb200cfbd2965b72a6210783b0d66051a222cfd"
  fn: "isValidator(address)(bool)"
  args: ["0x66f4384e6c3626b4bf7272dcf36cb8318b22bc05"]
  is: true
  says: "the first signer of the latest delivery is in the stored validator set"
  for:
  - evidence-1
- id: "val2"
  call: "0x3fb200cfbd2965b72a6210783b0d66051a222cfd"
  fn: "isValidator(address)(bool)"
  args: ["0x6e1e8ec9cc0af7776d85ac58e76616bc53d2b15a"]
  is: true
  says: "the second signer of the latest delivery is in the stored validator set"
  for:
  - evidence-1
- id: "tx"
  tx: "0xaeee7a903aa348afeb259b24fb77a10b4d753d83653c93e31dda9916c8d53ff4"
  to: "0x3fb200cfbd2965b72a6210783b0d66051a222cfd"
  ok: true
  says: "the latest delivery transaction called this address and succeeded"
  for:
  - evidence-1
- id: "recover"
  call: "0x0000000000000000000000000000000000000001"
  data: "0x20f907ccd4fe891ec3ad631f396457292d8e67c62f57072345f1dfb593b35cb2000000000000000000000000000000000000000000000000000000000000001c7220ca42ceb4f924eaff8f1e1738646adc077e5c50195186f6587c6e30c413152cc4e3b4c968b63cdadcd882057931b80fa41ead13d0e1bf00d878ef8c878ebb1c"
  is: "0x00000000000000000000000066f4384e6c3626b4bf7272dcf36cb8318b22bc05"
  says: "the first signature of that delivery recovers to the validator it is checked against"
  for:
  - evidence-1
- id: "below"
  call: "0x3fb200cfbd2965b72a6210783b0d66051a222cfd"
  data: "0x40b321dea1a1a1a100000000000000000000000000000000000000000000000000000000b2b2b2b200000000000000000000000000000000000000000000000000000000f457313fcbe000eb71ff008d8004ce1562eb4b9b66cd552c299ddc222dfdfe0d0000000000000000000000000000000000000000000000000000000000071176d2d5ac2bb715b10b8c6868c2007b7561e7862df687788ce4146e0f8b51d596e3000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Below threshold"
  says: "a delivery with no signature is refused as below the threshold"
  for:
  - evidence-2
  - what
- id: "notval"
  call: "0x3fb200cfbd2965b72a6210783b0d66051a222cfd"
  data: "0x40b321dea1a1a1a100000000000000000000000000000000000000000000000000000000b2b2b2b200000000000000000000000000000000000000000000000000000000f457313fcbe000eb71ff008d8004ce1562eb4b9b66cd552c299ddc222dfdfe0d0000000000000000000000000000000000000000000000000000000000071176d2d5ac2bb715b10b8c6868c2007b7561e7862df687788ce4146e0f8b51d596e3000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000417220ca42ceb4f924eaff8f1e1738646adc077e5c50195186f6587c6e30c413152cc4e3b4c968b63cdadcd882057931b80fa41ead13d0e1bf00d878ef8c878ebb1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000413726120c8569c07a4347cbeb404b7d780a0442ac4f6830dcb60caeddb7c822c67a7a20c30e4b42617b9d7f919cbd46bd51740d28b973d4ae71c5ff8091b85d4e1b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "Not a validator"
  says: "signatures over other data recover addresses outside the set and are refused"
  for:
  - evidence-2
  - what
- id: "ecdsa"
  bytecode: "0xc4d270413b7243cf5afb64b55618ca2ac956699d"
  has: "0x60015afa"
  says: "the recovery precompile is called with all remaining gas, not a fixed stipend"
  for:
  - what
- id: "threshold"
  call: "0x3fb200cfbd2965b72a6210783b0d66051a222cfd"
  fn: "threshold()(uint256)"
  is: 2
  says: "a delivery needs two signatures today"
  for:
  - what
- id: "upgrader"
  call: "0x3fb200cfbd2965b72a6210783b0d66051a222cfd"
  fn: "upgrader()(address)"
  is: "0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6"
  says: "the account that may change the set and the threshold"
  for:
  - justification
  - action
- id: "setter"
  selector: "0xc4d270413b7243cf5afb64b55618ca2ac956699d"
  fn: "setValidator(address,bool)"
  says: "a function adds and removes validators"
  for:
  - justification
  - action
- id: "owner-now"
  call: "0x3fb200cfbd2965b72a6210783b0d66051a222cfd"
  fn: "owner()(address)"
  is: "0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "upgrade-ok"
  call: "0x3fb200cfbd2965b72a6210783b0d66051a222cfd"
  data: "0x4f1ef286000000000000000000000000c4d270413b7243cf5afb64b55618ca2ac956699d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6"
  is: "0x"
  says: "the upgrader can upgrade the contract by a direct call"
  for:
  - upgradeable
  - justification
  - action
- id: "upgrade-no"
  call: "0x3fb200cfbd2965b72a6210783b0d66051a222cfd"
  data: "0x4f1ef286000000000000000000000000c4d270413b7243cf5afb64b55618ca2ac956699d00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "Not upgrader"
  says: "another address cannot"
  for:
  - upgradeable
- id: "upgrader-live"
  nonce: "0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6"
  min: 21
  says: "the upgrader key has sent 21 transactions"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa5f-6fa3-74cf-a037-3964981392cc, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Deliveries are recorded on 2 validator ECDSA signatures; nothing is held or released by the check and a live upgrader can change code or validators: LOW fits."
  claims: "2b39561b2f5ad9a53dd29544da0e1ce2c723ecb1112290a5be179b4a6aa37760"
related:
- fortunefiproxy-3fb200cf-rotate-signer-before-migrating
---

## What happens

This contract records a delivery when both of its validators have signed the receipt with ECDSA. A quantum attacker who derives both keys can record a delivery that never happened, and contracts or services that trust the record would act on it.

## Evidence

- The [latest delivery](https://etherscan.io/tx/0xaeee7a903aa348afeb259b24fb77a10b4d753d83653c93e31dda9916c8d53ff4) carries two signatures that recover to two addresses the contract lists as validators.
- A delivery with no signature, and one whose signatures are over other data, are [refused](https://etherscan.io/address/0x3fb200cfbd2965b72a6210783b0d66051a222cfd#code) as below the threshold and as not a validator.

## Reviewer notes

### Mechanism

Deliveries enter at 0x40b321de: six static arguments, then an array of 65-byte signatures. The six arguments are hashed (0xf600fa83 returns that hash for them). For each signature the code calls ecrecover with all remaining gas, requires the recovered address to be greater than the previous one, so no duplicates, and set in the validators mapping at storage slot 1, else "Not a validator"; the count must then reach threshold() (2), else "Below threshold". On success it sets delivered[arg0], which isDelivered reads, and marks arg1 used. initialize now reverts "InvalidInitialization". Rated LOW (exposure rubric): the check records a delivery; one known operator can upgrade the contract.

### Checks

- eth_getCode at block 26,700,000: 133 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xc4d270413b7243cf5afb64b55618ca2ac956699d
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0x4b7ccecc46a7466fcf20bebff9e396b294afd7d6
- Sourcify for 0x3fb200cfbd2965b72a6210783b0d66051a222cfd: verified, name FortuneFiProxy
- Sourcify and Etherscan for 0xc4d270413b7243cf5afb64b55618ca2ac956699d: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Re-checked at block 26,700,000: upgradeToAndCall succeeds from the upgrader, a key with 21 transactions, and reverts "Not upgrader" from another address, so the implementation carries the upgrade path.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed at LOW; the upgrade calls answer the open question.
