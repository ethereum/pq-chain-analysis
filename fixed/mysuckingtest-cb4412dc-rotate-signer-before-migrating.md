---
id: mysuckingtest-cb4412dc-rotate-signer-before-migrating
format: 2
title: 'MySuckingTest: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The signature check is off. If the owner moves the public start later, a signer with real code breaks whitelist mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb4412dc0b653107ff8fd9dcc27fe9b2fc4de564'
  name: MySuckingTest
  code: verified
  code_url: https://etherscan.io/address/0xcb4412dc0b653107ff8fd9dcc27fe9b2fc4de564#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa187355d1fd903d3cad3e815b665bb74b23deca0'
value:
  usd: 162
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setDeployerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcb4412dc0b653107ff8fd9dcc27fe9b2fc4de564'
  file: MySuckingTest.sol
  line: 1664
  has: address recoveredAddress = keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", hashedMessage)).reco
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcb4412dc0b653107ff8fd9dcc27fe9b2fc4de564'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcb4412dc0b653107ff8fd9dcc27fe9b2fc4de564'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xcb4412dc0b653107ff8fd9dcc27fe9b2fc4de564'
  file: MySuckingTest.sol
  line: 1665
  has: require(recoveredAddress == deployer, "Unauthorized signature");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xcb4412dc0b653107ff8fd9dcc27fe9b2fc4de564'
  file: MySuckingTest.sol
  line: 1546
  has: function setDeployerAddress
  says: setDeployerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xcb4412dc0b653107ff8fd9dcc27fe9b2fc4de564'
  fn: deployer()(address)
  is: '0xe1432944a2fe49451131803646518022a2aa21fc'
  says: The signer it keeps in storage is 0xe1432944a2fe49451131803646518022a2aa21fc at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xe1432944a2fe49451131803646518022a2aa21fc'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xcb4412dc0b653107ff8fd9dcc27fe9b2fc4de564'
  file: 'MySuckingTest.sol'
  line: 1657
  has: 'if (block.timestamp < timestampPublic) {'
  says: 'mint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xcb4412dc0b653107ff8fd9dcc27fe9b2fc4de564'
  fn: 'timestampPublic()(uint256)'
  is: 1658662800
  says: 'At the block timestampPublic() is 1658662800, in July 2022, so mint skips the whitelist signature check'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xcb4412dc0b653107ff8fd9dcc27fe9b2fc4de564'
  file: 'MySuckingTest.sol'
  lines:
  - 1604
  - 1605
  has: 'function setTimestampPublic(uint256 _timestampPublic) external onlyOwner {'
  says: 'The owner can move the public start later with setTimestampPublic'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xcb4412dc0b653107ff8fd9dcc27fe9b2fc4de564'
  fn: 'owner()(address)'
  is: '0xa187355d1fd903d3cad3e815b665bb74b23deca0'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if (block.timestamp < timestampPublic) {') that fails at the block ( fn: 'timestampPublic()(uint256)'  is: 1658662800 ); the owner, an account without code, can reopen it ('function setTimestampPublic(uint256 _timestampPublic) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "34b9b367e44ea4ec8453f19f8cf4a98837d452a755b35dff33262ffb7d980787"
related: []
---

## What happens

MySuckingTest checks the signer's ECDSA signature for whitelist mints, but the whitelist phase ended in July 2022. The owner can move the public start later; then a signer that takes real code breaks whitelist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0xcb4412dc0b653107ff8fd9dcc27fe9b2fc4de564#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setDeployerAddress and setTimestampPublic](https://etherscan.io/address/0xcb4412dc0b653107ff8fd9dcc27fe9b2fc4de564#code) change the signer and move the public start later; the whitelist phase ended in July 2022; only the owner can call them.
- The signer at the block is [0xe143…21fc](https://etherscan.io/address/0xe1432944a2fe49451131803646518022a2aa21fc), an account without code.

## Reviewer notes

### Mechanism

mint (MySuckingTest.sol, line 1647) recovers a signer on line 1664 and tests it on line 1665 against the signer it keeps in storage (deployer() returns 0xe1432944a2fe49451131803646518022a2aa21fc). Neither isValidSignature selector is in the code, so that account is never asked. setDeployerAddress (MySuckingTest.sol, line 1546) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: timestampPublic() is 1658662800, in July 2022, so mint, the signed entry, takes the public branch and skips the signature check at line 1657. The owner, an account without code that has sent transactions, can move the public start later with setTimestampPublic (line 1604); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
