---
id: vessels-35c0bc83-rotate-signer-before-migrating
format: 2
title: 'Vessels: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No campaign has started. If the owner schedules one, a signer with real code stops mints; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x35c0bc83a843b87fb3139670c7770e6d078124ee'
  name: Vessels
  code: verified
  code_url: https://etherscan.io/address/0x35c0bc83a843b87fb3139670c7770e6d078124ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe43c6d9cb01b7daae247945c3259f93dbbc311ea'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x35c0bc83a843b87fb3139670c7770e6d078124ee'
  file: Vessels.sol
  line: 94
  has: if (ECDSA.recover(digest, signature) != signer) revert InvalidPermit();
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x35c0bc83a843b87fb3139670c7770e6d078124ee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x35c0bc83a843b87fb3139670c7770e6d078124ee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x35c0bc83a843b87fb3139670c7770e6d078124ee'
  file: Vessels.sol
  line: 120
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x35c0bc83a843b87fb3139670c7770e6d078124ee'
  fn: signer()(address)
  is: '0x15c3fcf93af65ddb25d848631136436d472f448f'
  says: The signer it keeps in storage is 0x15c3fcf93af65ddb25d848631136436d472f448f at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x15c3fcf93af65ddb25d848631136436d472f448f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard
  source: '0x35c0bc83a843b87fb3139670c7770e6d078124ee'
  file: 'Vessels.sol'
  line: 86
  has: 'if (paused || startsAt == 0 || block.timestamp < startsAt || block.timestamp >= revealAt) revert MintClosed();'
  says: 'mint needs an unpaused, scheduled and running campaign before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0x35c0bc83a843b87fb3139670c7770e6d078124ee'
  fn: 'paused()(bool)'
  is: 'true'
  says: 'The contract is paused at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0x35c0bc83a843b87fb3139670c7770e6d078124ee'
  file: 'Vessels.sol'
  line: 75
  has: 'function scheduleCampaign(uint64 start) external onlyOwner {'
  says: 'The owner can schedule the campaign, which unpauses it (line 80)'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0x35c0bc83a843b87fb3139670c7770e6d078124ee'
  fn: 'owner()(address)'
  is: '0xe43c6d9cb01b7daae247945c3259f93dbbc311ea'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0xe43c6d9cb01b7daae247945c3259f93dbbc311ea'
  is: empty
  says: 'The account has no code'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0xe43c6d9cb01b7daae247945c3259f93dbbc311ea'
  min: 1
  says: 'The account''s transaction count at the block'
  for:
  - notes
- id: starts
  call: '0x35c0bc83a843b87fb3139670c7770e6d078124ee'
  fn: 'startsAt()(uint64)'
  is: '0'
  says: 'No campaign is scheduled at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: not-closed
  call: '0x35c0bc83a843b87fb3139670c7770e6d078124ee'
  fn: 'permanentlyClosed()(bool)'
  is: 'false'
  says: 'The edition is not permanently closed at the block'
  for:
  - notes
- id: prepare
  source: '0x35c0bc83a843b87fb3139670c7770e6d078124ee'
  file: 'Vessels.sol'
  line: 68
  has: 'function prepareProduction(bytes32 commitment) external onlyOwner {'
  says: 'The owner can mark production ready, which scheduleCampaign needs'
  for:
  - what
  - evidence-2
  - notes
- id: unpause
  source: '0x35c0bc83a843b87fb3139670c7770e6d078124ee'
  file: 'Vessels.sol'
  line: 80
  has: 'paused = false;'
  says: 'scheduleCampaign unpauses the mint'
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Vessels.sol:94 checks the ECDSA result against the stored signer, there is no 1271 selector, owner-only setSigner (line 120) replaces it, and signer 0x15c3\u2026448f has no code."
  claims: "ca7a05f1a5a6a112de3a96ed28db4365685f725a29461cd267d1de2715b85639"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: mint paused, startsAt 0 (Vessels.sol:86); owner without code can prepareProduction and scheduleCampaign (line 75), signer settable"
  claims: "a21f8762af12d4673895d95356520abe5da87fa7a1b94655ee502598a79a8a5e"
related: []
---

## What happens

Vessels' mint is dormant: it is paused and no campaign is scheduled. The owner can prepare and schedule one; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0x35c0bc83a843b87fb3139670c7770e6d078124ee#code) needs an unpaused, scheduled campaign that is running, then checks an ECDSA signature against the stored signer.
- [prepareProduction, scheduleCampaign and setSigner](https://etherscan.io/address/0x35c0bc83a843b87fb3139670c7770e6d078124ee#code) start a campaign and replace the signer; only the owner can call them.
- It is paused with no campaign scheduled; the owner is [0xe43c…11ea](https://etherscan.io/address/0xe43c6d9cb01b7daae247945c3259f93dbbc311ea), an account without code.

## Reviewer notes

### Mechanism

mint (Vessels.sol, line 85) recovers a signer on line 94 and tests it on line 94 against the signer it keeps in storage (signer() returns 0x15c3fcf93af65ddb25d848631136436d472f448f). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Vessels.sol, line 120) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused is true and startsAt is 0, and mint (line 86) needs a running campaign. The owner, an account without code that has sent a transaction, can call prepareProduction (line 68) and scheduleCampaign (line 75), which unpauses; permanentlyClosed is false.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the paused, never scheduled campaign and the owner's prepareProduction and scheduleCampaign that open it; migration notice and rating stand.
