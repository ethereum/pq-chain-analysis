---
id: testvesting-9b187893-rotate-signer-before-migrating
format: 2
title: DOP TestVesting unlocks stop if the unlock signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Unlock stops if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  name: TestVesting
  project: dop
  code: verified
  code_url: https://etherscan.io/address/0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3127330df771d3d6ca8d25967e3a43af35bab3c4'
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with updateSigner before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  file: contracts/modules/Vesting.sol
  lines:
  - 407
  - 412
  has: if (signer != hash.recover(signature)) {
  says: the signature over the caller, random and deadline must recover with ECDSA to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: unlock-sig
  source: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  file: contracts/modules/Vesting.sol
  lines:
  - 311
  - 318
  has: _validateSignature(_UNLOCK_TYPEHASH, random, deadline, signature);
  says: unlock needs a prior migration and the signer's signature
  for:
  - evidence-1
  - justification
  - what
- id: unlock-pay
  source: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  file: contracts/modules/Vesting.sol
  lines:
  - 328
  - 331
  has: DOP.safeTransferFrom(holder, msg.sender, toUnlock);
  says: unlock pulls the caller's newly unlocked tokens from the holder
  for:
  - evidence-1
  - what
- id: zero-revert
  source: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 151
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as an invalid signature
  for:
  - what
- id: zero-throw
  source: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover then reverts with ECDSAInvalidSignature
  for:
  - what
- id: rotate
  source: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  file: contracts/modules/Vesting.sol
  lines:
  - 358
  - 360
  has: function updateSigner(address newSigner) external onlyOwner {
  says: the owner can call updateSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-set
  source: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  file: contracts/modules/Vesting.sol
  lines:
  - 455
  - 467
  has: signer = newSigner;
  says: updateSigner stores any new non-zero signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: migrate-window
  source: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  file: contracts/modules/Vesting.sol
  lines:
  - 283
  - 288
  has: if (block.number < START_BLOCK_NUMBER - _INITIAL_CYCLE_BLOCKS || START_BLOCK_NUMBER <= block.number) {
  says: migrate runs only in the blocks before START_BLOCK_NUMBER
  for:
  - evidence-3
  - what
- id: start-immutable
  source: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  file: contracts/modules/Vesting.sol
  lines:
  - 73
  - 74
  has: uint256 public immutable START_BLOCK_NUMBER;
  says: START_BLOCK_NUMBER is fixed at deployment
  for:
  - what
- id: start
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: START_BLOCK_NUMBER()(uint256)
  is: '23018627'
  says: migration ended at block 23,018,627
  for:
  - evidence-3
  - what
- id: release-block
  source: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  file: contracts/modules/Vesting.sol
  lines:
  - 204
  - 205
  has: uint256 actualCycleStartBlockNumber = cycleStartBlockNumber = block.number;
  says: each release records its block
  for:
  - notes
- id: last-release
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: cycleStartBlockNumber()(uint256)
  is: '23019632'
  says: release last ran at block 23,019,632
  for:
  - notes
- id: next-cycle
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: nextCycle()(uint256)
  is: '21'
  says: 21 cycles (0 to 20) were released
  for:
  - notes
- id: signer
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: signer()(address)
  is: '0x96f9eb5c2db9632b0b191ba29b22a1d73a77b9f6'
  says: the stored signer
  for:
  - action
  - what
- id: signer-code
  code: '0x96f9eb5c2db9632b0b191ba29b22a1d73a77b9f6'
  is: empty
  says: the signer has no code
  for:
  - notes
- id: signer-nonce
  nonce: '0x96f9eb5c2db9632b0b191ba29b22a1d73a77b9f6'
  is: 0
  says: the signer has never sent a transaction
  for:
  - notes
- id: owner
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: owner()(address)
  is: '0x3127330df771d3d6ca8d25967e3a43af35bab3c4'
  says: the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x3127330df771d3d6ca8d25967e3a43af35bab3c4'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x3127330df771d3d6ca8d25967e3a43af35bab3c4'
  min: 49
  says: the owner has sent transactions
  for:
  - notes
- id: holder
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: holder()(address)
  is: '0x3127330df771d3d6ca8d25967e3a43af35bab3c4'
  says: the holder the tokens come from is the owner's account
  for:
  - what
  - whose
- id: dop
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: DOP()(address)
  is: '0x562ea7a0c2415b4cb3a3dab92998ca7816841e1a'
  says: the token unlock pays
  for:
  - notes
- id: dop-name
  call: '0x562ea7a0c2415b4cb3a3dab92998ca7816841e1a'
  fn: name()(string)
  is: TestDOP
  says: that token is named TestDOP
  for:
  - evidence-1
  - what
- id: holder-bal
  call: '0x562ea7a0c2415b4cb3a3dab92998ca7816841e1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3127330df771d3d6ca8d25967e3a43af35bab3c4'
  is: '16941363378859178113532026598'
  says: the holder holds about 16.9 billion TestDOP
  for:
  - whose
- id: allowance
  call: '0x562ea7a0c2415b4cb3a3dab92998ca7816841e1a'
  fn: allowance(address,address)(uint256)
  args:
  - '0x3127330df771d3d6ca8d25967e3a43af35bab3c4'
  - '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  is: '21645293338607114635413185426'
  says: the holder lets this contract pull its TestDOP
  for:
  - notes
- id: pull-works
  call: '0x562ea7a0c2415b4cb3a3dab92998ca7816841e1a'
  fn: transferFrom(address,address,uint256)(bool)
  args:
  - '0x3127330df771d3d6ca8d25967e3a43af35bab3c4'
  - '0x009c4e059c8c79b9228337b622d0b2db6159f7bb'
  - '1'
  from: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  is: 'true'
  says: this contract can pull TestDOP from the holder at the block
  for:
  - notes
- id: self-dop
  call: '0x562ea7a0c2415b4cb3a3dab92998ca7816841e1a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  is: '0'
  says: this contract holds no TestDOP
  for:
  - whose
- id: self-legacy
  call: '0xfd859f446b2842f93a6a40e8a7dca1ce747d4d3e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  is: '0'
  says: this contract holds no legacy token
  for:
  - notes
- id: self-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  is: '0'
  says: this contract holds no ETH
  for:
  - whose
- id: migrations
  logs: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  topic: '0xa232a10c84d1bf9c9c10dd90dbbce0139e7375fabe79c7bc71d458af98ba4552'
  from: 23018427
  to: 23018626
  count: 8
  says: eight migrations happened in the migration window
  for:
  - what
- id: migrate-tx
  tx: '0x869ee8a11794bbd5dfdec4029e142af5d4aca801b90692238b448c81ea8db836'
  to: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  ok: true
  says: a migration in the window
  for:
  - evidence-3
- id: team
  source: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  file: contracts/modules/Vesting.sol
  lines:
  - 31
  - 36
  has: '@author DOP Team.'
  says: the verified source names the DOP team
  for:
  - project
  - what
- id: mig-has-1
  logs: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  topic: '0xa232a10c84d1bf9c9c10dd90dbbce0139e7375fabe79c7bc71d458af98ba4552'
  from: 23018427
  to: 23018626
  has: 009c4e059c8c79b9228337b622d0b2db6159f7bb
  says: 0x009c4e05 migrated in the window
  for:
  - what
- id: mig-1
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: migrations(address)(uint256,uint256,uint256)
  args:
  - '0x009c4e059c8c79b9228337b622d0b2db6159f7bb'
  is:
  - '100000000000000000000000'
  - '48727272727265158314119'
  - '4619904930118'
  says: '0x009c4e05: migrated, already unlocked, share'
  for:
  - what
  - whose
- id: due-1
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: getUnlock(address)(uint256,uint256,uint256)
  args:
  - '0x009c4e059c8c79b9228337b622d0b2db6159f7bb'
  is:
  - '63999999999990058681242'
  - '51999999999991922678517'
  - '11999999999998136002725'
  says: 0x009c4e05 can unlock more than it has unlocked so far
  for:
  - what
  - whose
- id: mig-has-2
  logs: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  topic: '0xa232a10c84d1bf9c9c10dd90dbbce0139e7375fabe79c7bc71d458af98ba4552'
  from: 23018427
  to: 23018626
  has: 082c5497379909c473ccfdd0e6ab0fdce75bfeeb
  says: 0x082c5497 migrated in the window
  for:
  - what
- id: mig-2
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: migrations(address)(uint256,uint256,uint256)
  args:
  - '0x082c5497379909c473ccfdd0e6ab0fdce75bfeeb'
  is:
  - '10000000000000000000000'
  - '0'
  - '461990493011'
  says: '0x082c5497: migrated, already unlocked, share'
  for:
  - what
- id: due-2
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: getUnlock(address)(uint256,uint256,uint256)
  args:
  - '0x082c5497379909c473ccfdd0e6ab0fdce75bfeeb'
  is:
  - '6399999999987923388983'
  - '5199999999990187753553'
  - '1199999999997735635430'
  says: 0x082c5497 can unlock more than it has unlocked so far
  for:
  - what
- id: mig-has-3
  logs: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  topic: '0xa232a10c84d1bf9c9c10dd90dbbce0139e7375fabe79c7bc71d458af98ba4552'
  from: 23018427
  to: 23018626
  has: 6ea61d7b479ecbfb1d7d42b05f77b7457a0ea360
  says: 0x6ea61d7b migrated in the window
  for:
  - what
- id: mig-3
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: migrations(address)(uint256,uint256,uint256)
  args:
  - '0x6ea61d7b479ecbfb1d7d42b05f77b7457a0ea360'
  is:
  - '10000000000000000000000'
  - '1061363636361633601793'
  - '461990493011'
  says: '0x6ea61d7b: migrated, already unlocked, share'
  for:
  - what
- id: due-3
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: getUnlock(address)(uint256,uint256,uint256)
  args:
  - '0x6ea61d7b479ecbfb1d7d42b05f77b7457a0ea360'
  is:
  - '6399999999987923388983'
  - '5199999999990187753553'
  - '1199999999997735635430'
  says: 0x6ea61d7b can unlock more than it has unlocked so far
  for:
  - what
- id: mig-has-4
  logs: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  topic: '0xa232a10c84d1bf9c9c10dd90dbbce0139e7375fabe79c7bc71d458af98ba4552'
  from: 23018427
  to: 23018626
  has: b09540cdb198d8ae82710e95c53c6cdebc7680a8
  says: 0xb09540cd migrated in the window
  for:
  - what
- id: mig-4
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: migrations(address)(uint256,uint256,uint256)
  args:
  - '0xb09540cdb198d8ae82710e95c53c6cdebc7680a8'
  is:
  - '300000000000000000000000'
  - '20413043478260644409508'
  - '13859714790356'
  says: '0xb09540cd: migrated, already unlocked, share'
  for:
  - what
- id: due-4
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: getUnlock(address)(uint256,uint256,uint256)
  args:
  - '0xb09540cdb198d8ae82710e95c53c6cdebc7680a8'
  is:
  - '191999999999997882241569'
  - '155999999999998279321299'
  - '35999999999999602920270'
  says: 0xb09540cd can unlock more than it has unlocked so far
  for:
  - what
- id: mig-has-5
  logs: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  topic: '0xa232a10c84d1bf9c9c10dd90dbbce0139e7375fabe79c7bc71d458af98ba4552'
  from: 23018427
  to: 23018626
  has: d7ff9762642b0d2132931d215f5af0e822540b2e
  says: 0xd7ff9762 migrated in the window
  for:
  - what
- id: mig-5
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: migrations(address)(uint256,uint256,uint256)
  args:
  - '0xd7ff9762642b0d2132931d215f5af0e822540b2e'
  is:
  - '1190000000000000000000000'
  - '82523913043477150489336'
  - '54976868668412'
  says: '0xd7ff9762: migrated, already unlocked, share'
  for:
  - what
- id: due-5
  call: '0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e'
  fn: getUnlock(address)(uint256,uint256,uint256)
  args:
  - '0xd7ff9762642b0d2132931d215f5af0e822540b2e'
  is:
  - '761599999999989752478486'
  - '618799999999991673888771'
  - '142799999999998078589715'
  says: 0xd7ff9762 can unlock more than it has unlocked so far
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9b187893, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DOP TestVesting: unlock pays only against an ECDSA signature from the stored signer 0x96f9 (no
    code), checked in the same call with a deadline and single-use random; a zero recovery reverts ECDSAInvalidSignature;
    no ERC-1271. The owner (EOA, nonce 49) can updateSigner and so can already void issued signatures: PQ-17, not
    PQ-15. Migration closed at block 23,018,627; five migrated accounts can still unlock TestDOP (a test token,
    $0). LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed and noted the title implied the signer rotates;
    I retitled it and resubmitted.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Vesting.sol requires the stored signer's ECDSA signature for unlock and permits owner rotation; pinned checks show five accounts with pending unlocks and funded allowance, with no duplicate."
  claims: "b4afb359400443331174175a46b1ebb54834c4d140c31256df0cd490c9a3ddcc"
related: []
---

## What happens

DOP's TestVesting pays migrated accounts their TestDOP from the owner's account against a signature of one stored signer key. Migration ended at block 23,018,627; five accounts still have TestDOP to unlock. If the signer's account takes real code, unlock reverts until the owner sets a new signer.

## Evidence

- [unlock](https://etherscan.io/address/0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e#code) needs a signature that recovers with ECDSA to the stored signer, then pulls TestDOP from the holder.
- [updateSigner](https://etherscan.io/address/0x9b1878930f650fb2f63fc47875ef5f5bccb1c66e#code) lets the owner, an account without code, replace the signer.
- A [migration](https://etherscan.io/tx/0x869ee8a11794bbd5dfdec4029e142af5d4aca801b90692238b448c81ea8db836) in the window that closed at block 23,018,627.

## Reviewer notes

### Mechanism

unlock (Vesting.sol 311-339) requires a prior migration, then _validateSignature (396-413) checks the deadline, marks the random as used, hashes the caller, random and deadline under EIP-712, and requires ECDSA.recover to equal the stored signer. It then pulls the caller's newly unlocked TestDOP from the holder with safeTransferFrom. The holder is the owner's account: it holds about 16.9 billion TestDOP, allows this contract to pull them, and a pull from this contract succeeds at the block. This contract holds no TestDOP, legacy token or ETH. migrate uses the same signature check but only before START_BLOCK_NUMBER (23,018,627, immutable), so it is closed for good. Eight Migrate events in its window come from five accounts; each can still unlock more than it has (getUnlock above migrations.unlocked). release, which only the dedicated caller runs, last ran at block 23,019,632, after 21 cycles. The signer has no code and has never sent a transaction. The owner, an account without code, can replace it with updateSigner (358-360, 455-467). Under EIP-8151 ecrecover returns zero for a signer with real code; OpenZeppelin's recover then reverts with ECDSAInvalidSignature, so every unlock reverts until a new signer is set. An EIP-7702 delegation at the signer still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _validateSignature calls ECDSA.recover alone (line 410).
- Ruled out: a signature others already acted on and the contract checks later: an unlock signature is checked in the same call that pays, and the owner can void every outstanding one with updateSigner.
- Ruled out: migrate as a live path: its window ended at block 23,018,627 and START_BLOCK_NUMBER is immutable.
- Ruled out: a direct path inside the contract: unlock has no branch without the signature; the holder could send TestDOP itself, outside this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
