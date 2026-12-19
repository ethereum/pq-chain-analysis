---
id: mutantpudgyfridgeclub-d4f1f526-rotate-signer-before-migrating
format: 2
title: 'MutantPudgyFridgeClub: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner unpauses it, a signer with real code breaks presale mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd4f1f526de31361b8f46911629360763c4cd3fde'
  name: MutantPudgyFridgeClub
  code: verified
  code_url: https://etherscan.io/address/0xd4f1f526de31361b8f46911629360763c4cd3fde#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcbef3b349ee5df64e4c99c8e5b876f10aa46a9a2'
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
  source: '0xd4f1f526de31361b8f46911629360763c4cd3fde'
  file: contracts/MutantPudgyFridgeClub.sol
  line: 77
  has: return messageHash.recover(_signature) == _signer;
  says: isWhitelisted recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd4f1f526de31361b8f46911629360763c4cd3fde'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd4f1f526de31361b8f46911629360763c4cd3fde'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd4f1f526de31361b8f46911629360763c4cd3fde'
  file: contracts/MutantPudgyFridgeClub.sol
  line: 187
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xd4f1f526de31361b8f46911629360763c4cd3fde'
  file: 'contracts/MutantPudgyFridgeClub.sol'
  line: 86
  has: 'function presaleMint(uint _amount, bytes memory _signature) external payable isSecure(_amount) whenNotPaused {'
  says: 'presaleMint runs only while the contract is not paused'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xd4f1f526de31361b8f46911629360763c4cd3fde'
  fn: 'paused()(bool)'
  is: true
  says: 'the contract is paused at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xd4f1f526de31361b8f46911629360763c4cd3fde'
  file: 'contracts/MutantPudgyFridgeClub.sol'
  lines: [199, 200]
  has: 'function unpause() external onlyOwner { _unpause();'
  says: 'the owner can unpause it'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xd4f1f526de31361b8f46911629360763c4cd3fde'
  fn: 'owner()(address)'
  is: '0xcbef3b349ee5df64e4c99c8e5b876f10aa46a9a2'
  says: 'the owner can call the setter'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0xcbef3b349ee5df64e4c99c8e5b876f10aa46a9a2'
  is: empty
  says: 'the owner is an account without code'
  for: [notes]
- id: shut-owner-nonce
  nonce: '0xcbef3b349ee5df64e4c99c8e5b876f10aa46a9a2'
  min: 1
  says: 'the owner has sent transactions'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isWhitelisted (line 77) checks an ECDSA-recovered signer against the stored _signer with no 1271 selector; the live EOA owner can replace it with setSigner (line 187)."
  claims: "198a5947c7c355f1479d69b544b24e8c0615008b57cd0879cf20361bc5013b6f"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint (line 86) is whenNotPaused and paused() is true; unpause (line 199) is onlyOwner and the owner is a codeless account with nonce 33"
  claims: "dfb25371146415b1181bf93363cf85dbdbf862837728c511f856c9b106cb6d37"
related: []
---

## What happens

MutantPudgyFridgeClub's presaleMint checks the stored signer's ECDSA signature and is shut at the block: the contract is paused. If the owner unpauses it, a signer with real code breaks presale mints; EIP-7702 delegations still work.

## Evidence

- [isWhitelisted](https://etherscan.io/address/0xd4f1f526de31361b8f46911629360763c4cd3fde#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and unpause](https://etherscan.io/address/0xd4f1f526de31361b8f46911629360763c4cd3fde#code) change the signer and reopen presaleMint, which is shut at the block.

## Reviewer notes

### Mechanism

isWhitelisted (contracts/MutantPudgyFridgeClub.sol, line 74) recovers a signer on line 77 and tests it on line 77 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/MutantPudgyFridgeClub.sol, line 187) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true, so presaleMint (line 86, whenNotPaused) reverts. The owner, an account without code that has sent transactions, can call unpause (line 199); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#589) states the shut signed path and how it reopens; migration notice and rating stand.
