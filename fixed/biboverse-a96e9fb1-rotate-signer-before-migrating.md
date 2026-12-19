---
id: biboverse-a96e9fb1-rotate-signer-before-migrating
format: 2
title: 'BIBOVERSE: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist sale is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  name: BIBOVERSE
  code: verified
  code_url: https://etherscan.io/address/0xa96e9fb137bce3f04c80295448cc0761e403001b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x07a4cda9115827b2823fb6186b2c6c05152f3bc5'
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
  source: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  file: contracts/BIBOVERSE .sol
  line: 96
  has: address recoveredAddr = ECDSA.recover(_hashTypedDataV4(keccak256(abi.encode(keccak256("NFT(address addressForC
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  file: contracts/BIBOVERSE .sol
  line: 98
  has: return signer == recoveredAddr;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  file: contracts/BIBOVERSE .sol
  line: 231
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  fn: signer()(address)
  is: '0x4fa955eda10a162c714756485ba0f38ee2af01ce'
  says: The signer it keeps in storage is 0x4fa955eda10a162c714756485ba0f38ee2af01ce at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x4fa955eda10a162c714756485ba0f38ee2af01ce'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  file: 'BIBOVERSE .sol'
  line: 104
  has: 'require(haswhitelistStarted == true, "WHITELIST_NOT_ACTIVE");'
  says: 'mintWhitelist reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  fn: 'haswhitelistStarted()(bool)'
  is: false
  says: 'haswhitelistStarted at the block: mintWhitelist is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  file: 'BIBOVERSE .sol'
  lines: [201, 210]
  has: 'function setSaleSwitch('
  says: 'the owner can turn it on with setSaleSwitch'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xa96e9fb137bce3f04c80295448cc0761e403001b'
  fn: 'owner()(address)'
  is: '0x07a4cda9115827b2823fb6186b2c6c05152f3bc5'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (line 96-98) checks ECDSA.recover against the stored signer with no 1271 path; the owner-only setSigner (line 231) can replace it; the signer and the owner are EOAs"
  claims: "2b0b6a0e21e764b7f582ecece7f79887c5a09415da3dcdf9e27bcc99e63f7667"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist is shut at the block (haswhitelistStarted() read; BIBOVERSE .sol:104); the owner can reopen it with setSaleSwitch (line 201); recovery against the signer, no 1271 selector."
  claims: "c21a89647d11e90505f99c35fa9701cd311322bdea6bf351720c59bd7a3a8f43"
related: []
---

## What happens

BIBOVERSE's mintWhitelist checks the stored signer's ECDSA signature, and at the block mintWhitelist is shut: the whitelist sale is off. The owner can turn it on; then a signer that takes real code breaks mintWhitelist. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verify](https://etherscan.io/address/0xa96e9fb137bce3f04c80295448cc0761e403001b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setSaleSwitch](https://etherscan.io/address/0xa96e9fb137bce3f04c80295448cc0761e403001b#code) change the signer and reopen mintWhitelist, which is shut at the block.
- The signer at the block is [0x4fa9…01ce](https://etherscan.io/address/0x4fa955eda10a162c714756485ba0f38ee2af01ce), an account without code.

## Reviewer notes

### Mechanism

verify (contracts/BIBOVERSE .sol, line 95) recovers a signer on line 96 and tests it on line 98 against the signer it keeps in storage (signer() returns 0x4fa955eda10a162c714756485ba0f38ee2af01ce). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/BIBOVERSE .sol, line 231) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: haswhitelistStarted() is false, so mintWhitelist reverts at line 104. The owner, an account without code that has sent transactions, can turn it on with setSaleSwitch (line 201); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
