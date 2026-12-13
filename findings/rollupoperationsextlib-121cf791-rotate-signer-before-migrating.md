---
id: rollupoperationsextlib-121cf791-rotate-signer-before-migrating
format: 2
title: Validators must rotate attester keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a validator moves its account to real code, and it can rotate its attester
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  name: RollupOperationsExtLib
  code: verified
  code_url: https://etherscan.io/address/0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f#code
  copies: 2
  family: e367ced03a110dba579ad7fb932cefc4
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell validators to exit and re-deposit with a new attester key before moving an attester account to real
  code.
evidence_level: source
checks:
- id: code
  code: '0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  is: contract
  bytes: 24532
  says: this address holds contract code of 24,532 bytes, the library
  for:
  - notes
- id: links
  bytecode: '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  has: '0x73121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  says: the rollup's runtime code embeds this library address as a PUSH20, so its library calls go here
  for:
  - evidence-2
  - what
- id: recover
  source: '0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  file: src/core/libraries/rollup/ValidatorSelectionLib.sol
  line: 363
  has: stack.reconstructedCommittee[i] = ECDSA.recover(digest, v, r, s);
  says: each signing committee member's address is recovered from its attestation with ECDSA
  for:
  - evidence-1
  - what
- id: proposer
  source: '0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  file: src/core/libraries/rollup/ValidatorSelectionLib.sol
  line: 278
  has: SignatureLib.verify(signature, proposer, digest);
  says: the committee member chosen as the slot's proposer must have signed the checkpoint
  for:
  - evidence-1
  - what
- id: compare
  source: '0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  file: src/shared/libraries/SignatureLib.sol
  line: 26
  has: require(_signer == recovered, SignatureLib__InvalidSignature(_signer, recovered));
  says: the recovered address must equal the expected signer or the call reverts
  for:
  - justification
  - what
- id: quorum
  source: '0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  file: src/core/libraries/rollup/ValidatorSelectionLib.sol
  line: 330
  has: 'needed: (targetCommitteeSize << 1) / 3 + 1'
  says: at least two thirds of the committee plus one must sign
  for:
  - notes
- id: stored
  source: '0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  file: src/core/libraries/rollup/ValidatorSelectionLib.sol
  line: 199
  has: store.committeeCommitments[_epochNumber] = computeCommitteeCommitment(committee);
  says: the epoch's committee commitment is stored when the epoch is set up
  for:
  - notes
- id: sampled
  source: '0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  file: src/core/libraries/rollup/ValidatorSelectionLib.sol
  line: 441
  has: return StakingLib.getAttestersFromIndicesAtTime(Timestamp.wrap(ts), indices);
  says: committee members are attester addresses read from the staking escrow
  for:
  - notes
- id: zero
  source: '0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 149
  has: if (signer == address(0))
  says: a recovery that returns no address is treated as an invalid signature
  for:
  - what
- id: throws
  source: '0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts the whole call
  for:
  - what
- id: plain
  source: '0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the precompile is called from Solidity with no gas operand, so all remaining gas is forwarded
  for:
  - notes
- id: rotate-exit
  source: '0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  file: src/core/libraries/rollup/StakingLib.sol
  line: 425
  has: function initiateWithdraw(address _attester, address _recipient) internal returns (bool)
  says: a validator starts an exit for its attester address
  for:
  - action
  - evidence-3
