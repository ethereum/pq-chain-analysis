---
id: madebyape-955aa18c-rotate-signer-before-migrating
format: 2
title: 'MadeByApe: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The sale is finished. If the owner sets the stage back, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x955aa18c13791ccddcb6c8845d47ab8874b11dd7'
  name: MadeByApe
  code: verified
  code_url: https://etherscan.io/address/0x955aa18c13791ccddcb6c8845d47ab8874b11dd7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf15d6d83f49302c9666a8d41b3096d7c6384dd8a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 14
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x955aa18c13791ccddcb6c8845d47ab8874b11dd7'
  file: contracts/MadeByApe.sol
  line: 166
  has: return (_recover(hash, token) == _signer);
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x955aa18c13791ccddcb6c8845d47ab8874b11dd7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x955aa18c13791ccddcb6c8845d47ab8874b11dd7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x955aa18c13791ccddcb6c8845d47ab8874b11dd7'
  file: contracts/MadeByApe.sol
  line: 191
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xf5c46da4800df14936dfd176c6506e5df8d49bd6'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x955aa18c13791ccddcb6c8845d47ab8874b11dd7'
  file: 'contracts/MadeByApe.sol'
  line: 133
  has: 'require(status == Status.PreSale, ''Presale is not active'');'
  says: 'presaleMint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x955aa18c13791ccddcb6c8845d47ab8874b11dd7'
  fn: 'status()(uint8)'
  is: 3
  says: 'At the block status() is 3, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x955aa18c13791ccddcb6c8845d47ab8874b11dd7'
  file: 'contracts/MadeByApe.sol'
  lines:
  - 186
  - 187
  has: 'function setStatus(Status _status) external onlyOwner {'
  says: 'The owner can set the stage back with setStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x955aa18c13791ccddcb6c8845d47ab8874b11dd7'
  fn: 'owner()(address)'
  is: '0xf15d6d83f49302c9666a8d41b3096d7c6384dd8a'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(status == Status.PreSale, ''Presale is not active'');') that fails at the block ( fn: 'status()(uint8)'  is: 3 ); the owner, an account without code, can reopen it ('function setStatus(Status _status) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "d962b63a05d764caf27b4835ac903b7504503166d58712c9fa364c66f77c5a96"
related: []
---

## What happens

MadeByApe checks the signer's ECDSA signature for presale mints, but the sale is finished. The owner can set the stage back; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0x955aa18c13791ccddcb6c8845d47ab8874b11dd7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setStatus](https://etherscan.io/address/0x955aa18c13791ccddcb6c8845d47ab8874b11dd7#code) change the signer and set the presale stage, which is finished; only the owner can call them.
- The address recovered in its latest signature check on record is [0xf5c4…9bd6](https://etherscan.io/address/0xf5c46da4800df14936dfd176c6506e5df8d49bd6), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/MadeByApe.sol, line 165) recovers a signer on line 166 and tests it on line 166 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/MadeByApe.sol, line 191) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: status() is 3, Finished, so presaleMint, the signed entry, reverts at line 133. The owner, an account without code that has sent transactions, can set the stage back with setStatus (line 186); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
