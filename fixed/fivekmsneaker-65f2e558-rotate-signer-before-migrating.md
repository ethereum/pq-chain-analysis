---
id: fivekmsneaker-65f2e558-rotate-signer-before-migrating
format: 2
title: 'FiveKMSneaker: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65f2e558ce981a15541571be8188524ad75cad8a'
  name: FiveKMSneaker
  code: verified
  code_url: https://etherscan.io/address/0x65f2e558ce981a15541571be8188524ad75cad8a#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4cca9b32174d7f554d79801713d4f1c9bcde4f9f'
value:
  usd: 8229
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x65f2e558ce981a15541571be8188524ad75cad8a'
  file: contracts/FiveKMSneaker.sol
  line: 169
  has: return (_recover(hash, sig) == _signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x65f2e558ce981a15541571be8188524ad75cad8a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x65f2e558ce981a15541571be8188524ad75cad8a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x65f2e558ce981a15541571be8188524ad75cad8a'
  file: contracts/FiveKMSneaker.sol
  line: 143
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xf6d7c1f002f7f1a15df08180c3490a61f59aa73c'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x65f2e558ce981a15541571be8188524ad75cad8a'
  file: 'FiveKMSneaker.sol'
  line: 52
  has: 'require(status == Status.PreSale, "5KM: Presale is not active.");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x65f2e558ce981a15541571be8188524ad75cad8a'
  fn: 'status()(uint8)'
  is: 2
  says: 'status at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x65f2e558ce981a15541571be8188524ad75cad8a'
  file: 'FiveKMSneaker.sol'
  lines: [138, 139]
  has: 'function setStatus(Status _status) external onlyOwner { status = _status;'
  says: 'the owner can set the state it needs with setStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x65f2e558ce981a15541571be8188524ad75cad8a'
  fn: 'owner()(address)'
  is: '0x4cca9b32174d7f554d79801713d4f1c9bcde4f9f'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (status() read; FiveKMSneaker.sol:52); the owner can reopen it with setStatus (line 138); recovery against the signer, no 1271 selector."
  claims: "250e2650655c8fcee3d75f49aa01d75418907b637938c266b49a7eab1041d694"
related: []
---

## What happens

FiveKMSneaker's presaleMint checks the stored signer's ECDSA signature and is shut at the block: status is not in the state presaleMint needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [_verify](https://etherscan.io/address/0x65f2e558ce981a15541571be8188524ad75cad8a#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setStatus](https://etherscan.io/address/0x65f2e558ce981a15541571be8188524ad75cad8a#code) change the signer and reopen presaleMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xf6d7…a73c](https://etherscan.io/address/0xf6d7c1f002f7f1a15df08180c3490a61f59aa73c), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/FiveKMSneaker.sol, line 164) recovers a signer on line 169 and tests it on line 169 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/FiveKMSneaker.sol, line 143) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() is 2 at the block, so presaleMint reverts (line 52). The owner, an account without code that has sent transactions, can set the state it needs with setStatus (line 138); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
