---
id: ratchettoken-da5810b3-signed-shortcut-lost
format: 2
title: RatchetToken holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks by itself; a holder who moves to real code loses only the signed shortcuts.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda5810b3100be3319e28daa5ca986c2253da54ae'
  name: RatchetToken
  code: verified
  code_url: https://etherscan.io/address/0xced67a36663d834fe4e28aa7ebb40e8b72c2a8e7#code
  proxy_of: '0xced67a36663d834fe4e28aa7ebb40e8b72c2a8e7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8855b1f6b52e75c1d9ada4939fe66f92486c8723'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit and delegateBySig stop working once their accounts take real code; approve and
  delegate still work.
evidence_level: source
checks:
- id: permit
  source: '0xced67a36663d834fe4e28aa7ebb40e8b72c2a8e7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  lines:
  - 71
  - 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegatebysig
  source: '0xced67a36663d834fe4e28aa7ebb40e8b72c2a8e7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 148
  - 155
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates its votes
  for:
  - action
  - what
- id: approve
  source: '0xced67a36663d834fe4e28aa7ebb40e8b72c2a8e7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 144
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0xced67a36663d834fe4e28aa7ebb40e8b72c2a8e7'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  lines:
  - 132
  - 133
  has: _delegate(_msgSender(), delegatee);
  says: delegate sets the caller's delegate with no signature
  for:
  - action
  - justification
  - what
- id: inherits
  source: '0xced67a36663d834fe4e28aa7ebb40e8b72c2a8e7'
  file: contracts/libraries/ERC20BlacklistTokenU.sol
  line: 9
  has: ERC20PermitUpgradeable, ERC20VotesUpgradeable
  says: the token inherits permit and vote delegation by signature
  for:
  - what
- id: no1271
  selector: '0xced67a36663d834fe4e28aa7ebb40e8b72c2a8e7'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks an account through ERC-1271
  for:
  - what
- id: supply
  call: '0xda5810b3100be3319e28daa5ca986c2253da54ae'
  fn: totalSupply()(uint256)
  is: '186300'
  says: the token is initialized and has a supply at the block
  for:
  - notes
- id: notpaused
  call: '0xda5810b3100be3319e28daa5ca986c2253da54ae'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-da5810b3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-155, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Added row (proxy or token in use behind a removed row): ECDSA-only signed path beside a direct
    call, a migration notice, INFORMATIONAL (was LOW). Author and refuter agree.'
- who: "reader-155"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "94a64bc57ddf378a285d7b591967d60740b8a57efc4e13c3dfbad562ceb1e5bb"
related: []
---

## What happens

RatchetToken lets a holder approve a spender with a signed permit, or delegate votes by signature, checked with ECDSA only. A holder whose account takes real code loses both; approve and delegate by direct call still work, as does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0xced67a36663d834fe4e28aa7ebb40e8b72c2a8e7#code) recovers the signer with ECDSA and requires it to equal the owner; approve takes no signature.

## Reviewer notes

### Mechanism

The proxy runs RatchetToken, which inherits ERC20PermitUpgradeable and ERC20VotesUpgradeable (ERC20BlacklistTokenU line 9). permit (draft-ERC20PermitUpgradeable lines 56-75) recovers the signer with ECDSAUpgradeable.recover and requires signer == owner before _approve. delegateBySig (ERC20VotesUpgradeable lines 139-156) recovers the signer and delegates its votes. Neither asks an account with code through ERC-1271. Under EIP-8151 the recovery returns nothing for an account with real code, so recover reverts and both shortcuts fail for that holder. approve (ERC20Upgradeable lines 141-145) and delegate (ERC20Votes lines 132-134) act for msg.sender with no signature, so the same acts stay open by a direct call. At the block the token is not paused, totalSupply is 186,300 (0 decimals), and the contract was initialized with a permit domain.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature selector, and permit and delegateBySig call only ECDSA recover.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover through Solidity, which forwards all gas.
- Ruled out: a locked asset: permit and delegateBySig only set an allowance or a delegate; transfers and approve need no signature.
- Ruled out: an unused address: the proxy is initialized, holds a supply of 186,300 and is not paused at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
