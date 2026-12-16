---
id: voteerc20-00b1f41f-signed-shortcut-lost
format: 2
title: Dormant NUM governor loses signed votes from accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: A voter with real code loses signed and relayed votes; a direct vote from its own account still counts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00b1f41f5a4c9967aaf7d3549da21613b7720f68'
  name: VoteERC20
  code: verified
  code_url: https://etherscan.io/address/0xfcc474b355b7e47f0f90926ce53a3124719be9c3#code
  proxy_of: '0xfcc474b355b7e47f0f90926ce53a3124719be9c3'
  copies: 9
  family: 470f07ed624875a110248dfff2414e07
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell voters whose accounts take real code to vote with castVote from that account; their signed votes will
  be refused.
evidence_level: source
checks:
- id: sig
  source: '0x00b1f41f5a4c9967aaf7d3549da21613b7720f68'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 338
  - 344
  has: address voter = ECDSAUpgradeable.recover(
  says: castVoteBySig counts the vote for the address an ECDSA recovery returns
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x00b1f41f5a4c9967aaf7d3549da21613b7720f68'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 170
  - 171
  has: if (signer == address(0)) {
  says: a recovery that returns zero is treated as an invalid signature and reverts
  for:
  - justification
  - what
- id: direct
  source: '0x00b1f41f5a4c9967aaf7d3549da21613b7720f68'
  file: '@openzeppelin/contracts-upgradeable/governance/GovernorUpgradeable.sol'
  lines:
  - 311
  - 313
  has: address voter = _msgSender();
  says: castVote counts the vote for the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: token
  call: '0x00b1f41f5a4c9967aaf7d3549da21613b7720f68'
  fn: token()(address)
  is: '0x3496B523e5C00a4b4150D6721320CdDb234c3079'
  says: the governor's voting token is NUM at 0x3496...3079
  for:
  - what
- id: noprop
  call: '0x00b1f41f5a4c9967aaf7d3549da21613b7720f68'
  fn: proposalIndex()(uint256)
  is: '0'
  says: no proposal was ever created
  for:
  - evidence-2
  - what
- id: propose-reverts
  call: '0x00b1f41f5a4c9967aaf7d3549da21613b7720f68'
  from: '0xde9f23dc5a9f78a2315b0113e4259f0c26ba3255'
  data: '0x7d5e81e2000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000160000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000b1f41f5a4c9967aaf7d3549da21613b7720f680000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000017800000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: a proposal call reverts at the block
  for:
  - evidence-2
  - what
- id: getvotes
  source: '0x00b1f41f5a4c9967aaf7d3549da21613b7720f68'
  file: '@openzeppelin/contracts-upgradeable/governance/extensions/GovernorVotesUpgradeable.sol'
  line: 30
  has: return token.getPastVotes(account, blockNumber);
  says: voting weight, needed to propose and to vote, is read from the token's getPastVotes
  for:
  - evidence-2
  - what
- id: novotes
  call: '0x3496b523e5c00a4b4150d6721320cddb234c3079'
  fn: getPastVotes(address,uint256)(uint256)
  args:
  - '0xde9f23dc5a9f78a2315b0113e4259f0c26ba3255'
  - 26438000
  reverts: true
  says: the NUM token does not answer getPastVotes
  for:
  - evidence-2
  - what
- id: novotes-impl
  selector: '0x1827693da6234cfb41664be5b1dba781fa7b40ea'
  fn: getPastVotes(address,uint256)
  absent: true
  says: the NUM token's implementation has no getPastVotes function
  for:
  - evidence-2
  - what
- id: tok-impl
  storage: '0x3496b523e5c00a4b4150d6721320cddb234c3079'
  slot: '0x7050c9e0f4ca769c69bd3a8ef740bc37934f8e2c036e5a723fd8ee048ed3f8c3'
  is: '0x0000000000000000000000001827693da6234cfb41664be5b1dba781fa7b40ea'
  says: the NUM proxy runs implementation 0x1827...40ea
  for:
  - what
- id: tok-admin
  storage: '0x3496b523e5c00a4b4150d6721320cddb234c3079'
  slot: '0x10d6a54a4754c8869d6886b5f5d7fbfa5b4522237ea5c60d11bc4e7a1ff9390b'
  is: '0x000000000000000000000000de9f23dc5a9f78a2315b0113e4259f0c26ba3255'
  says: the NUM proxy's admin is 0xde9f...3255
  for:
  - what
- id: tok-upgrade
  selector: '0x3496b523e5c00a4b4150d6721320cddb234c3079'
  fn: upgradeTo(address)
  says: the NUM proxy has an upgrade function
  for:
  - what
- id: adm-eoa
  code: '0xde9f23dc5a9f78a2315b0113e4259f0c26ba3255'
  is: empty
  says: the token's admin is an account without code
  for:
  - what
- id: adm-nonce
  nonce: '0xde9f23dc5a9f78a2315b0113e4259f0c26ba3255'
  min: 1
  says: the token's admin has sent transactions
  for:
  - what
- id: fwd-trusted
  call: '0x00b1f41f5a4c9967aaf7d3549da21613b7720f68'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xc82bbe41f2cf04e3a8efa18f7032bdd7f6d98a81'
  is: 'true'
  says: the governor trusts this forwarder to name the sender
  for:
  - justification
  - what
- id: fwd-erc2771
  source: '0x00b1f41f5a4c9967aaf7d3549da21613b7720f68'
  file: contracts/openzeppelin-presets/metatx/ERC2771ContextUpgradeable.sol
  lines:
  - 30
  - 35
  has: sender := shr(96, calldataload(sub(calldatasize(), 20)))
  says: a call from a trusted forwarder counts as the address appended to its calldata
  for:
  - justification
  - what
- id: fwd-ecdsa
  bytecode: '0xc82bbe41f2cf04e3a8efa18f7032bdd7f6d98a81'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the forwarder''s code carries the ECDSA library''s ''ECDSA: invalid signature'' revert'
  for:
  - justification
  - what
- id: fwd-execute
  selector: '0xc82bbe41f2cf04e3a8efa18f7032bdd7f6d98a81'
  fn: execute((address,address,uint256,uint256,uint256,bytes),bytes)
  says: the forwarder relays signed requests
  for:
  - justification
  - what
- id: fwd-no-1271
  bytecode: '0xc82bbe41f2cf04e3a8efa18f7032bdd7f6d98a81'
  has: 1626ba7e
  absent: true
  says: the forwarder has no ERC-1271 path for a signer with code
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-00b1f41f, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/justification: a voter with code also loses votes relayed by the trusted ECDSA forwarder
    0xc82bbe41f2cf04e3a8efa18f7032bdd7f6d98a81; the card should say the signed ballot and forwarder-relayed votes
    are lost and only castVote from the voter''s own account still counts (the card was edited after this answer)'
- who: reader-132, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: VoteERC20 governor for NUM: a holder votes directly or by an ECDSA-signed ballot (castVoteBySig),
    no ERC-1271 path. A voter whose account takes real code loses signed votes but keeps castVote: a migration notice,
    PQ-19 INFORMATIONAL (was LOW). Dormant: no proposal exists and propose reverts because NUM has no vote records;
    NUM''s live proxy admin could upgrade it. Correction from the refuter''s objection: the governor also trusts
    ERC-2771 forwarder 0xc82bbe41, which relays only ECDSA-signed requests with no ERC-1271 path, so relayed votes
    are lost too; the card and justification now say so.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: castVoteBySig recovers the voter by ECDSA (GovernorUpgradeable.sol:338-344) beside castVote by _msgSender (311-313); NUM lacks getPastVotes so propose reverts and voting is dormant"
  claims: "315058e4980ca76e52831bbca0edb5c936e16150e701e8e790eebfcc154015b3"
related: []
---

## What happens

This NUM governor lets a holder vote directly or by an ECDSA-signed ballot. A voter whose account takes real code loses signed and forwarder-relayed votes; a 7702 delegation keeps working. No proposal exists: NUM lacks the vote records the governor reads, unless its admin upgrades it.

## Evidence

- [castVoteBySig](https://etherscan.io/address/0x00b1f41f5a4c9967aaf7d3549da21613b7720f68#code) takes the voter from an ECDSA recovery; castVote takes the caller.
- The [NUM token](https://etherscan.io/address/0x3496b523e5c00a4b4150d6721320cddb234c3079) has no getPastVotes, which the governor needs to create a proposal.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of Thirdweb's VoteERC20 (OpenZeppelin Governor 4.x). castVoteBySig (GovernorUpgradeable lines 331-345) recovers the voter with ECDSAUpgradeable.recover over an EIP-712 ballot and passes it to _castVote; ECDSA reverts when the recovery returns zero (ECDSAUpgradeable line 170), which is what EIP-8151 returns for an account with real code. castVote and castVoteWithReason (lines 311-326) count the vote for _msgSender(), the caller or the user a trusted ERC-2771 forwarder names. No ERC-1271 path exists. Weight comes from token.getPastVotes (GovernorVotesUpgradeable line 30) and propose needs getVotes(msg.sender) above the threshold (line 206). The token, NUM at 0x3496...3079, is a ZeppelinOS-slot proxy whose implementation 0x1827...40ea has no getPastVotes, getPastTotalSupply or getVotes selector, so propose reverts and proposalIndex is 0: no vote can be cast at the block. The token's proxy admin 0xde9f...3255 is an account without code (nonce 2) and the proxy has upgradeTo, so an upgrade to a vote-capable token would reopen voting.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: path closed for good: the token's admin is a live account without code and can upgrade the NUM proxy, so the voting path could reopen; the card states the dormancy instead.
- Ruled out: a fault from EIP-8151 alone: castVoteBySig calls ECDSA recovery with all gas, no fixed gas amount; no transaction was ever made to vote (nonce 1, proposalIndex 0).
- Ruled out: ERC-1271 for voters with code: castVoteBySig has none (lines 331-345).
- Ruled out: relayed votes through an ERC-2771 forwarder: the forwarder checks that signature, not this contract; the trusted forwarders set at initialization were not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
