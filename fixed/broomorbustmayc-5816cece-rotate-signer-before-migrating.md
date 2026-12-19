---
id: broomorbustmayc-5816cece-rotate-signer-before-migrating
format: 2
title: 'BroomOrBustMAYC: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale window has ended. If the owner sets new sale times, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5816cece947a9147255faa943a917cd3792bd404'
  name: BroomOrBustMAYC
  code: verified
  code_url: https://etherscan.io/address/0x5816cece947a9147255faa943a917cd3792bd404#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa8cddc2dc479b460eaed6468c73c820a3f89f2d3'
value:
  usd: 54
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with configure before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5816cece947a9147255faa943a917cd3792bd404'
  file: contracts/BroomOrBustMAYC.sol
  line: 76
  has: require(signature.length > 0 && recoverSignerAddress(msg.sender, signature) == authorizedSigner, "tx sender
    is
  says: presale recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5816cece947a9147255faa943a917cd3792bd404'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5816cece947a9147255faa943a917cd3792bd404'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5816cece947a9147255faa943a917cd3792bd404'
  file: contracts/BroomOrBustMAYC.sol
  line: 40
  has: function configure
  says: configure changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5816cece947a9147255faa943a917cd3792bd404'
  fn: authorizedSigner()(address)
  is: '0x24f8954f8cfd6f0690d750450540abf6fe1ee403'
  says: The signer it keeps in storage is 0x24f8954f8cfd6f0690d750450540abf6fe1ee403 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x24f8954f8cfd6f0690d750450540abf6fe1ee403'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x5816cece947a9147255faa943a917cd3792bd404'
  file: '/contracts/BroomOrBustMAYC.sol'
  line: 75
  has: 'require(block.timestamp >= presaleStartTimestamp && block.timestamp < publicSaleStartTimestamp, "Presale minting is not available");'
  says: presale, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x5816cece947a9147255faa943a917cd3792bd404'
  fn: 'publicSaleStartTimestamp()(uint256)'
  is: 1662062400
  says: At the block publicSaleStartTimestamp() is 1662062400, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x5816cece947a9147255faa943a917cd3792bd404'
  file: '/contracts/BroomOrBustMAYC.sol'
  lines:
  - 40
  - 55
  has: 'function configure('
  says: The owner can set new sale times with configure
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x5816cece947a9147255faa943a917cd3792bd404'
  fn: 'owner()(address)'
  is: '0xa8cddc2dc479b460eaed6468c73c820a3f89f2d3'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(block.timestamp >= presaleStartTimestamp && block.timestamp < publicSaleSt) that fails at the block ( fn: 'publicSaleStartTimestamp()(uint256)'  is: 1662062400 ); the owner, an account without code, can reopen it ('function configure('). Every claim is backed by a check that passed on the node."
  claims: "566739dd3b22c81d529bb05abfe6b2b71fe411fb83d4f7db2184e9700e313c22"
related: []
---

## What happens

BroomOrBustMAYC checks the signer's ECDSA signature for presale mints, but the presale window ended in September 2022. The owner can set new sale times; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [presale](https://etherscan.io/address/0x5816cece947a9147255faa943a917cd3792bd404#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [configure](https://etherscan.io/address/0x5816cece947a9147255faa943a917cd3792bd404#code) changes the signer and the sale times; the presale window has ended; only the owner can call it.
- The signer at the block is [0x24f8…e403](https://etherscan.io/address/0x24f8954f8cfd6f0690d750450540abf6fe1ee403), an account without code.

## Reviewer notes

### Mechanism

presale (contracts/BroomOrBustMAYC.sol, line 74) recovers a signer on line 76 and tests it on line 76 against the signer it keeps in storage (authorizedSigner() returns 0x24f8954f8cfd6f0690d750450540abf6fe1ee403). Neither isValidSignature selector is in the code, so that account is never asked. configure (contracts/BroomOrBustMAYC.sol, line 40) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicSaleStartTimestamp() is 1662062400, a time in September 2022, so presale, the signed entry, reverts at line 75. The owner, an account without code that has sent transactions, can set new sale times with configure (line 40); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
