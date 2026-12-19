---
id: celephais-e41c7e05-rotate-signer-before-migrating
format: 2
title: 'Celephais: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The Drowsy sale is over. If the owner restarts it, a signer with real code breaks Drowsy mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe41c7e05838f180938ad08643d7a2fe0a9e5f4e4'
  name: Celephais
  code: verified
  code_url: https://etherscan.io/address/0xe41c7e05838f180938ad08643d7a2fe0a9e5f4e4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb7f3aefb9ebb90cb95d3c4e9c7ecb5c48d5d4384'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe41c7e05838f180938ad08643d7a2fe0a9e5f4e4'
  file: contracts/Celephais.sol
  line: 70
  has: address _signer = hash.toEthSignedMessageHash().recover(signature);
  says: drowsyEthMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe41c7e05838f180938ad08643d7a2fe0a9e5f4e4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe41c7e05838f180938ad08643d7a2fe0a9e5f4e4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe41c7e05838f180938ad08643d7a2fe0a9e5f4e4'
  file: contracts/Celephais.sol
  line: 71
  has: if(signer != _signer) revert NotWhitelisted();
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe41c7e05838f180938ad08643d7a2fe0a9e5f4e4'
  file: contracts/Celephais.sol
  line: 127
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x592dacdb2a90683da40096501f2ff1e82b00b9c7'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xe41c7e05838f180938ad08643d7a2fe0a9e5f4e4'
  file: 'contracts/Celephais.sol'
  line: 67
  has: 'if(saleStatus != SaleStatus.DROWSY) revert SaleNotActive();'
  says: drowsyEthMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xe41c7e05838f180938ad08643d7a2fe0a9e5f4e4'
  fn: 'saleStatus()(uint8)'
  is: 2
  says: At the block saleStatus() is 2, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xe41c7e05838f180938ad08643d7a2fe0a9e5f4e4'
  file: 'contracts/Celephais.sol'
  lines:
  - 118
  - 119
  has: 'function startDrowsyMint() external onlyOwner {'
  says: The owner can restart it with startDrowsyMint
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xe41c7e05838f180938ad08643d7a2fe0a9e5f4e4'
  fn: 'owner()(address)'
  is: '0xb7f3aefb9ebb90cb95d3c4e9c7ecb5c48d5d4384'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if(saleStatus != SaleStatus.DROWSY) revert SaleNotActive();') that fails at the block ( fn: 'saleStatus()(uint8)'  is: 2 ); the owner, an account without code, can reopen it ('function startDrowsyMint() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "a4cffe6dab74631fbee69e64a0859f4a4bacba8b4ef5425108caafc9add36892"
related: []
---

## What happens

Celephais checks the signer's ECDSA signature for Drowsy mints, but the Drowsy sale is over. The owner can restart it; then a signer that takes real code breaks Drowsy mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [drowsyEthMint](https://etherscan.io/address/0xe41c7e05838f180938ad08643d7a2fe0a9e5f4e4#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and startDrowsyMint](https://etherscan.io/address/0xe41c7e05838f180938ad08643d7a2fe0a9e5f4e4#code) change the signer and restart the Drowsy sale, which is over; only the owner can call them.
- The address recovered in its latest signature check on record is [0x592d…b9c7](https://etherscan.io/address/0x592dacdb2a90683da40096501f2ff1e82b00b9c7), an account without code.

## Reviewer notes

### Mechanism

drowsyEthMint (contracts/Celephais.sol, line 65) recovers a signer on line 70 and tests it on line 71 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Celephais.sol, line 127) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStatus() is 2, PUBLIC, so drowsyEthMint, the signed entry, reverts at line 67. The owner, an account without code that has sent transactions, can restart it with startDrowsyMint (line 118); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
