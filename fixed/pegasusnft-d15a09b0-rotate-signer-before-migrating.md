---
id: pegasusnft-d15a09b0-rotate-signer-before-migrating
format: 2
title: 'PegasusNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Mints are off. If the owner starts a new mint batch, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd15a09b0679c45f3facd7bab22b676028dacff21'
  name: PegasusNFT
  code: verified
  code_url: https://etherscan.io/address/0xd15a09b0679c45f3facd7bab22b676028dacff21#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc4d363ad775a6bb175af5660b46ef2e3601e73ef'
value:
  usd: 1066
  basis: held
activity:
  txs_90d: 26
impact: liveness
action: Replace the signer with setVerifyAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd15a09b0679c45f3facd7bab22b676028dacff21'
  file: PegasusNFT.sol
  line: 1048
  has: if(getSignatory(hash,v,r,s) == verifyAddress){
  says: verifyMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd15a09b0679c45f3facd7bab22b676028dacff21'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd15a09b0679c45f3facd7bab22b676028dacff21'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xd15a09b0679c45f3facd7bab22b676028dacff21'
  file: PegasusNFT.sol
  line: 1071
  has: function setVerifyAddress
  says: setVerifyAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd15a09b0679c45f3facd7bab22b676028dacff21'
  fn: verifyAddress()(address)
  is: '0xc4d363ad775a6bb175af5660b46ef2e3601e73ef'
  says: The signer it keeps in storage is 0xc4d363ad775a6bb175af5660b46ef2e3601e73ef at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xc4d363ad775a6bb175af5660b46ef2e3601e73ef'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xd15a09b0679c45f3facd7bab22b676028dacff21'
  file: 'PegasusNFT.sol'
  line: 1064
  has: 'require(NFTLogic(logicAddress).isLegal(currentBatch,currentStartTime,msg.sender,mintCount),"fail.");'
  says: 'mint, the signed entry, reverts unless the logic contract calls the current batch legal'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xf81fb8c5ba6ef13d64e0984c01e967e6aa3e19e4'
  fn: 'isLegal(uint256,uint256,address,uint256)(bool)'
  args:
  - 2
  - 1666958375
  - '0x1111111111111111111111111111111111111111'
  - 1
  reverts_with: 'has ended'
  says: 'At the block the logic contract refuses batch 2, started at 1666958375 (currentBatch and currentStartTime), as ended'
  for:
  - what
  - evidence-2
  - notes
- id: guard-batch
  call: '0xd15a09b0679c45f3facd7bab22b676028dacff21'
  fn: 'currentBatch()(uint256)'
  is: 2
  says: 'At the block the current batch is 2'
  for:
  - what
  - notes
- id: guard-start
  call: '0xd15a09b0679c45f3facd7bab22b676028dacff21'
  fn: 'currentStartTime()(uint256)'
  is: 1666958375
  says: 'At the block the current batch started at 1666958375'
  for:
  - what
  - notes
- id: guard-logic
  call: '0xd15a09b0679c45f3facd7bab22b676028dacff21'
  fn: 'logicAddress()(address)'
  is: '0xf81fb8c5ba6ef13d64e0984c01e967e6aa3e19e4'
  says: 'The logic contract that judges each mint is 0xf81fb8c5ba6ef13d64e0984c01e967e6aa3e19e4'
  for:
  - what
  - notes
- id: guard-setter
  source: '0xd15a09b0679c45f3facd7bab22b676028dacff21'
  file: 'PegasusNFT.sol'
  line: 1075
  has: 'function setCurrentBatch(uint256 _currentBatch) public onlyOwner{'
  says: 'The owner can start a new batch with setCurrentBatch, which also resets currentStartTime'
  for:
  - what
  - evidence-2
  - notes
- id: guard-reopen
  call: '0xf81fb8c5ba6ef13d64e0984c01e967e6aa3e19e4'
  fn: 'isLegal(uint256,uint256,address,uint256)(bool)'
  args:
  - 2
  - 1794969479
  - '0x1111111111111111111111111111111111111111'
  - 1
  is: true
  says: 'A batch started at the block time is legal, so a new setCurrentBatch reopens mints'
  for:
  - what
  - justification
  - notes
- id: owner
  call: '0xd15a09b0679c45f3facd7bab22b676028dacff21'
  fn: 'owner()(address)'
  is: '0xc4d363ad775a6bb175af5660b46ef2e3601e73ef'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: owner-nonce
  nonce: '0xc4d363ad775a6bb175af5660b46ef2e3601e73ef'
  is: 146
  says: 'The owner has sent 146 transactions by the block'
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
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (PegasusNFT.sol:1056-1064) checks verifyAddress via ecrecover; batch 2 refused as ended, owner's setCurrentBatch (1075) resets start time and isLegal accepts it; setVerifyAddress rotates"
  claims: "02fa46721a829c922639326567edf41421d832a502ce7f9d0d3aa607cdfd0d3c"
related: []
---

## What happens

PegasusNFT checks the signer's ECDSA signature for mints, but the current mint batch has ended. The owner can start a new batch; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyMint](https://etherscan.io/address/0xd15a09b0679c45f3facd7bab22b676028dacff21#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifyAddress and setCurrentBatch](https://etherscan.io/address/0xd15a09b0679c45f3facd7bab22b676028dacff21#code) change the signer and start a new mint batch; mints are off, and only the owner can call them.
- The signer at the block is [0xc4d3…73ef](https://etherscan.io/address/0xc4d363ad775a6bb175af5660b46ef2e3601e73ef), an account without code.

## Reviewer notes

### Mechanism

verifyMint (PegasusNFT.sol, line 1039) recovers a signer on line 1048 and tests it on line 1048 against the signer it keeps in storage (verifyAddress() returns 0xc4d363ad775a6bb175af5660b46ef2e3601e73ef). Neither isValidSignature selector is in the code, so that account is never asked. setVerifyAddress (PegasusNFT.sol, line 1071) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentBatch() is 2, started at 1666958375, and the logic contract 0xf81f…19e4 (unverified) refuses that batch with "has ended", so mint, the signed entry, reverts at line 1064. The owner, an account without code that has sent transactions (nonce 146), can start a new batch with setCurrentBatch (line 1075), which resets currentStartTime; the logic contract accepts a batch started at the block time. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
