---
id: contract-dbccbc74-fixed-gas-recovery
format: 2
title: Oracle randomness proofs always fail here once EIP-8151 is live
status: candidate
severity: LOW
justification: The proof check dies for good, but the owner can point the game at a new random contract; nothing
  is held.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdbccbc74727b3623fc9284b9acab17c929999a89'
  code: bytecode
  code_url: https://etherscan.io/address/0xdbccbc74727b3623fc9284b9acab17c929999a89#code
  copies: 2
  family: 8b7c2aa5e6ebbe8fefad7851cadfd731
  upgradeable: 'no'
  admin: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Deploy a random source that gives the recovery all its gas, and point the game contract at it with its setter.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xdbccbc74727b3623fc9284b9acab17c929999a89'
  has: 60006001610bb8f192
  says: the code calls precompile 0x01 with a constant 3,000 gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: proof-msg
  bytecode: '0xdbccbc74727b3623fc9284b9acab17c929999a89'
  has: 50726f6f66204e4f5420736174697366696564
  says: the code holds the revert reason 'Proof NOT satisfied' that the callback gives when the proof fails
  for:
  - evidence-1
  - what
- id: cb-sender
  bytecode: '0xdbccbc74727b3623fc9284b9acab17c929999a89'
  has: 73656e646572206973206e6f74206f7261636c697a65
  says: the callback refuses senders other than the oracle ('sender is not oraclize')
  for:
  - what
- id: no-proxy
  storage: '0xdbccbc74727b3623fc9284b9acab17c929999a89'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: no-upgrade
  selector: '0xdbccbc74727b3623fc9284b9acab17c929999a89'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - justification
- id: locked
  call: '0xdbccbc74727b3623fc9284b9acab17c929999a89'
  fn: getRandomNumber()()
  from: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  reverts_with: Random number getter is NOT unlocked
  says: the owner cannot request random numbers at the block
  for:
  - what
- id: consumer
  call: '0xdbccbc74727b3623fc9284b9acab17c929999a89'
  fn: getRandomNumberArray(uint256)(uint256)
  args:
  - 0
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: sender is not Bonfire main contract address
  says: only the stored main contract can read the random numbers
  for:
  - what
- id: main
  call: '0xdbccbc74727b3623fc9284b9acab17c929999a89'
  fn: mainContractAddress()(address)
  is: '0x5a50911278f4d29122167f04d53ab1cde6e95102'
  says: the main contract this one serves
  for:
  - evidence-2
  - what
- id: main-uses
  call: '0x5a50911278f4d29122167f04d53ab1cde6e95102'
  fn: RandomContract()(address)
  is: '0xdbccbc74727b3623fc9284b9acab17c929999a89'
  says: the game contract reads its randomness from this address
  for:
  - evidence-2
  - what
- id: main-owner
  call: '0x5a50911278f4d29122167f04d53ab1cde6e95102'
  fn: owner()(address)
  is: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  says: the game contract's owner, the same account that owns this one
  for:
  - action
  - justification
- id: swap
  call: '0x5a50911278f4d29122167f04d53ab1cde6e95102'
  data: '0x9b4ecae4000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  is: 0x
  says: the owner's call to the game's random-contract setter succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: swap-other
  call: '0x5a50911278f4d29122167f04d53ab1cde6e95102'
  data: '0x9b4ecae4000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: sender is not the owner
  says: the setter is owner-only
  for:
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x63a2fa3d59c37683c779302d82efe8bf46ee29b1'
  min: 67
  says: the owner is an account that has sent transactions
  for:
  - justification
- id: eth-self
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdbccbc74727b3623fc9284b9acab17c929999a89'
  is: 0
  says: this address holds no ETH
  for:
  - justification
- id: eth-main
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5a50911278f4d29122167f04d53ab1cde6e95102'
  is: 0
  says: the game contract holds no ETH
  for:
  - justification
- id: oz1-12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the first known oracle sender's count in 2021
  for:
  - what
- id: oz1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: unchanged at the block
  for:
  - what
- id: oz2-13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second known oracle sender's count on 2021-08-10
  for:
  - what
- id: oz2-14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: its count on 2022-01-13
  for:
  - what
- id: oz2-now
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: unchanged at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-14
reviews:
- who: r-dbccbc74, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified Oraclize random source: its only precompile call has a fixed 3,000 gas and a failed
    proof reverts the answer. Re-rated MEDIUM to LOW, PQ-14: the only reader (game 0x5a50...5102) has an owner-only
    setter for its random source, and the same live owner owns both (the setter call from the owner succeeds), a
    setting on the contract that trusts it. Dormant (getter locked, oracle silent since January 2022). Refuter agreed;
    no correction by the reader. Candidate (bytecode evidence).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified Oraclize random source: its only precompile call has a fixed 3,000 gas and a failed proof reverts the answer. Re-rated MEDIUM to LOW, PQ-14: the only reader (game 0x5a50...5102) has an o..."
  claims: "fbbf04f70c4ea4838fb496e5167c1ee1b8920754b02c666c5faa618ff516cae2"
related: []
---

## What happens

It gets random numbers from the Oraclize oracle for its owner's game and checks each proof by a signature recovery given a fixed 3,000 gas. Under EIP-8151 that recovery fails, so every answer is refused. Requests are locked at this block; the oracle's known senders are silent since January 2022.

## Evidence

- The [deployed code](https://etherscan.io/address/0xdbccbc74727b3623fc9284b9acab17c929999a89#code) calls the recovery with a constant 3,000 gas and refuses the oracle's answer when the proof fails.
- The [game contract](https://etherscan.io/address/0x5a50911278f4d29122167f04d53ab1cde6e95102#code) reads its random numbers from this address, and its owner can replace that address.

## Reviewer notes

### Mechanism

Unverified code. The Oraclize random-proof routine (bytecode 0x4bba) calls precompile 0x01 with PUSH2 0x0bb8 (3,000 gas), keeps the success flag and reads the output word; on a failed call that word is the hash, not a signer. The two callers (0x3f12, 0x3fca, v=27 and v=28) compare the result with keccak of the session public key, so a failed recovery fails verifySig. The callback __callback(bytes32,string,bytes) (0x38bbfa50) first requires msg.sender to be the connector's cbAddress, then reverts 'Proof NOT satisfied' when the proof fails, so no random number is stored. getRandomNumber (owner only) asks the oracle; getRandomNumberArray answers only mainContractAddress (0x5a50…5102), whose RandomContract() is this address. The main contract's owner-only setter 0x9b4ecae4 rewrites RandomContract and emits SetRandomContract; the same EOA owns both contracts. At the block getRandomNumber reverts 'Random number getter is NOT unlocked' and clearMapping reverts 'Clear mapping is NOT unlocked'; unlocking runs through the main contract's staged owner functions (0x0fd0279e calls aa44ea00), which revert 'Please check the stage' at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a second recovery with all gas: the code has one CALL to precompile 0x01 (the 3,000-gas one) and no STATICCALL.
- Ruled out: recovery only in creation code: the 3,000-gas call is in the runtime code read at the block.
- Ruled out: a result that gates nothing: the callback's revert string 'Proof NOT satisfied' is in the code, and the decompiled callback stores a number only after the proof passes.
- Ruled out: an upgrade of this address: EIP-1967 slot empty and no upgradeTo; the fix is the game contract's setter, which succeeds from its owner and reverts for others at the block.
- Ruled out: CRITICAL for a fixed gas with no update path: the contract that trusts this one can switch to another random source, a simple update by one live owner (LOW).
- Ruled out: funds at stake: this address and the game contract hold 0 ETH at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
