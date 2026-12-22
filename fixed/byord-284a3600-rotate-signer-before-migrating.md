---
id: byord-284a3600-rotate-signer-before-migrating
format: 2
title: 'Byord: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The honorary sale is off. If the owner turns it on, a signer with real code breaks honorary mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x284a36005a6724dd4a0f7d86c4771d17a56b9328'
  name: Byord
  code: verified
  code_url: https://etherscan.io/address/0x284a36005a6724dd4a0f7d86c4771d17a56b9328#code
  copies: 1
  upgradeable: 'no'
  admin: '0x226898680e38d21ceacd4385caa35bab11dbe308'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x284a36005a6724dd4a0f7d86c4771d17a56b9328'
  file: Byord.sol
  line: 2110
  has: return recoverSigner(ethSignedMessageHash, signature) == _signer;
  says: verifyQuant recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x284a36005a6724dd4a0f7d86c4771d17a56b9328'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x284a36005a6724dd4a0f7d86c4771d17a56b9328'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x284a36005a6724dd4a0f7d86c4771d17a56b9328'
  file: Byord.sol
  line: 2064
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x284a36005a6724dd4a0f7d86c4771d17a56b9328'
  fn: _signer()(address)
  is: '0x6412745280a56143716373035244432110357134'
  says: The signer it keeps in storage is 0x6412745280a56143716373035244432110357134 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x6412745280a56143716373035244432110357134'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x284a36005a6724dd4a0f7d86c4771d17a56b9328'
  file: 'Byord.sol'
  line: 1933
  has: 'require(honoraryListMintEnabled, ''The honoraries sale is not enabled!'');'
  says: honoraryMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x284a36005a6724dd4a0f7d86c4771d17a56b9328'
  fn: 'honoraryListMintEnabled()(bool)'
  is: false
  says: At the block honoraryListMintEnabled() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x284a36005a6724dd4a0f7d86c4771d17a56b9328'
  file: 'Byord.sol'
  lines:
  - 2048
  - 2049
  has: 'function setHonoraryListMintEnabled(bool _state) public onlyOwner {'
  says: The owner can turn it on with setHonoraryListMintEnabled
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x284a36005a6724dd4a0f7d86c4771d17a56b9328'
  fn: 'owner()(address)'
  is: '0x226898680e38d21ceacd4385caa35bab11dbe308'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(honoraryListMintEnabled, ''The honoraries sale is not enabled!'');') that fails at the block ( fn: 'honoraryListMintEnabled()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setHonoraryListMintEnabled(bool _state) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "dbb4c9222a20765bb8d2c31cbe5530f1ba7adc27ec03a356e3cbd333f98df334"
related: []
---

## What happens

Byord checks the signer's ECDSA signature for honorary mints, but the honorary sale is off. The owner can turn it on; then a signer that takes real code breaks honorary mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyQuant](https://etherscan.io/address/0x284a36005a6724dd4a0f7d86c4771d17a56b9328#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setHonoraryListMintEnabled](https://etherscan.io/address/0x284a36005a6724dd4a0f7d86c4771d17a56b9328#code) change the signer and turn the honorary sale on, which is off; only the owner can call them.
- The signer at the block is [0x6412…7134](https://etherscan.io/address/0x6412745280a56143716373035244432110357134), an account without code.

## Reviewer notes

### Mechanism

verifyQuant (Byord.sol, line 2102) recovers a signer on line 2110 and tests it on line 2110 against the signer it keeps in storage (_signer() returns 0x6412745280a56143716373035244432110357134). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Byord.sol, line 2064) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: honoraryListMintEnabled() is false, so honoraryMint, the signed entry, reverts at line 1933. The owner, an account without code that has sent transactions, can turn it on with setHonoraryListMintEnabled (line 2048); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
