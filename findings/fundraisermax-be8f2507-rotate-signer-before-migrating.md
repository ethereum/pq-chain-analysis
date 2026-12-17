---
id: fundraisermax-be8f2507-rotate-signer-before-migrating
format: 2
title: Whitelisted deposits stop if a project's whitelist validator takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a whitelist validator takes real code; the owner can replace it before the
  project starts.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  name: FundRaiserMax
  code: verified
  code_url: https://etherscan.io/address/0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6a36b387cff055720043e9529ebd5d53ab512fa6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace any project's whitelist validator with updateProject while the project is upcoming, before that
  account takes real code.
evidence_level: source
checks:
- id: whitelisted
  source: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  file: contracts/FundRaiserMax.sol
  line: 404
  has: if (project.rounds[roundIdx].isWhitelisted) {
  says: only whitelisted rounds require the signed proof
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  file: contracts/FundRaiserMax.sol
  line: 414
  has: address signer = ECDSA.recover(hash, proof.v, proof.r, proof.s);
  says: the whitelist proof is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  file: contracts/FundRaiserMax.sol
  lines:
  - 415
  - 417
  has: if (signer != project.whitelistValidator) { revert WhitelistInvalidSigner(signer, project.whitelistValidator);
    }
  says: the recovered signer must equal the project's stored whitelist validator
  for:
  - evidence-1
  - justification
  - what
- id: deposit-guard
  source: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  file: contracts/FundRaiserMax.sol
  lines:
  - 390
  - 394
  has: function deposit( uint256 id, uint256 value, WhitelistProof calldata proof ) external onlyProjectExists(id)
    onlyProjectStatusMatch(id, Status.FundRaising) whenNotPaused(id) nonReentrant {
  says: deposit runs only while a project is fundraising and not paused
  for:
  - what
- id: oz-zero
  source: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  file: contracts/libs/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 142
  - 145
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature,
    bytes32(0)); }
  says: ecrecover returning no address is an invalid-signature error
  for:
  - what
- id: oz-throw
  source: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  file: contracts/libs/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 166
  - 167
  has: '} else if (error == RecoverError.InvalidSignature) { revert ECDSAInvalidSignature();'
  says: the ECDSA library reverts on an invalid signature
  for:
  - what
- id: store
  source: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  file: contracts/FundRaiserMax.sol
  line: 554
  has: project.whitelistValidator = request.whitelistValidator;
  says: createProject stores the requested whitelist validator
  for:
  - what