- id: rotate-deposit
  source: '0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  file: src/core/libraries/rollup/StakingLib.sol
  line: 288
  has: function deposit(
  says: a validator deposits under the attester address that will sign
  for:
  - action
  - evidence-3
- id: rotate-gse
  source: '0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  file: src/governance/GSE.sol
  line: 364
  has: If they exit, they must re-deposit with a new key.
  says: the staking escrow sets an attester's keys once and says a validator that exits must re-deposit with a new
    key
  for:
  - action
  - evidence-3
  - justification
- id: deposit-old
  source: '0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  file: src/governance/GSE.sol
  line: 302
  has: Alice may come along now and deposit on A or B, with _moveWithLatestRollup=false in either case.
  says: the escrow accepts deposits for older registered rollups, not only the latest
  for:
  - evidence-2
- id: attesters-zero
  call: '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  fn: getActiveAttesterCount()(uint256)
  is: 0
  says: the rollup that runs this library has no attesters at the block
  for:
  - evidence-2
  - what
- id: committee-reverts
  call: '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  fn: getCurrentEpochCommittee()(address[])
  reverts_with: '0xf4f28e99'
  says: 'sampling the current epoch''s committee reverts with InsufficientValidatorSetSize(0, 48): no committee
    can be formed'
  for:
  - evidence-2
  - what
- id: target
  call: '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  fn: getTargetCommitteeSize()(uint256)
  is: 48
  says: the rollup's target committee size is 48
  for:
  - notes
- id: epoch
  call: '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  fn: getCurrentEpoch()(uint256)
  is: 9685
  says: the current epoch at the block is 9,685
  for:
  - notes
- id: hatch
  call: '0x8c189ead28d5987a48e522162f9225124d50ad1b'
  fn: isHatchOpen(uint256)(bool,address)
  args:
  - 9685
  is:
  - false
  - '0x0000000000000000000000000000000000000000'
  says: the escape hatch is not open for the current epoch
  for:
  - notes
- id: latest
  call: '0xa92ecfd0e70c9cd5e5cd76c50af0f7da93567a4f'
  fn: getLatestRollup()(address)
  is: '0xE37A2663Cc9c119BA41572C40fAb0bbb23a5402f'
  says: the staking escrow's latest rollup is another address
  for:
  - evidence-2
  - what
- id: registered
  call: '0xa92ecfd0e70c9cd5e5cd76c50af0f7da93567a4f'
  fn: isRollupRegistered(address)(bool)
  args:
  - '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  is: true
  says: the staking escrow still registers the rollup that runs this library
  for:
  - notes
- id: supply
  call: '0xa92ecfd0e70c9cd5e5cd76c50af0f7da93567a4f'
  fn: supplyOf(address)(uint256)
  args:
  - '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  is: 0
  says: no stake is delegated to that rollup instance
  for:
  - notes
- id: latest-code
  bytecode: '0xe37a2663cc9c119ba41572c40fab0bbb23a5402f'
  has: '0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f'
  absent: true
  says: the escrow's latest rollup does not embed this library address
  for:
  - notes
- id: rollup-calls
  source: '0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962'
  file: src/core/RollupCore.sol
  line: 552
  has: RollupOperationsExtLib.propose(
  says: the rollup's propose function calls this library
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-121cf791, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RollupOperationsExtLib, verified: all seven compiled selectors and its error set are in the runtime
    code at 0x121cf791, and rollup 0xae2001f7 delegatecalls it. The proposal path checks committee attestations
    and the proposer''s signature by ECDSA recovery, so a validator whose attester account takes real code is refused
    until it rotates its key by exiting and re-depositing (the escrow sets an attester''s keys once, no setter).
    Dormant, not closed: that rollup has 0 attesters and no committee at the block, and the escrow still registers
    it. PQ-17, INFORMATIONAL. Refuter rebuilt the selectors from the source and agreed.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified RollupOperationsExtLib, all seven selectors in the runtime: the proposal path checks committee attestations and the proposer's signature by ECDSA, so an attester taking real code is refused until it exits and re-deposits. Dormant (0 attesters) but reopenable by deposit; PQ-17 INFORMATIONAL."
  claims: "cf2714c7b2976d562ed2718fa4093ec6428cf649b5f0058fa1da74e278512013"
related: []
---

## What happens

This library checks the rollup's committee attestations and the proposer's signature with ECDSA. A validator whose attester account takes real code is refused, and its proposer slots are missed. The rollup that runs it is not the latest rollup and has no attesters, so no committee forms.

## Evidence

- The [verified source](https://etherscan.io/address/0x121cf7910d5b0f7b61eb24c6e8f4f94af7a2e53f#code) recovers each committee attestation with ECDSA and requires the slot's proposer to have signed.
- The [rollup that runs it](https://etherscan.io/address/0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962#code) has no attesters now and is not the staking escrow's latest rollup, so no committee can be sampled; the escrow still accepts deposits for it.
- A validator rotates by exiting and re-depositing: the [staking escrow](https://etherscan.io/address/0xa92ecFD0E70c9cd5E5cd76c50Af0F7Da93567a4f#code) sets an attester's keys once and says a validator that exits must re-deposit with a new key.

## Reviewer notes

### Mechanism

The rollup at 0xae2001f7e21d5ecabf6234e9fdd1e76f50f74962 embeds this library address and calls it from RollupCore.propose (and from validateHeaderWithAttestations). ProposeLib.propose runs setupEpoch, which samples the epoch's committee from the staking escrow's attester set and stores the committee's commitment (ValidatorSelectionLib lines 199 and 441). verifyAttestations then recovers each signing member's address with ECDSA.recover (line 363), rebuilds the committee array and requires it to match the stored commitment and at least two thirds of the committee plus one to have signed (line 330). verifyProposer takes the committee member chosen for the slot and requires its signature (SignatureLib.verify, line 278), which compares the recovered address with that member (line 26). OpenZeppelin's recover reverts when ecrecover returns no address (ECDSA.sol lines 149 and 173). Under EIP-8151 the precompile returns no address for an account with real code, so a migrated member's attestation cannot be included and a migrated proposer cannot sign for its slots; an EIP-7702 delegation still recovers, so only real code at the attester address matters.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: No contract-signature path: nothing in the source calls isValidSignature or ERC-1271; both checks are ECDSA.recover (SignatureLib line 25, ValidatorSelectionLib line 363).
- Ruled out: No fixed gas on the recovery: ecrecover is called from Solidity with no gas operand (ECDSA.sol line 148), so all remaining gas is forwarded; the study's replay record holds no run of this family.
- Ruled out: Not a signature re-checked after another party relied on it: the attestations are checked in the same call that uses them (the proposal), and a proposal is rebuilt without a migrated member's signature.
- Ruled out: The escape hatch does not keep proposals alive today: isHatchOpen for the current epoch (9,685) is false, so a proposal cannot bypass the committee.
- Ruled out: Dormant, not closed: the rollup that embeds this library has 0 attesters and 0 stake in the staking escrow, and it is not the escrow's latest rollup; but the escrow still registers it and takes deposits for older registered rollups (GSE.sol line 302), so a new attester set can join it and reopen the path.
- Ruled out: The escrow's latest rollup, 0xE37A2663Cc9c119BA41572C40fAb0bbb23a5402f, does not embed this library address.
- Ruled out: The recovery code is this library's own: ProposeLib and ValidatorSelectionLib are internal libraries, so their code is inlined into this library's bytecode, which the rollup delegatecalls.
- Ruled out: The study counts a second address with this code in the family; it is not this address and is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
