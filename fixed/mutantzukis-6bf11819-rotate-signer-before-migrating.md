---
id: mutantzukis-6bf11819-rotate-signer-before-migrating
format: 2
title: 'MutantZukis: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale has not started. If the owner starts it, a signer with real code breaks allowlist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6bf1181998221399ca08c1c9d13a7ca4e6a5fe9b'
  name: MutantZukis
  code: verified
  code_url: https://etherscan.io/address/0x6bf1181998221399ca08c1c9d13a7ca4e6a5fe9b#code
  copies: 1
  upgradeable: 'no'
  admin: '0xad548220223809d2bf120a0d4214eaf4d6527cc6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6bf1181998221399ca08c1c9d13a7ca4e6a5fe9b'
  file: contracts/MutantZukis.sol
  line: 127
  has: bool inAllowList = allowlisted && recoverSigner(keccak256(abi.encodePacked(msg.sender, freeMints)), signature)
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6bf1181998221399ca08c1c9d13a7ca4e6a5fe9b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6bf1181998221399ca08c1c9d13a7ca4e6a5fe9b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6bf1181998221399ca08c1c9d13a7ca4e6a5fe9b'
  file: contracts/MutantZukis.sol
  line: 67
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x13e5e8f04b825df3c36caf279be1df5a3bf8e823'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x6bf1181998221399ca08c1c9d13a7ca4e6a5fe9b'
  file: 'contracts/MutantZukis.sol'
  line: 125
  has: 'require(SALE_STATE > 0, "Sale not started");'
  says: 'mint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x6bf1181998221399ca08c1c9d13a7ca4e6a5fe9b'
  fn: 'SALE_STATE()(uint8)'
  is: 0
  says: 'At the block SALE_STATE() is 0, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x6bf1181998221399ca08c1c9d13a7ca4e6a5fe9b'
  file: 'contracts/MutantZukis.sol'
  lines:
  - 96
  - 97
  has: 'function setSaleState(uint8 state) external onlyOwner {'
  says: 'The owner can start it with setSaleState'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x6bf1181998221399ca08c1c9d13a7ca4e6a5fe9b'
  fn: 'owner()(address)'
  is: '0xad548220223809d2bf120a0d4214eaf4d6527cc6'
  says: 'The owner is an account without code that can reopen it'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(SALE_STATE > 0, \"Sale not started\");') that fails at the block ( fn: 'SALE_STATE()(uint8)'  is: 0 ); the owner, an account without code, can reopen it ('function setSaleState(uint8 state) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "de5220caff62165508184e8ba2fead9a71181d2760d5a70b77d86822d89606af"
related: []
---

## What happens

MutantZukis checks the signer's ECDSA signature for allowlist mints, but the sale has not started. The owner can start it; then a signer that takes real code breaks allowlist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x6bf1181998221399ca08c1c9d13a7ca4e6a5fe9b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setSaleState](https://etherscan.io/address/0x6bf1181998221399ca08c1c9d13a7ca4e6a5fe9b#code) change the signer and start the sale, which is off; only the owner can call them.
- The address recovered in its latest signature check on record is [0x13e5…e823](https://etherscan.io/address/0x13e5e8f04b825df3c36caf279be1df5a3bf8e823), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/MutantZukis.sol, line 120) recovers a signer on line 127 and tests it on line 127 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/MutantZukis.sol, line 67) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: SALE_STATE() is 0, so mint, the signed entry, reverts at line 125. The owner, an account without code that has sent transactions, can start it with setSaleState (line 96); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
