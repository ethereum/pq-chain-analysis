---
id: noisegptmigrationhandle-1cc6549d-fixed-signer
format: 2
title: Migration claims stop if the owner moves its account to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the claim and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cc6549dff7630ddba563dd394360b3f63556a49'
  name: NoiseGPTMigrationHandle
  code: verified
  code_url: https://etherscan.io/address/0x1cc6549dff7630ddba563dd394360b3f63556a49#code
  copies: 41
  family: 0ca1f3bff7ac134553c71015d92c5853
  upgradeable: 'no'
  admin: '0x0d4f2851e0d99b6a1d03ac418a218a7450ebb208'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new claim contract under another key before moving the owner's account to real code, if claims
  still run.
evidence_level: source
checks:
- id: recover
  source: '0x1cc6549dff7630ddba563dd394360b3f63556a49'
  file: contracts/standard/Contract.sol
  line: 34
  has: address signer = ecrecover(ethSignedMessage, v, r, s);
  says: claim recovers the signer of the caller's message with ecrecover
  for:
  - evidence-1
  - what
- id: match
  source: '0x1cc6549dff7630ddba563dd394360b3f63556a49'
  file: contracts/standard/Contract.sol
  line: 35
  has: require(signer == owner, "Invalid signature");
  says: the recovered signer must be the owner
  for:
  - evidence-1
  - justification
  - what
- id: flag
  source: '0x1cc6549dff7630ddba563dd394360b3f63556a49'
  file: contracts/standard/Contract.sol
  line: 37
  has: hasClaimed[msg.sender] = true;
  says: a valid claim records the caller as claimed
  for:
  - what
- id: ctor
  source: '0x1cc6549dff7630ddba563dd394360b3f63556a49'
  file: contracts/standard/Contract.sol
  lines:
  - 22
  - 24
  has: owner = msg.sender;
  says: the constructor sets the owner to the deployer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: noset
  selector: '0x1cc6549dff7630ddba563dd394360b3f63556a49'
  fn: transferOwnership(address)
  absent: true
  says: the runtime code has no transferOwnership
  for:
  - action
  - justification
  - what
- id: active
  call: '0x1cc6549dff7630ddba563dd394360b3f63556a49'
  fn: isClaimActive()(bool)
  is: true
  says: claims are open at the block
  for:
  - action
  - evidence-2
- id: owner
  call: '0x1cc6549dff7630ddba563dd394360b3f63556a49'
  fn: owner()(address)
  is: '0x0d4f2851e0d99b6a1d03ac418a218a7450ebb208'
  says: the owner whose signature claim requires
  for:
  - evidence-2
- id: ownercode
  code: '0x0d4f2851e0d99b6a1d03ac418a218a7450ebb208'
  is: empty
  says: the owner account has no code at the block
  for:
  - evidence-2
- id: ownernonce
  nonce: '0x0d4f2851e0d99b6a1d03ac418a218a7450ebb208'
  is: 20
  says: the owner account has sent 20 transactions
  for:
  - evidence-2
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1cc6549dff7630ddba563dd394360b3f63556a49'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: who-sends
  source: '0x1cc6549dff7630ddba563dd394360b3f63556a49'
  file: 'contracts/standard/Contract.sol'
  line: 29
  has: 'bytes32 message = keccak256(abi.encodePacked(msg.sender));'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-1cc6549d, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NoiseGPTMigrationHandle (verified; the old row''s PublicSaleClaim name was wrong): claim accepts
    only the owner''s ecrecover signature; the owner is set only in the constructor and the runtime has no transferOwnership.
    Claims are open; the owner has no code (20 txs). Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice).
    Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NoiseGPTMigrationHandle (verified; the old row's PublicSaleClaim name was wrong): claim accepts only the owner's ecrecover signature; the owner is set only in the constructor and the runtime has no..."
  claims: "f4d9064a10b0b3e16bcb758ab5da353100156c64ccf6363ba606d11500e7a9a6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants need the key's signature and lose the claim; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "5f63d03897d01a8b22e3fb974e3bb3d90e27fb8f02bb619f9b35554673db9422"
related: []
---

## What happens

This migration contract records a user's claim only with a signature from its owner key, which the constructor sets and no function can change. If the owner's account takes real code, every new claim fails. Claimants can't make the key vouch; an EIP-7702 delegation still works.

## Evidence

- [claim](https://etherscan.io/address/0x1cc6549dff7630ddba563dd394360b3f63556a49#code) recovers the signer with ecrecover and requires it to equal the owner, set only in the constructor.
- [Claims](https://etherscan.io/address/0x1cc6549dff7630ddba563dd394360b3f63556a49#code) are open, and the owner is an account without code that has sent 20 transactions.

## Reviewer notes

### Mechanism

claim(v, r, s) (Contract.sol lines 26-38) hashes the caller's address as an Ethereum signed message, recovers the signer with ecrecover and requires it to equal owner; it then sets hasClaimed[msg.sender]. owner is written only in the constructor (lines 22-24); the contract has no transferOwnership or other setter (selector 0xf2fde38b absent from the runtime code). toggleClaim (line 40) lets the owner pause or reopen claims; withdrawTokens and withdrawETH (lines 44-52) send balances to the owner by a direct owner call without a signature. Under EIP-8151 a claim signature from an owner account with real code recovers nothing and claim reverts with Invalid signature. Under the amended EIP-8151 only the key's own code could vouch for its signature. Claimants lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999; 41 addresses run this code.
- Ruled out: an ERC-1271 or code-size path: claim has only the ecrecover comparison (lines 34-35).
- Ruled out: a setter for owner: only the constructor writes it (lines 22-24), and transferOwnership's selector is absent from the runtime code.
- Ruled out: a closed path: isClaimActive is true at the block and the owner is an account without code, nonce 20.
- Ruled out: locked funds: the address holds 0 ETH at the block; withdrawals are owner calls without a signature, so nothing here is locked by the claim path.
- Ruled out: a different contract: the old row named it PublicSaleClaim; the verified source and the runtime selectors (claim, toggleClaim, withdrawTokens, withdrawETH, hasClaimed) are NoiseGPTMigrationHandle's.
- Ruled out: a rated issue: claim forwards all gas to ecrecover (no fixed gas amount), and a claim signature is checked in the same call that records it, so it is not a voucher someone already acted on.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
