---
id: uprisingairdropdistributor-86c4cf38-rotate-signer-before-migrating
format: 2
title: 'This contract: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Claims closed at a deadline that has passed. If the owner sets a new one, an authorizer with real code stops new claims.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86c4cf388e1ab8d329a7445b5f0ec8779bb53eec'
  name: UprisingAirdropDistributor
  code: verified
  code_url: https://etherscan.io/address/0x86c4cf388e1ab8d329a7445b5f0ec8779bb53eec#code
  copies: 2
  family: 8cd4a91a95782d188b26069119be0f22
  upgradeable: 'no'
  admin: '0x831fe7f19a30b675087d22c6f2aeb44c0c894694'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setAuthorizer so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x86c4cf388e1ab8d329a7445b5f0ec8779bb53eec'
  file: contracts/v2/UprisingAirdropDistributor.sol
  line: 68
  has: address signer = ECDSA.recover(digest, signature);
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x86c4cf388e1ab8d329a7445b5f0ec8779bb53eec'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x86c4cf388e1ab8d329a7445b5f0ec8779bb53eec'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x86c4cf388e1ab8d329a7445b5f0ec8779bb53eec'
  file: contracts/v2/UprisingAirdropDistributor.sol
  line: 69
  has: if (!authorizers[signer]) revert InvalidSignature();
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x86c4cf388e1ab8d329a7445b5f0ec8779bb53eec'
  file: contracts/v2/UprisingAirdropDistributor.sol
  line: 45
  has: function setAuthorizer
  says: setAuthorizer changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x86c4cf388e1ab8d329a7445b5f0ec8779bb53eec'
  file: 'contracts/interfaces/Distributor.sol'
  line: 93
  has: 'if (vestingConfig.initDeadline != 0 && vestingConfig.initDeadline < block.timestamp) revert DeadlinePassed();'
  says: 'initClaim reverts once a set deadline has passed, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: state-1
  call: '0x86c4cf388e1ab8d329a7445b5f0ec8779bb53eec'
  fn: 'vestingConfig()(uint32,uint32,uint32,uint128)'
  is:
  - '3000'
  - '1400'
  - '30'
  - '1735005900'
  says: 'The claim deadline is timestamp 1735005900, before the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: reopen-setter
  source: '0x86c4cf388e1ab8d329a7445b5f0ec8779bb53eec'
  file: 'contracts/interfaces/Distributor.sol'
  line: 75
  has: 'function setVestingConfig(uint32 initClaimPercent, uint32 intervalPercent, uint32 intervalDays, uint128 initDeadline) external onlyOwner {'
  says: 'The owner can set a new deadline (or none)'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: party
  call: '0x86c4cf388e1ab8d329a7445b5f0ec8779bb53eec'
  fn: 'owner()(address)'
  is: '0x831fe7f19a30b675087d22c6f2aeb44c0c894694'
  says: 'The owner can reopen the path and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: party-code
  code: '0x831fe7f19a30b675087d22c6f2aeb44c0c894694'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'The account is an EIP-7702 delegation, so its key still sends transactions'
  for:
  - evidence-3
  - notes
- id: party-nonce
  nonce: '0x831fe7f19a30b675087d22c6f2aeb44c0c894694'
  min: 127
  says: 'The account''s transaction count at the block'
  for:
  - notes
- id: deadline-rule
  source: '0x86c4cf388e1ab8d329a7445b5f0ec8779bb53eec'
  file: 'contracts/interfaces/Distributor.sol'
  line: 65
  has: 'if (deadline != 0 && deadline < block.timestamp) revert InvalidVestingConfig();'
  says: 'A new deadline may be zero or in the future'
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
  note: "tools/verify_card.py, another model, from --prepare: All checks hold: initClaim deadline 1735005900 passed (Distributor.sol:93); owner (7702-delegated, live key) can reset it via setVestingConfig and setAuthorizer"
  claims: "dfbb1ee81405ac26b811cf47844aae660a9ff9a5b5a0a3d84926807aa23f68ab"
related: []
---

## What happens

UprisingAirdropDistributor's initClaim is dormant: its claim deadline has passed. The owner can set a new one; then new claims need an authorizer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the authorizer first.

## Evidence

- [initClaim](https://etherscan.io/address/0x86c4cf388e1ab8d329a7445b5f0ec8779bb53eec#code) reverts once the claim deadline has passed, then checks an ECDSA signature against the stored authorizers.
- [setVestingConfig and setAuthorizer](https://etherscan.io/address/0x86c4cf388e1ab8d329a7445b5f0ec8779bb53eec#code) set a new deadline and replace the authorizer; only the owner can call them.
- The deadline is timestamp 1735005900, before the block; the owner is [0x831f…4694](https://etherscan.io/address/0x831fe7f19a30b675087d22c6f2aeb44c0c894694), an EIP-7702 delegated account.

## Reviewer notes

### Mechanism

verifySignature (contracts/v2/UprisingAirdropDistributor.sol, line 62) recovers a signer on line 68 and tests it on line 69 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizer (contracts/v2/UprisingAirdropDistributor.sol, line 45) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: vestingConfig.initDeadline is 1735005900, before the block, and initClaim (line 93) reverts past it. The owner, an EIP-7702 delegated account that has sent transactions, can set a new future or zero deadline with setVestingConfig (lines 75 and 65); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the claim deadline that has passed and the owner's setVestingConfig that reopens it; migration notice and rating stand.
