---
id: mutanty00tsapeclub-9ba1c42d-rotate-signer-before-migrating
format: 2
title: 'Mutanty00tsApeClub: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Holder claims are closed. If the owner opens them, a signer with real code breaks holder claims.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ba1c42dacd9d533d5f07bb417a8b56562657f2b'
  name: Mutanty00tsApeClub
  code: verified
  code_url: https://etherscan.io/address/0x9ba1c42dacd9d533d5f07bb417a8b56562657f2b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x57c0649731f79832c88e3939d248db95d2344dc3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerHolder before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9ba1c42dacd9d533d5f07bb417a8b56562657f2b'
  file: contracts/MutanBoredY00tsAC/Mutanty00tsApeClub.sol
  line: 167
  has: address _signer = messagehash.toEthSignedMessageHash().recover(_signature);
  says: isMessageValidHolder recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9ba1c42dacd9d533d5f07bb417a8b56562657f2b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9ba1c42dacd9d533d5f07bb417a8b56562657f2b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x9ba1c42dacd9d533d5f07bb417a8b56562657f2b'
  file: contracts/MutanBoredY00tsAC/Mutanty00tsApeClub.sol
  line: 168
  has: if (signerHolder == _signer) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x9ba1c42dacd9d533d5f07bb417a8b56562657f2b'
  file: contracts/MutanBoredY00tsAC/Mutanty00tsApeClub.sol
  line: 100
  has: function setSignerHolder
  says: setSignerHolder changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x9ba1c42dacd9d533d5f07bb417a8b56562657f2b'
  fn: signerHolder()(address)
  is: '0x8c36b5d72863643e469056a1e922e10e88bbb0a0'
  says: The signer it keeps in storage is 0x8c36b5d72863643e469056a1e922e10e88bbb0a0 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8c36b5d72863643e469056a1e922e10e88bbb0a0'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x9ba1c42dacd9d533d5f07bb417a8b56562657f2b'
  file: 'contracts/MutanBoredY00tsAC/Mutanty00tsApeClub.sol'
  line: 73
  has: 'require(MintingHolder, "MYAC Claim Holder Not Open Yet !");'
  says: 'y00tapeHolderClaim, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x9ba1c42dacd9d533d5f07bb417a8b56562657f2b'
  fn: 'MintingHolder()(bool)'
  is: false
  says: 'At the block MintingHolder() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x9ba1c42dacd9d533d5f07bb417a8b56562657f2b'
  file: 'contracts/MutanBoredY00tsAC/Mutanty00tsApeClub.sol'
  lines:
  - 117
  - 118
  has: 'function setHolderisMintingStart() external onlyOwner {'
  says: 'The owner can open them with setHolderisMintingStart'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x9ba1c42dacd9d533d5f07bb417a8b56562657f2b'
  fn: 'owner()(address)'
  is: '0x57c0649731f79832c88e3939d248db95d2344dc3'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isMessageValidHolder (line 167-168) compares an ECDSA recovery to stored signerHolder, no 1271; onlyOwner setSignerHolder (line 100) with a live EOA owner; signer 0x8c36\u2026b0a0 has no code."
  claims: "1906a1eec85779f16995dd5d21b1c8e36ffb6ce2dcffba3abf493107ecd150c6"
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(MintingHolder, \"MYAC Claim Holder Not Open Yet !\");') that fails at the block ( fn: 'MintingHolder()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setHolderisMintingStart() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "5bb6a6f5b86318a9e7c1ef65538099b46969dd59b0f6c276c3a98722b8f12c36"
related: []
---

## What happens

Mutanty00tsApeClub checks the signer's ECDSA signature for holder claims, but holder claims are closed. The owner can open them; then a signer that takes real code breaks holder claims. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isMessageValidHolder](https://etherscan.io/address/0x9ba1c42dacd9d533d5f07bb417a8b56562657f2b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerHolder and setHolderisMintingStart](https://etherscan.io/address/0x9ba1c42dacd9d533d5f07bb417a8b56562657f2b#code) change the signer and open holder claims, which are closed; only the owner can call them.
- The signer at the block is [0x8c36…b0a0](https://etherscan.io/address/0x8c36b5d72863643e469056a1e922e10e88bbb0a0), an account without code.

## Reviewer notes

### Mechanism

isMessageValidHolder (contracts/MutanBoredY00tsAC/Mutanty00tsApeClub.sol, line 164) recovers a signer on line 167 and tests it on line 168 against the signer it keeps in storage (signerHolder() returns 0x8c36b5d72863643e469056a1e922e10e88bbb0a0). Neither isValidSignature selector is in the code, so that account is never asked. setSignerHolder (contracts/MutanBoredY00tsAC/Mutanty00tsApeClub.sol, line 100) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: MintingHolder() is false, so y00tapeHolderClaim, the signed entry, reverts at line 73. The owner, an account without code that has sent transactions, can open them with setHolderisMintingStart (line 117); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