- id: create
  source: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  file: contracts/FundRaiserMax.sol
  line: 529
  has: function createProject(uint256 id, ProjectRequest calldata request) external onlyProjectNotExists(id) onlyOwner
    {
  says: the owner can create new projects
  for:
  - evidence-3
  - what
- id: rotate
  source: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  file: contracts/FundRaiserMax.sol
  lines:
  - 593
  - 596
  has: function updateProject( uint256 id, ProjectRequest calldata request ) external onlyProjectExists(id) onlyProjectStatusMatch(id,
    Status.Upcoming) onlyOwner {
  says: updateProject is owner-only and runs only while the project is upcoming
  for:
  - action
  - evidence-2
  - justification
- id: rotate-set
  source: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  file: contracts/FundRaiserMax.sol
  line: 613
  has: project.whitelistValidator = request.whitelistValidator;
  says: updateProject replaces the stored whitelist validator
  for:
  - action
  - evidence-2
  - justification
- id: upcoming
  source: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  file: contracts/FundRaiserMax.sol
  lines:
  - 348
  - 350
  has: if (project.startAt > block.timestamp) { return Status.Upcoming; }
  says: a project is upcoming while its start time is in the future
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  fn: owner()(address)
  is: '0x6a36b387cff055720043e9529ebd5d53ab512fa6'
  says: the owner that can create projects and replace validators
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0x6a36b387cff055720043e9529ebd5d53ab512fa6'
  is: 36
  says: the owner account has sent transactions
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x6a36b387cff055720043e9529ebd5d53ab512fa6'
  is: empty
  says: the owner is an externally owned account
  for:
  - notes
- id: status1
  call: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  fn: getProjectStatus(uint256)(uint8)
  args:
  - 1
  is: 3
  says: project 1 is finalized as succeeded, past fundraising
  for:
  - evidence-3
  - what
- id: status2
  call: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  fn: getProjectStatus(uint256)(uint8)
  args:
  - 2
  is: 2
  says: project 2 is past fundraising, awaiting finalization
  for:
  - evidence-3
  - what
- id: status-enum
  source: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  file: contracts/interfaces/IFundRaiserMax.sol
  lines:
  - 5
  - 13
  has: interface IFundRaiserMax { enum Status { Upcoming, FundRaising, Finalizing, Succeeded, Dropped, Aborted }
  says: Status 2 is Finalizing and status 3 is Succeeded
  for:
  - evidence-3
  - what
- id: project1
  call: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  fn: getProject(uint256)((bool,bool,bool,uint256,uint256,uint256,uint256,uint256,address,uint256,address,address,(uint256,uint256,bool)[],uint256,uint256))
  args:
  - 1
  is:
  - true
  - false
  - true
  - 1
  - 1730289600
  - 1730894340
  - 100000000
  - 1000
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - 250
  - '0xA3A4c63f677c16733FC5DcB3921Ae0c514F94a37'
  - '0x380dbB77F2277329A3dA299e569E49e8e1004FCD'
  - - - 1730289600
      - 1730548740
      - true
    - - 1730635200
      - 1730894340
      - false
  - 1730298551
  - 0
  says: project 1 stores its whitelist validator and a whitelisted first round
  for:
  - notes
- id: project2
  call: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  fn: getProject(uint256)((bool,bool,bool,uint256,uint256,uint256,uint256,uint256,address,uint256,address,address,(uint256,uint256,bool)[],uint256,uint256))
  args:
  - 2
  is:
  - true
  - false
  - false
  - 2
  - 1761825600
  - 1762430340
  - 100000000
  - 1000
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - 250
  - '0x0B9584fa1775Ac6837332D059ca8607c8db058eA'
  - '0x231ecdC33f5F2cB13F5C9770239180112cA58F9e'
  - - - 1761825600
      - 1762084740
      - true
    - - 1762171200
      - 1762430340
      - false
  - 0
  - 0
  says: project 2 stores its whitelist validator and a whitelisted first round
  for:
  - notes
- id: wl1-code
  code: '0x380dbb77f2277329a3da299e569e49e8e1004fcd'
  is: empty
  says: project 1's stored whitelist validator has no code
  for:
  - notes
- id: wl2-code
  code: '0x231ecdc33f5f2cb13f5c9770239180112ca58f9e'
  is: empty
  says: project 2's stored whitelist validator has no code
  for:
  - notes
- id: wl1-nonce
  nonce: '0x380dbb77f2277329a3da299e569e49e8e1004fcd'
  is: 0
  says: project 1's whitelist validator has sent no transaction
  for:
  - notes
- id: wl2-nonce
  nonce: '0x231ecdc33f5f2cb13f5c9770239180112ca58f9e'
  is: 0
  says: project 2's whitelist validator has sent no transaction
  for:
  - notes
- id: paused
  call: '0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-be8f2507, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): FundRaiserMax''s deposit (line 414) recovers
    each project''s stored whitelist validator key with ECDSA, not the owner named by the old row. updateProject
    replaces that key only while the project is Upcoming (lines 593-596, 613), so it cannot be rotated once fundraising
    starts. At block 26,438,999 projects 1 and 2 are past fundraising and their stored validators are empty accounts,
    but the live owner (EOA, nonce 36) can create new whitelisted projects. A validator account taking real code
    stops recovering until replaced; an EIP-7702 delegation keeps working. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source and reads show deposit recovers ECDSA proof against project whitelistValidator; updateProject owner-only while upcoming; owner live; no ERC-1271."
  claims: "af1240fc2b437f5a0a669fcd6b28ce5706d2aebca4afcd00615b626057a4854a"
related: []
---

## What happens

In a whitelisted round, deposit requires an ECDSA proof signed by the project's stored whitelist validator. If that validator's account takes real code, whitelisted deposits revert; an EIP-7702 delegation still works. Projects 1 and 2 are past fundraising; the live owner can create new projects.

## Evidence

- The [verified source](https://etherscan.io/address/0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7#code) recovers the whitelist proof with ECDSA and requires the project's stored whitelist validator.
- `updateProject` changes a project's whitelist validator only for the owner and only while the project is upcoming, per the [verified source](https://etherscan.io/address/0xbe8f250704abdb0e6cec3791e70cdffc367a6ec7#code).
- Projects 1 and 2 are past fundraising at this block, and the [owner](https://etherscan.io/address/0x6A36b387cFF055720043e9529EBd5D53AB512Fa6) is a live account that can create new projects.

## Reviewer notes

### Mechanism

deposit (FundRaiserMax.sol lines 390-437) runs only for a project in Status.FundRaising and not paused. In a whitelisted round (line 404) it hashes depositor, id, roundIdx and deadline (lines 411-413), recovers the proof signer with ECDSA.recover (line 414) and requires it to equal project.whitelistValidator, reverting otherwise (lines 415-417). OpenZeppelin ECDSA.tryRecover turns ecrecover returning address(0) into InvalidSignature (ECDSA.sol lines 142-145) and recover reverts with ECDSAInvalidSignature (lines 154-157, 163-167). Under EIP-8151 ecrecover returns nothing when the recovered account has real code, so a whitelist validator whose account takes real code stops being able to sign deposits; a 7702 delegation still recovers. whitelistValidator is stored per project: set by createProject (line 554, onlyOwner) and replaced by updateProject (line 613), which is onlyOwner and onlyProjectStatusMatch(id, Status.Upcoming) (lines 593-596); a project is Upcoming while startAt > block.timestamp (lines 348-350). At block 26438999 the owner 0x6a36b387cff055720043e9529ebd5d53ab512fa6 is an EOA with nonce 36, projects 1 and 2 are Succeeded and Finalizing (past fundraising), both stored validators are empty accounts with nonce 0, and the owner can create a new project with whitelisted rounds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The owner is not a recovered signer: onlyOwner compares _msgSender() with owner(), and no ECDSA recovery involves the owner. The old row note named the owner; the only recovered address is project.whitelistValidator.
- Ruled out: No ERC-1271 path: deposit compares the recovered address directly with project.whitelistValidator and the verified source contains no isValidSignature call.
- Ruled out: No fixed gas amount: the recovery is the Solidity ecrecover builtin inside OpenZeppelin ECDSA (ECDSA.sol line 142) with no gas argument, so this is not a fixed-gas issue.
- Ruled out: Not PQ-19: the recovered key is a third-party whitelist validator, not the depositor, and a depositor cannot deposit in a whitelisted round by a direct call without its proof. Not PQ-15: the proof is checked in the same deposit call that uses it.
- Ruled out: Both stored validators (project 1: 0x380dbB77F2277329A3dA299e569E49e8e1004FCD; project 2: 0x231ecdC33f5F2cB13F5C9770239180112cA58F9e) have no code and nonce 0 at block 26438999; projects 1 and 2 are past fundraising (statuses 3 and 2). The owner is an EOA with nonce 36 and createProject is onlyOwner, so new whitelisted projects can open.
- Ruled out: No replay or transaction lead is in the dossier; the finding rests on verified source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
