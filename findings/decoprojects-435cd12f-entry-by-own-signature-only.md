---
id: decoprojects-435cd12f-entry-by-own-signature-only
format: 2
title: Deco project makers whose accounts take real code can no longer join projects
status: confirmed
severity: INFORMATIONAL
justification: A project starts only with the maker's own ECDSA signature; the maker cannot join by a direct call.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x435cd12f57f9b9acebbbe2444f3f8653913173a3'
  name: DecoProjects
  project: deco-network
  code: verified
  code_url: https://etherscan.io/address/0x435cd12f57f9b9acebbbe2444f3f8653913173a3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x30c504fc888b4c88efe6a003dd8304fc0f4dac4e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Sign and start planned projects before a maker's account moves to real code; an EIP-7702 delegation keeps
  working.
evidence_level: source
checks:
- id: client
  source: '0x435cd12f57f9b9acebbbe2444f3f8653913173a3'
  file: DecoProxyFactory.sol
  line: 1150
  has: require(msg.sender == _client, "Only the client can kick off the project.");
  says: only the client named in the call can send startProject
  for:
  - evidence-1
  - justification
  - what
- id: sig
  source: '0x435cd12f57f9b9acebbbe2444f3f8653913173a3'
  file: DecoProxyFactory.sol
  lines:
  - 1154
  - 1157
  has: isMakersSignatureValid(_maker, _makersSignature, _agreementId, _arbiter),
  says: startProject requires the maker's signature of the agreement
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x435cd12f57f9b9acebbbe2444f3f8653913173a3'
  file: DecoProxyFactory.sol
  lines:
  - 1529
  - 1530
  has: return signatureAddress == _maker;
  says: the signature is recovered with ECDSA and must give the maker's address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: start
  source: '0x435cd12f57f9b9acebbbe2444f3f8653913173a3'
  file: DecoProxyFactory.sol
  lines:
  - 1165
  - 1180
  has: makerProjects[_maker].push(hash);
  says: a passing call records the project with that maker
  for:
  - what
- id: team
  source: '0x435cd12f57f9b9acebbbe2444f3f8653913173a3'
  file: DecoProxyFactory.sol
  line: 1115
  has: 'name: "Deco.Network",'
  says: the contract's signing domain names Deco.Network
  for:
  - project
- id: relay
  call: '0x435cd12f57f9b9acebbbe2444f3f8653913173a3'
  fn: relayContractAddress()(address)
  is: '0x32a6eeda63740b7a9789cb949660c03cd36fc59a'
  says: the relay this contract uses is set
  for:
  - what
- id: wired
  call: '0x32a6eeda63740b7a9789cb949660c03cd36fc59a'
  fn: projectsContractAddress()(address)
  is: '0x435cd12f57f9b9acebbbe2444f3f8653913173a3'
  says: the relay names this address as its projects contract
  for:
  - what
- id: owner
  call: '0x435cd12f57f9b9acebbbe2444f3f8653913173a3'
  fn: owner()(address)
  is: '0x30c504fc888b4c88efe6a003dd8304fc0f4dac4e'
  says: the owner that can set the relay
  for:
  - notes
- id: ownereoa
  code: '0x30c504fc888b4c88efe6a003dd8304fc0f4dac4e'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: builtin
  source: '0x435cd12f57f9b9acebbbe2444f3f8653913173a3'
  file: DecoProxyFactory.sol
  line: 47
  has: return ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, with no fixed gas amount
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-435cd12f, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-183, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Deco projects: startProject is sent by the client only (line 1150) and needs the maker''s EIP-712
    ECDSA signature; live behind its relay. PQ-21, INFORMATIONAL, liveness. Kept in findings/ with unfixed: no-vouch,
    by the lead''s ruling of 2026-12-21 15:00 on #4194: the signer loses, and another party sends the checking call,
    which the card''s check names; until the owner rules, such rows do not move to fixed/. Corrected by the reader
    after the refuter: unfixed added and What happens rewritten to say who sends. Reviewer notes rewritten before
    filing so that none says the vouch covers the card.'
- who: "reader-183"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: startProject (lines 1150-1165, 1529-1530) needs the maker's ECDSA signature and the client as sender; relay names it live; checks ok; sender gate checked: PQ-21, unfixed no-vouch per lead ruling"
  claims: "fb251e27dfb9f3e930f8db65bc3e66266ea4f32bbbb052bf7e73bf78dd9fa6cd"
related: []
---

## What happens

Deco.Network's projects contract starts a project only when the client sends it with the maker's ECDSA signature of the agreement. A maker whose account takes real code cannot vouch in the client's call, so no new project can name it; an EIP-7702 delegation keeps working.

## Evidence

- [startProject](https://etherscan.io/address/0x435cd12f57f9b9acebbbe2444f3f8653913173a3#code) must be sent by the client and requires the recovered address to equal the maker named in the call.

## Reviewer notes

### Mechanism

startProject requires msg.sender to be the client named in the call (line 1150), then isMakersSignatureValid (lines 1523-1531) hashes an EIP-712 Proposal of the agreement id and arbiter under the Deco.Network domain, recovers it with the ECDSA library (the Solidity ecrecover builtin, line 47) and requires the result to equal _maker (line 1530). On success it deploys an escrow clone for the client through the relay's escrow factory and records the project with that maker (lines 1165-1180). No other function records a project; the maker's later acts here (terminateProject, rateProjectSecondParty) check msg.sender, with no signature. At the block, relayContractAddress() is 0x32a6eeda63740b7a9789cb949660c03cd36fc59a, whose projectsContractAddress() is this address, so this is the projects contract the relay uses. The owner, 0x30c504fc888b4c88efe6a003dd8304fc0f4dac4e, is an account without code. Under the amended text the signer's wallet can vouch only in a transaction that runs its code first, and the client sends this call, so the card keeps unfixed: no-vouch until the owner rules.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a maker with code: isMakersSignatureValid only compares the recovered address with _maker (lines 1523-1531).
- Ruled out: a fixed gas amount: the recovery is the Solidity ecrecover builtin (line 47), which forwards the gas it needs.
- Ruled out: a signature checked again later: the maker's signature is checked once, in the call that starts the project; nothing it already holds depends on it.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
