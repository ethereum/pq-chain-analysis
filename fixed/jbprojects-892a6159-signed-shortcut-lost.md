---
id: jbprojects-892a6159-signed-shortcut-lost
format: 2
title: Juicebox project holders whose accounts take real code lose signed delegation
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; the holder can still delegate by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x892a6159e6eb452b270eedd9a46be660e0fe8ec1'
  name: JBProjects
  project: juicebox
  code: verified
  code_url: https://etherscan.io/address/0x892a6159e6eb452b270eedd9a46be660e0fe8ec1#code
  copies: 2
  family: b5ef0194ef63dbffae5edf8a4f50466c
  upgradeable: 'no'
  admin: '0xe9be6df23c7f9caba3005da2fa2d8714d340d0af'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to delegate by calling delegate directly once their account takes real code; signed delegation
  stops for it.
evidence_level: source
checks:
- id: sig
  source: '0x892a6159e6eb452b270eedd9a46be660e0fe8ec1'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 103
  - 120
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer of a delegation message and delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x892a6159e6eb452b270eedd9a46be660e0fe8ec1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x892a6159e6eb452b270eedd9a46be660e0fe8ec1'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  lines:
  - 95
  - 98
  has: _delegate(account, delegatee);
  says: delegate lets the caller delegate its own votes with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x892a6159e6eb452b270eedd9a46be660e0fe8ec1'
  fn: name()(string)
  is: Juicebox Projects
  says: the token is named Juicebox Projects
  for:
  - what
- id: team
  source: '0x892a6159e6eb452b270eedd9a46be660e0fe8ec1'
  file: contracts/JBProjects.sol
  line: 107
  has: ERC721('Juicebox Projects', 'JUICEBOX')
  says: the verified source names the contract Juicebox Projects
  for:
  - project
- id: count
  call: '0x892a6159e6eb452b270eedd9a46be660e0fe8ec1'
  fn: count()(uint256)
  is: '1'
  says: one project has been created
  for:
  - what
- id: holder1
  call: '0x892a6159e6eb452b270eedd9a46be660e0fe8ec1'
  fn: ownerOf(uint256)(address)
  args:
  - '1'
  is: '0xAF28bcB48C40dBC86f52D459A6562F658fc94B1e'
  says: project 1 is held by 0xaf28…4b1e
  for:
  - what
  - whose
- id: safe
  bytecode: '0xaf28bcb48c40dbc86f52d459a6562f658fc94b1e'
  has: a619486e
  says: the holder runs Safe proxy code (masterCopy selector)
  for:
  - what
- id: owner
  call: '0x892a6159e6eb452b270eedd9a46be660e0fe8ec1'
  fn: owner()(address)
  is: '0xE9bE6df23C7f9CaBa3005DA2fa2d8714d340D0aF'
  says: the contract owner is another address than the project holder
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-892a6159, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-81, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Juicebox Projects ERC-721: delegateBySig checks an ECDSA signature of the holder, no ERC-1271; delegate
    is the direct twin. A holder whose account takes real code loses only the signed way: PQ-19, INFORMATIONAL.
    One project exists, held by a 6-of-9 Safe that already has real code, and anyone can create projects with createFor,
    so the path is live for future holders, as the card says. Project slug juicebox from the verified constructor
    line. Refuter agreed on every part. My correction: the action spoke to holders; it now tells the team what to
    tell holders.'
- who: "reader-81"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ Votes delegateBySig recovers the signer and delegates its votes; delegate is the direct twin; one project held by a Safe, the source names Juicebox Projects"
  claims: "23b2eb84f655235b89929ea34688c3ea9c4ca0852f717d048d9cd64ae7afdb3f"
related: []
---

## What happens

Juicebox Projects lets a project holder delegate its votes by an ECDSA signature or by calling delegate itself. A holder whose account takes real code loses the signed path; an EIP-7702 delegation keeps working and the direct call stays open. At the block it has one project, held by a Safe.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x892a6159e6eb452b270eedd9a46be660e0fe8ec1#code) recovers the signer with ECDSA and delegates that signer's votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

delegateBySig (Votes.sol, lines 103-120) checks the expiry, recovers the signer of an EIP-712 Delegation message with ECDSA.recover (ECDSA.sol line 169, Solidity ecrecover, all gas forwarded), consumes the signer's nonce and calls _delegate(signer, delegatee). delegate (lines 95-98) calls _delegate(msg.sender, delegatee) with no signature. Voting units are the holder's project NFT balance (draft-ERC721Votes.sol lines 37-39). createFor (JBProjects.sol lines 131-147) lets anyone mint a project to any owner, so new holders can appear. At block 26,438,999 count() is 1; project 1 is held by 0xaf28bcb4…4b1e, a Safe proxy, which already has real code and delegates() returns zero for it. The contract owner 0xe9be…d0af can only set the token URI resolver (lines 179-184); it cannot delegate for holders.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: delegateBySig has none (Votes.sol lines 103-120), but the direct delegate call covers the same act.
- Ruled out: a fixed gas amount: ECDSA.recover calls Solidity ecrecover, which forwards all gas (ECDSA.sol line 169); the scanner records no gas constant.
- Ruled out: a break with nobody migrating: the dossier lists no replays and no recoveries for this code, and nothing here checks a signature another party already holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
