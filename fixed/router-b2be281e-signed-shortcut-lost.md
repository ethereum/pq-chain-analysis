---
id: router-b2be281e-signed-shortcut-lost
format: 2
title: Zerion DeFi SDK router's signed requests stop for accounts with real code
status: candidate
severity: INFORMATIONAL
justification: Only a user that moves its account to real code loses the signed request; the direct call stays open
  to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2be281e8b11b47fec825973fc8bb95332022a54'
  name: Router
  project: zerion
  label: 'Zerion: DeFi SDK v1.0'
  code: verified
  code_url: https://etherscan.io/address/0xb2be281e8b11b47fec825973fc8bb95332022a54#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd8282a355383a6513eccc8a16f990ba0026c2d1a'
value:
  usd: 54
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users whose accounts take real code to call startExecution directly; signed requests fail for them,
  EIP-7702 ones keep working.
evidence_level: source
checks:
- id: sig-recover
  source: '0xb2be281e8b11b47fec825973fc8bb95332022a54'
  file: Users/igor/job/dev/defi-sdk/contracts/core/SignatureVerifier.sol
  lines:
  - 145
  - 150
  has: address signer = ecrecover(hashedData, v, r, s);
  says: the account is the address ecrecover returns, which must be non-zero
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signed-entry
  source: '0xb2be281e8b11b47fec825973fc8bb95332022a54'
  file: Users/igor/job/dev/defi-sdk/contracts/core/Router.sol
  lines:
  - 142
  - 152
  has: address payable account = getAccountFromSignature(data, signature);
  says: the signed startExecution runs the request for the recovered account
  for:
  - evidence-1
  - justification
  - what
- id: direct-entry
  source: '0xb2be281e8b11b47fec825973fc8bb95332022a54'
  file: Users/igor/job/dev/defi-sdk/contracts/core/Router.sol
  lines:
  - 155
  - 172
  has: msg.sender
  says: the overload without a signature runs the same request for the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pull
  source: '0xb2be281e8b11b47fec825973fc8bb95332022a54'
  file: Users/igor/job/dev/defi-sdk/contracts/core/Router.sol
  lines:
  - 235
  - 240
  has: ERC20(token).safeTransferFrom(
  says: the router pulls the inputs from the account to the Core
  for:
  - what
- id: core
  call: '0xb2be281e8b11b47fec825973fc8bb95332022a54'
  fn: core()(address)
  is: '0xd291328a6c202c5b18dcb24f279f69de1e065f70'
  says: the router sends the actions to Core 0xd291328a
  for:
  - notes
- id: core-code
  code: '0xd291328a6c202c5b18dcb24f279f69de1e065f70'
  is: contract
  says: the Core has code at the block
  for:
  - notes
- id: owner
  call: '0xb2be281e8b11b47fec825973fc8bb95332022a54'
  fn: owner()(address)
  is: '0xd8282a355383a6513eccc8a16f990ba0026c2d1a'
  says: the router's owner is 0xd8282a35
  for:
  - notes
- id: owner-eoa
  code: '0xd8282a355383a6513eccc8a16f990ba0026c2d1a'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: shib
  call: '0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb2be281e8b11b47fec825973fc8bb95332022a54'
  is: '14235415244667074215264066'
  says: the router holds 14.2 million SHIB
  for:
  - notes
- id: team
  source: '0xb2be281e8b11b47fec825973fc8bb95332022a54'
  file: Router.sol
  line: 1
  has: Copyright (C) 2020 Zerion Inc.
  says: 'the verified source names the team: Copyright (C) 2020 Zerion Inc.'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b2be281e, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Zerion DeFi SDK Router: signed startExecution takes the account from ecrecover (no ERC-1271);
    the unsigned overload runs the same request for the caller; no pause or upgrade; still in use (last call found
    2025-12-03). LOW -> INFORMATIONAL PQ-19, liveness, candidate. Refuter agreed.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team zerion rests on `team`: /Users/igor/job/dev/defi-sdk/contracts/core/Router.sol lines 1-1: // Copyright (C) 2020 Zerion Inc. <https://zerion.io>"
  claims: "4373ae69364c1a2e1d2c10bbb3757ded12c0e503fad5d8360e2c40deb5be9bf0"
related: []
---

## What happens

Zerion's DeFi SDK router pulls a user's approved tokens and runs its actions, either on the user's own call or on an ECDSA-signed request someone else sends. A user whose account takes real code loses the signed request; the direct call still works, and an EIP-7702 delegation keeps it.

## Evidence

- [startExecution](https://etherscan.io/address/0xb2be281e8b11b47fec825973fc8bb95332022a54#code) with a signature takes the account from ecrecover; the overload without one uses the caller as the account.

## Reviewer notes

### Mechanism

startExecution(TransactionData, signature) (Router lines 134-153) calls getAccountFromSignature (SignatureVerifier lines 126-151): it hashes the whole request (actions, inputs, fee, required outputs, nonce) under EIP-712, recovers the signer with ecrecover, requires a non-zero signer whose nonce matches, and returns it as the account; the router then bumps that nonce and runs the internal startExecution for that account. The public overload without a signature (lines 155-172) runs the same internal function with msg.sender as the account. The internal function pulls the inputs from the account with transferFrom to the Core 0xd291328a (lines 202-241), which runs the actions and returns the outputs to the account. Under EIP-8151 ecrecover returns nothing for an account with real code, so the signed request reverts with 'SV: bad signature'; an EIP-7702 delegation still recovers. The account can still send the same request itself. The router has no pause; its owner, an account without code, can only return tokens sent to it by mistake and transfer ownership. It holds 14.2 million SHIB (about $54) sent to it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an account with code: getAccountFromSignature uses only ecrecover (SignatureVerifier line 145).
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards no fixed gas amount; the scanner found no gas constant.
- Ruled out: a closed path: the router has no pause and its code cannot be upgraded; Core 0xd291328a has code at the block and executeActions has no caller check.
- Ruled out: an owner-held key to rotate: the router trusts no stored signer; the owner 0xd8282a35 (no code) only runs returnLostTokens and ownership transfer.
- Ruled out: copies: the dossier lists no other address running this code.

### Questions

- When was the router last used, and its signed startExecution last used? The study's activity data show no call to it in the 90 days before the block; a log or trace read is needed to date the last one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
