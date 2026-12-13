---
id: polygondatacommittee-755e9a5b-rotate-signer-before-migrating
format: 2
title: 'Pay-chain data committee: rotate a member before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Breaks only once members take real code; the owner can set up a new committee first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x755e9a5b4baefc78bb82ba7e6d2386ccb2f238a5'
  name: PolygonDataCommittee
  code: verified
  code_url: https://etherscan.io/address/0xace9269eac3419937093154dea0ad44c36df6963#code
  proxy_of: '0xace9269eac3419937093154dea0ad44c36df6963'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2b966b9824c11f274aa39f2f72cf25c4b47c3a78'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call setupCommittee with a replacement member before that member's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xace9269eac3419937093154dea0ad44c36df6963'
  file: contracts/v2/consensus/validium/PolygonDataCommittee.sol
  line: 153
  has: address currentSigner = ECDSA.recover(
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xace9269eac3419937093154dea0ad44c36df6963'
  file: contracts/v2/consensus/validium/PolygonDataCommittee.sol
  lines:
  - 169
  - 179
  has: revert CommitteeAddressDoesNotExist();
  says: a recovered address not on the committee list reverts
  for:
  - evidence-1
  - justification
  - what
- id: setup
  source: '0xace9269eac3419937093154dea0ad44c36df6963'
  file: contracts/v2/consensus/validium/PolygonDataCommittee.sol
  lines:
  - 73
  - 77
  has: ) external onlyOwner {
  says: setupCommittee, owner only, installs a new member list
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x755e9a5b4baefc78bb82ba7e6d2386ccb2f238a5'
  fn: owner()(address)
  is: '0xe218f50aa347687e449b8fccac81b6fbe27c7add'
  says: the owner that can call setupCommittee
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xe218f50aa347687e449b8fccac81b6fbe27c7add'
  is: 9
  says: 'the owner key has sent transactions: it is live'
  for:
  - action
- id: req
  call: '0x755e9a5b4baefc78bb82ba7e6d2386ccb2f238a5'
  fn: requiredAmountOfSignatures()(uint256)
  is: 1
  says: one signature is required
  for:
  - what
- id: amt
  call: '0x755e9a5b4baefc78bb82ba7e6d2386ccb2f238a5'
  fn: getAmountOfMembers()(uint256)
  is: 2
  says: the committee has two members
  for:
  - what
- id: dap
  call: '0x78253e2e6120164bd826668a4c96db20f78a94c9'
  fn: dataAvailabilityProtocol()(address)
  is: '0x755e9a5b4baefc78bb82ba7e6d2386ccb2f238a5'
  says: the validium uses this committee as its data availability protocol
  for:
  - what
  - whose
- id: net
  call: '0x78253e2e6120164bd826668a4c96db20f78a94c9'
  fn: networkName()(string)
  is: pay-chain
  says: the validium's network name
  for:
  - what
- id: call
  source: '0x427113ae6f319bffb4459bff96eb8b6bde1a127f'
  file: contracts/v2/consensus/validium/PolygonValidiumEtrog.sol
  lines:
  - 219
  - 231
  has: dataAvailabilityProtocol.verifyMessage(
  says: the validium asks the committee to verify each sequence of non-forced batches
  for:
  - what
- id: flag
  call: '0x78253e2e6120164bd826668a4c96db20f78a94c9'
  fn: isSequenceWithDataAvailabilityAllowed()(bool)
  is: false
  says: sequencing with data on chain is off, so the committee path is the one in use
  for:
  - what
  - whose
- id: guard
  source: '0x427113ae6f319bffb4459bff96eb8b6bde1a127f'
  file: contracts/v2/consensus/validium/PolygonValidiumEtrog.sol
  lines:
  - 265
  - 266
  has: revert SequenceWithDataAvailabilityNotAllowed();
  says: sequenceBatches reverts while that flag is off
  for:
  - what
- id: rollup
  call: '0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2'
  fn: rollupIDToRollupData(uint32)((address,uint64,address,uint64,bytes32,uint64,uint64,uint64,uint64,uint64,uint64,uint8))
  args:
  - 8
  is:
  - '0x78253e2e6120164bd826668a4c96db20f78a94c9'
  - 31415
  - '0x9b9671db83cfcb4508bf361942488c5ca2b1286d'
  - 12
  - '0x800b74cc35bf4a144cf70bc391c77822458509cc0d40d15e8643fc03c513df97'
  - 48194
  - 46689
  - 0
  - 0
  - 30379
  - 7
  - 0
  says: rollup 8 is this validium; its last sequenced batch is 48194
  for:
  - what
- id: seqb
  call: '0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2'
  fn: getRollupSequencedBatches(uint32,uint64)((bytes32,uint64,uint64))
  args:
  - 8
  - 48194
  is:
  - '0x38060a7b7a7c8f9b03913332aeb25b5b8d2f8b7b89f9528c505003c84dfb5097'
  - 1792140659
  - 48191
  says: batch 48194 was sequenced at timestamp 1792140659 (2026-10-16)
  for:
  - what
- id: emerg
  call: '0x5132a183e9f3cb7c848b0aac5ae0c4f0491b7ab2'
  fn: isEmergencyState()(bool)
  is: false
  says: the rollup manager is not in emergency state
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
- who: r-755e9a5b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: the pay-chain validium''s data committee needs 1 of 2 members'' ECDSA signatures;
    the live owner can replace members with setupCommittee or turn data-on-chain sequencing on. Live at the block:
    committee check on, manager not in emergency, last batch 2026-10-16. LOW to INFORMATIONAL; refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: committee needs 1 of 2 member ECDSA signatures; owner can setupCommittee; step 6: live, committee check on, last batch 2026-10-16"
  claims: "67d880b521933828ab5b341e097ecf8d0755431c3f55066ece5ff412bb7da991"
related: []
---

## What happens

This committee confirms the pay-chain validium's batch data when 1 of its 2 members signs with ECDSA. A member whose account takes real code no longer counts; an EIP-7702 delegation keeps working. The committee check is on, and the validium last sequenced a batch on 2026-10-16.

## Evidence

- [verifyMessage](https://etherscan.io/address/0xace9269eac3419937093154dea0ad44c36df6963#code) recovers each signer with ECDSA.recover and checks it against the committee list.
- [setupCommittee](https://etherscan.io/address/0xace9269eac3419937093154dea0ad44c36df6963#code), owner only, installs a new member list and hash.

## Reviewer notes

### Mechanism

The pay-chain validium (rollup 8 of the Polygon rollup manager) calls this committee from sequenceBatchesValidium, which only its trusted sequencer may call, whenever a sequence holds non-forced batches (validium lines 219-231). verifyMessage (committee lines 125-182) checks that the address list matches committeeHash, recovers requiredAmountOfSignatures signatures with ECDSA.recover (line 153) and reverts when a recovered address is not in the list (lines 169-179). At the block 1 of 2 members must sign; both members are accounts without code that have sent no transaction. setupCommittee (lines 73-116, onlyOwner) replaces the whole list. The owner is an account without code that has sent 9 transactions; it is also the validium's admin. Guards read at the block: isSequenceWithDataAvailabilityAllowed is false, so sequenceBatches reverts and the committee path is the one in use (lines 265-266); the rollup manager is not in emergency state; the trusted sequencer has sent 109 transactions; the last sequenced batch, 48,194, is dated 2026-10-16. The path is live. With 1 of 2 required, one member taking real code leaves the other able to sign; if both do, sequencing stops until the owner installs new members, or the admin switches to sequencing with data on chain (switchSequenceWithDataAvailability) or sets another protocol (setDataAvailabilityProtocol).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a member with code: verifyMessage has none (lines 125-182).
- Ruled out: a closed path: isSequenceWithDataAvailabilityAllowed is false, the manager is not in emergency state, and batch 48,194 was sequenced on 2026-10-16, about a month before the block.
- Ruled out: a per-member replace function: only setupCommittee (the whole list) exists.
- Ruled out: a project slug: the member URLs name a hosted service for the chain, but no verified source line names the team; left empty.
- Ruled out: other copies: the dossier lists none; the parent committee code also runs at 0x9ccd205052c732ac1df2cf7bf8aacc0e371ee0b0 (Astar zkEVM), which has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
