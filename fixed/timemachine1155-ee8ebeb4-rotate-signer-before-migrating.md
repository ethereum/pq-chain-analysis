---
id: timemachine1155-ee8ebeb4-rotate-signer-before-migrating
format: 2
title: 'TimeMachine1155: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'isClaimOpen is off. If the owner turns it on, a signer with real code breaks claim; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xee8ebeb41b28afad38f64c8dab5039ff31158eeb'
  name: TimeMachine1155
  code: verified
  code_url: https://etherscan.io/address/0xee8ebeb41b28afad38f64c8dab5039ff31158eeb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x891999f0da21ecb873bc6b166bb5283e513ab788'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 29
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xee8ebeb41b28afad38f64c8dab5039ff31158eeb'
  file: contracts/TimeMachine1155.sol
  line: 43
  has: address _signer = verifyClaim(_claimer, _tokenId, _count, _signature);
  says: claim recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xee8ebeb41b28afad38f64c8dab5039ff31158eeb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xee8ebeb41b28afad38f64c8dab5039ff31158eeb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xee8ebeb41b28afad38f64c8dab5039ff31158eeb'
  file: contracts/TimeMachine1155.sol
  line: 44
  has: require(signer == _signer, "Not authorized to claim");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xee8ebeb41b28afad38f64c8dab5039ff31158eeb'
  file: contracts/TimeMachine1155.sol
  line: 75
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x04bb82a63369179113a316a8bd280217831462f6'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0xee8ebeb41b28afad38f64c8dab5039ff31158eeb'
  file: contracts/TimeMachine1155.sol
  line: 31
  has: 'require(isClaimOpen, "Claim not open");'
  says: 'claim requires isClaimOpen before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-state
  call: '0xee8ebeb41b28afad38f64c8dab5039ff31158eeb'
  fn: 'isClaimOpen()(bool)'
  is: false
  says: 'isClaimOpen is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-setter
  source: '0xee8ebeb41b28afad38f64c8dab5039ff31158eeb'
  file: contracts/TimeMachine1155.sol
  line: 71
  has: 'function setClaimOpen(bool _isClaimOpen) external onlyOwner {'
  says: 'Only the owner can turn isClaimOpen back on with setClaimOpen'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0xee8ebeb41b28afad38f64c8dab5039ff31158eeb'
  fn: 'owner()(address)'
  is: '0x891999f0da21ecb873bc6b166bb5283e513ab788'
  says: 'The owner can turn the switch on and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0x891999f0da21ecb873bc6b166bb5283e513ab788'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0x891999f0da21ecb873bc6b166bb5283e513ab788'
  min: 1
  says: 'The owner has sent transactions, so its key can still call setClaimOpen'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs isClaimOpen (false); owner's setClaimOpen reopens, setSigner (line 75) rotates; no 1271"
  claims: "997cf7eb25ac3c22dfda24a868a4b982aecb77424ff3ec20677e4d590a5bcae5"
related: []
---

## What happens

TimeMachine1155's claim is dormant: isClaimOpen is off. The owner can turn it on with setClaimOpen; then calls need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [claim](https://etherscan.io/address/0xee8ebeb41b28afad38f64c8dab5039ff31158eeb#code) requires isClaimOpen, then checks an ECDSA signature against the stored signer.
- [setClaimOpen](https://etherscan.io/address/0xee8ebeb41b28afad38f64c8dab5039ff31158eeb#code) turns isClaimOpen back on; only the owner can call it.
- isClaimOpen is off at the block; the owner is [0x8919…b788](https://etherscan.io/address/0x891999f0da21ecb873bc6b166bb5283e513ab788), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

claim (contracts/TimeMachine1155.sol, line 39) recovers a signer on line 43 and tests it on line 44 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/TimeMachine1155.sol, line 75) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isClaimOpen is off at the block and claim (line 31) requires it. The owner, an account without code that has sent transactions, can turn it on with setClaimOpen (line 71); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states isClaimOpen off at the block and how it reopens; migration notice and rating stand.
