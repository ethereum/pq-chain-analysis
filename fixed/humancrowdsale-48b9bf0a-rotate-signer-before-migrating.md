---
id: humancrowdsale-48b9bf0a-rotate-signer-before-migrating
format: 2
title: 'HumanCrowdsale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The allow-list sale is finished. If it is reopened, a signer with real code breaks it; the signer can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48b9bf0aa0f952c5d3637e4c550efc194532a0be'
  name: HumanCrowdsale
  code: verified
  code_url: https://etherscan.io/address/0x48b9bf0aa0f952c5d3637e4c550efc194532a0be#code
  copies: 1
  upgradeable: 'no'
  admin: '0x361bb0e9b8a6f875518aa9aebbe974b1f4230501'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigningKey before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x48b9bf0aa0f952c5d3637e4c550efc194532a0be'
  file: contracts/neymar/neymar712/Signer.sol
  line: 67
  has: return signingKey == recoverSigner(sender, TYPEHASH, signature);
  says: restorable recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x48b9bf0aa0f952c5d3637e4c550efc194532a0be'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x48b9bf0aa0f952c5d3637e4c550efc194532a0be'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x48b9bf0aa0f952c5d3637e4c550efc194532a0be'
  file: contracts/neymar/neymar712/Signer.sol
  line: 47
  has: function setSigningKey
  says: setSigningKey changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: state-condition
  source: '0x48b9bf0aa0f952c5d3637e4c550efc194532a0be'
  file: contracts/neymar/crowdsale/HumanCrowdsale.sol
  lines:
  - 61
  - 62
  has: requiresSignature(_signature)
  says: allowMint runs only in the ALLOW state, and then checks the signature
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-modifier
  source: '0x48b9bf0aa0f952c5d3637e4c550efc194532a0be'
  file: contracts/neymar/crowdsale/HumanCrowdsale.sol
  line: 55
  has: require(state == _state
  says: The state must equal the one the function names
  for:
  - what
  - evidence-1
  - notes
- id: state
  call: '0x48b9bf0aa0f952c5d3637e4c550efc194532a0be'
  fn: state()(uint8)
  is: '4'
  says: The state is 4 (FINISH) at the block, not 1 (ALLOW)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: state-setter
  source: '0x48b9bf0aa0f952c5d3637e4c550efc194532a0be'
  file: contracts/neymar/crowdsale/HumanCrowdsale.sol
  line: 120
  has: function setState(HumanState _state) external onlyRole(CROWD_ROLE) {
  says: A CROWD_ROLE holder can set the state back to ALLOW
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-role
  call: '0x48b9bf0aa0f952c5d3637e4c550efc194532a0be'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xadea79c889bd3b1c3741170961b41a220da7b506cba27d5d6378384a5092885a'
  - '0x361bb0e9b8a6f875518aa9aebbe974b1f4230501'
  is: 'true'
  says: The owner holds CROWD_ROLE at the block
  for:
  - what
  - evidence-3
  - notes

- id: owner
  call: '0x48b9bf0aa0f952c5d3637e4c550efc194532a0be'
  fn: owner()(address)
  is: '0x361bb0e9b8a6f875518aa9aebbe974b1f4230501'
  says: The owner holds CROWD_ROLE and can replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x361bb0e9b8a6f875518aa9aebbe974b1f4230501'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x361bb0e9b8a6f875518aa9aebbe974b1f4230501'
  min: 1
  says: The owner's transaction count at the block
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Signer.sol:67 and requiresSignature compare an ECDSA-recovered address with stored signingKey, with no 1271 selector; owner-only setSigningKey (line 47) rotates it, and the owner is a live EOA."
  claims: "8479b6568197cd5322e16ca5338a70813567c6474fb83e507e1da42edd351be1"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: state is 4 (FINISH), allowMint needs ALLOW; owner holds CROWD_ROLE for setState and owns setSigningKey; Signer.sol:67 ECDSA match, no 1271"
  claims: "8e68365b74bcf6473286db1c284a1cd383eb219d07569441de2dec2a16ef8ea1"
related: []
---

## What happens

HumanCrowdsale's allow-list sale is dormant: allowMint runs only in the ALLOW state and the sale is in FINISH. The owner, holding the role that sets the state, can reopen it; then mints need the stored signer's ECDSA signature and fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [allowMint](https://etherscan.io/address/0x48b9bf0aa0f952c5d3637e4c550efc194532a0be#code) runs only in the ALLOW state, then checks an ECDSA signature against the stored signer; restorable is a view that does the same test.
- [setState and setSigningKey](https://etherscan.io/address/0x48b9bf0aa0f952c5d3637e4c550efc194532a0be#code) reopen the sale (CROWD_ROLE) and replace the signer (owner).
- The state is FINISH; the owner [0x361b…0501](https://etherscan.io/address/0x361bb0e9b8a6f875518aa9aebbe974b1f4230501) holds CROWD_ROLE and has no code.

## Reviewer notes

### Mechanism

restorable (contracts/neymar/neymar712/Signer.sol, line 62) recovers a signer on line 67 and tests it on line 67 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigningKey (contracts/neymar/neymar712/Signer.sol, line 47) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Ruled out: The signature path is dormant: allowMint needs state ALLOW (1) and state() is 4 (FINISH); restorable is a view only. The owner (no code, 93 transactions) holds CROWD_ROLE and can call setState.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the finished sale state and how it reopens; migration notice and rating stand.
