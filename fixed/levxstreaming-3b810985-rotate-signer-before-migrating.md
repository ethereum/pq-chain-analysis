---
id: levxstreaming-3b810985-rotate-signer-before-migrating
format: 2
title: 'LevxStreaming: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: No distribution was ever added, so signed starts cannot run. If the owner adds one, a signer with real code breaks them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3b8109853b983fe60a4a0a2d03296f94f4c2c026'
  name: LevxStreaming
  code: verified
  code_url: https://etherscan.io/address/0x3b8109853b983fe60a4a0a2d03296f94f4c2c026#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0903f8892c06a99bf1d68088fab597a0762e0bc8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3b8109853b983fe60a4a0a2d03296f94f4c2c026'
  file: contracts/LevxStreaming.sol
  line: 137
  has: 'require(ECDSA.recover(ECDSA.toEthSignedMessageHash(leaf), v, r, s) == signer, "LEVX: UNAUTHORIZED");'
  says: _parseAuthData recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3b8109853b983fe60a4a0a2d03296f94f4c2c026'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3b8109853b983fe60a4a0a2d03296f94f4c2c026'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3b8109853b983fe60a4a0a2d03296f94f4c2c026'
  file: contracts/LevxStreaming.sol
  line: 62
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3b8109853b983fe60a4a0a2d03296f94f4c2c026'
  fn: signer()(address)
  is: '0x5b8c253517b6bd003369173109693b01cb6841b5'
  says: The signer it keeps in storage is 0x5b8c253517b6bd003369173109693b01cb6841b5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5b8c253517b6bd003369173109693b01cb6841b5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: start-needs-root
  source: '0x3b8109853b983fe60a4a0a2d03296f94f4c2c026'
  file: contracts/LevxStreaming.sol
  lines:
  - 91
  - 93
  has: 'require(wallet != address(0), "LEVX: INVALID_ROOT");'
  says: start, which reaches the signature check, runs only for an added distribution
  for:
  - what
  - evidence-1
  - notes
- id: add-emits
  source: '0x3b8109853b983fe60a4a0a2d03296f94f4c2c026'
  file: contracts/LevxStreaming.sol
  lines:
  - 68
  - 83
  has: 'emit Add(merkleRoot, authType, deadline, wallet);'
  says: add, the owner's function that creates a distribution, emits Add
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: no-add
  logs: '0x3b8109853b983fe60a4a0a2d03296f94f4c2c026'
  topic: '0x269c6df58377534b2dcae341686bf140c485388547224f47f1ae59a035cd43c6'
  from: 13740351
  count: 0
  says: From its deployment to the block the contract emitted no Add, so no distribution exists
  for:
  - what
  - justification
  - evidence-3
  - notes
- id: owner
  call: '0x3b8109853b983fe60a4a0a2d03296f94f4c2c026'
  fn: owner()(address)
  is: '0x0903f8892c06a99bf1d68088fab597a0762e0bc8'
  says: The owner, who can add a distribution and replace the signer, is a Safe
  for:
  - evidence-3
  - notes
- id: owner-threshold
  call: '0x0903f8892c06a99bf1d68088fab597a0762e0bc8'
  fn: getThreshold()(uint256)
  is: 3
  says: The Safe acts with 3 of its owners' signatures
  for:
  - evidence-3
  - notes
- id: owner-owners
  call: '0x0903f8892c06a99bf1d68088fab597a0762e0bc8'
  fn: getOwners()(address[])
  is:
  - '0x958a306816b27efc8c5213fe76503614713bf0e1'
  - '0x4388cb70d7e0ba4a9363f97ea08579364c60290e'
  - '0x20561a23dc3ca2f2013b23b26b19874137629451'
  - '0xb4244bbed9ab6f48c5aa772658e032de68ce72a1'
  - '0x7e788c62c9ca849dce399e90f912beae14424616'
  says: The Safe has five owners
  for:
  - evidence-3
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _parseAuthData (LevxStreaming.sol:137) checks ECDSA.recover against stored signer with no 1271 path; changeSigner (line 62) is onlyOwner; signer 0x5b8c\u202641b5 has no code at the block."
  claims: "aec4fe54642e04456e3693c3d2da0f00a3554a864c08b0344dbf94f8854ae085"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LevxStreaming.sol:137 ECDSA-only recover vs stored signer; no Add ever emitted (0 logs 13740351-26438999) so start is dormant, but owner (3-of-5 Safe) can call add:73 to reopen it"
  claims: "296a1cd28438de231616659be5b667c7eecd5279feea4b3d280d780948a68183"
related: []
---

## What happens

LevxStreaming's start, which checks the stored signer's ECDSA signature for non-Ethereum claims, runs only for an added distribution, and none was ever added. The owner, a 3-of-5 Safe, can add one; such starts then fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [start](https://etherscan.io/address/0x3b8109853b983fe60a4a0a2d03296f94f4c2c026#code) needs an added distribution, then recovers the signature with ECDSA against the signer it keeps in storage.
- [add and changeSigner](https://etherscan.io/address/0x3b8109853b983fe60a4a0a2d03296f94f4c2c026#code) create a distribution and replace the signer; only the owner can call them.
- No Add was ever emitted; the owner is a [3-of-5 Safe](https://etherscan.io/address/0x0903f8892c06a99bf1d68088fab597a0762e0bc8).

## Reviewer notes

### Mechanism

_parseAuthData (contracts/LevxStreaming.sol, line 114) recovers a signer on line 137 and tests it on line 137 against the signer it keeps in storage (signer() returns 0x5b8c253517b6bd003369173109693b01cb6841b5). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (contracts/LevxStreaming.sol, line 62) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: start (lines 91-93) reverts for a merkle root with no distribution, and from its deployment (block 13,740,351) to the block the contract emitted no Add (lines 68-83), the only way a distribution is created. The owner, a Safe with threshold 3 of 5 owners, can call add (onlyOwner, line 73); the path is not closed for good. Read for task #506 (the full log range checked first by the lead on a public explorer, then as a check here).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states that no distribution was ever added and that the owner's add reopens start; migration notice and rating stand.
