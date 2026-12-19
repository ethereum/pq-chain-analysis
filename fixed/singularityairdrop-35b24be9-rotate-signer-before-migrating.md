---
id: singularityairdrop-35b24be9-rotate-signer-before-migrating
format: 2
title: 'SingularityAirdrop: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The claim window has closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35b24be964fa0a0cda6e57331b9ea5de7d9827c6'
  name: SingularityAirdrop
  code: verified
  code_url: https://etherscan.io/address/0x35b24be964fa0a0cda6e57331b9ea5de7d9827c6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa7a31d206042b8a3e81aa4cf8c68c1b76856ee48'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with updateAuthorizer before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x35b24be964fa0a0cda6e57331b9ea5de7d9827c6'
  file: contracts/SingularityAirdrop.sol
  line: 96
  has: address signAddress = ecrecover(message, v, r, s);
  says: _validateClaim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x35b24be964fa0a0cda6e57331b9ea5de7d9827c6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x35b24be964fa0a0cda6e57331b9ea5de7d9827c6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x35b24be964fa0a0cda6e57331b9ea5de7d9827c6'
  file: contracts/SingularityAirdrop.sol
  line: 97
  has: require(signAddress == authorizer, "Invalid request or signature for claim");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x35b24be964fa0a0cda6e57331b9ea5de7d9827c6'
  file: contracts/SingularityAirdrop.sol
  line: 41
  has: function updateAuthorizer
  says: updateAuthorizer changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x35b24be964fa0a0cda6e57331b9ea5de7d9827c6'
  fn: authorizer()(address)
  is: '0xbc7d9d6fe7eeb1788ab6165519d2dc3508282719'
  says: The signer it keeps in storage is 0xbc7d9d6fe7eeb1788ab6165519d2dc3508282719 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xbc7d9d6fe7eeb1788ab6165519d2dc3508282719'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x35b24be964fa0a0cda6e57331b9ea5de7d9827c6'
  file: 'SingularityAirdrop.sol'
  line: 91
  has: 'require(airDropWindowId == currentAirDropWindowId && now >= currentClaimStartTime && now <= currentClaimEndTime, "Invalid claim request");'
  says: 'claim reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x35b24be964fa0a0cda6e57331b9ea5de7d9827c6'
  fn: 'currentClaimEndTime()(uint256)'
  is: 1682514000
  says: 'currentClaimEndTime at the block: claim is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x35b24be964fa0a0cda6e57331b9ea5de7d9827c6'
  file: 'SingularityAirdrop.sol'
  lines: [70, 79]
  has: 'function configureAirDropClaim(uint256 airDropWindowId, uint256 claimStartTime, uint256 claimEndTime) external onlyOwner {'
  says: 'the owner can open a new window with configureAirDropClaim'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x35b24be964fa0a0cda6e57331b9ea5de7d9827c6'
  fn: 'owner()(address)'
  is: '0xa7a31d206042b8a3e81aa4cf8c68c1b76856ee48'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0x35b24be964fa0a0cda6e57331b9ea5de7d9827c6'
  file: 'SingularityAirdrop.sol'
  line: 161
  has: '_validateClaim(token, airDropAmount, airDropId, airDropWindowId, v, r, s);'
  says: 'claimAndStake, another signed entry, reverts unless this holds'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim is shut at the block (currentClaimEndTime() read; SingularityAirdrop.sol:91); the owner can reopen it with configureAirDropClaim (line 70); recovery against the signer, no 1271 selector."
  claims: "43a47e3e6c447d3f3250bd345d5b7a4a3d53361b1b3063f2eb9fbc548fcf8df4"
related: []
---

## What happens

SingularityAirdrop's claim checks the stored signer's ECDSA signature, and at the block claim is shut: the claim window closed in April 2023. The owner can open a new window; then a signer that takes real code breaks claim. The signer can be replaced first.

## Evidence

- [_validateClaim](https://etherscan.io/address/0x35b24be964fa0a0cda6e57331b9ea5de7d9827c6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateAuthorizer and configureAirDropClaim](https://etherscan.io/address/0x35b24be964fa0a0cda6e57331b9ea5de7d9827c6#code) change the signer and reopen claim, which is shut at the block.
- The signer at the block is [0xbc7d…2719](https://etherscan.io/address/0xbc7d9d6fe7eeb1788ab6165519d2dc3508282719), an account without code.

## Reviewer notes

### Mechanism

_validateClaim (contracts/SingularityAirdrop.sol, line 85) recovers a signer on line 96 and tests it on line 97 against the signer it keeps in storage (authorizer() returns 0xbc7d9d6fe7eeb1788ab6165519d2dc3508282719). Neither isValidSignature selector is in the code, so that account is never asked. updateAuthorizer (contracts/SingularityAirdrop.sol, line 41) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentClaimEndTime() is 1682514000 (April 2023), so claim and claimAndStake revert in _validateClaim at line 91. The owner, an account without code that has sent transactions, can open a new window with configureAirDropClaim (line 70); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
