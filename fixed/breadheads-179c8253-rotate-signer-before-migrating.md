---
id: breadheads-179c8253-rotate-signer-before-migrating
format: 2
title: 'BreadHeads: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale is off. If the owner turns it on, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x179c8253c80fc3163ac1eb3508b7619c517348ab'
  name: BreadHeads
  code: verified
  code_url: https://etherscan.io/address/0x179c8253c80fc3163ac1eb3508b7619c517348ab#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe1ff230788ff31c48c29cc0bf131415d0fb46e80'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x179c8253c80fc3163ac1eb3508b7619c517348ab'
  file: BreadHeads.sol
  line: 1257
  has: address signer = ecrecover(digest, _v, _r, _s);
  says: isValidAccessMessage recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x179c8253c80fc3163ac1eb3508b7619c517348ab'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x179c8253c80fc3163ac1eb3508b7619c517348ab'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x179c8253c80fc3163ac1eb3508b7619c517348ab'
  file: BreadHeads.sol
  line: 1258
  has: 'require(signer != address(0), ''ECDSA: invalid signature'');'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x179c8253c80fc3163ac1eb3508b7619c517348ab'
  file: BreadHeads.sol
  line: 1237
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x179c8253c80fc3163ac1eb3508b7619c517348ab'
  fn: signerAddress()(address)
  is: '0x14c12d3ceb75158dfdd0ae4350f24a788fa0c8c5'
  says: The signer it keeps in storage is 0x14c12d3ceb75158dfdd0ae4350f24a788fa0c8c5 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x14c12d3ceb75158dfdd0ae4350f24a788fa0c8c5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x179c8253c80fc3163ac1eb3508b7619c517348ab'
  file: 'BreadHeads.sol'
  line: 1288
  has: 'require(isPresaleActive, "PRESALE NOT ACTIVE");'
  says: presaleMint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x179c8253c80fc3163ac1eb3508b7619c517348ab'
  fn: 'isPresaleActive()(bool)'
  is: false
  says: At the block isPresaleActive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x179c8253c80fc3163ac1eb3508b7619c517348ab'
  file: 'BreadHeads.sol'
  lines:
  - 1385
  - 1386
  has: 'function setPreSaleState(bool _newState) public onlyOwner {'
  says: The owner can turn it on with setPreSaleState
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x179c8253c80fc3163ac1eb3508b7619c517348ab'
  fn: 'owner()(address)'
  is: '0xe1ff230788ff31c48c29cc0bf131415d0fb46e80'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isPresaleActive, \"PRESALE NOT ACTIVE\");') that fails at the block ( fn: 'isPresaleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setPreSaleState(bool _newState) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "298ddb197a084d0e82fdc3297b0d22e72777fbd8eecb8e0896f30925caaacd0d"
related: []
---

## What happens

BreadHeads checks the signer's ECDSA signature for presale mints, but the presale is off. The owner can turn it on; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0x179c8253c80fc3163ac1eb3508b7619c517348ab#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setPreSaleState](https://etherscan.io/address/0x179c8253c80fc3163ac1eb3508b7619c517348ab#code) change the signer and turn the presale on, which is off; only the owner can call them.
- The signer at the block is [0x14c1…c8c5](https://etherscan.io/address/0x14c12d3ceb75158dfdd0ae4350f24a788fa0c8c5), an account without code.

## Reviewer notes

### Mechanism

isValidAccessMessage (BreadHeads.sol, line 1250) recovers a signer on line 1257 and tests it on line 1258 against the signer it keeps in storage (signerAddress() returns 0x14c12d3ceb75158dfdd0ae4350f24a788fa0c8c5). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (BreadHeads.sol, line 1237) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPresaleActive() is false, so presaleMint, the signed entry, reverts at line 1288. The owner, an account without code that has sent transactions, can turn it on with setPreSaleState (line 1385); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
