---
id: multid-8933dc7c-rotate-signer-before-migrating
format: 2
title: 'MultiD: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Presale is shut: the sale stage is inactive. The owner can set it; then a signer with real code breaks presale mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8933dc7c1b5eebc9bcb5f071e5621232126563b2'
  name: MultiD
  code: verified
  code_url: https://etherscan.io/address/0x8933dc7c1b5eebc9bcb5f071e5621232126563b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3243b8cc65484937c0a6adef15a9b74396c2c679'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8933dc7c1b5eebc9bcb5f071e5621232126563b2'
  file: contracts/MultiD.sol
  line: 120
  has: return ECDSA.recover(digest, signature) == signer;
  says: _isVerifiedSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8933dc7c1b5eebc9bcb5f071e5621232126563b2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8933dc7c1b5eebc9bcb5f071e5621232126563b2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8933dc7c1b5eebc9bcb5f071e5621232126563b2'
  file: contracts/MultiD.sol
  line: 61
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x584b74355bc22bb4969a4be588c6f2e380405f67'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - notes
  - justification
  - what
- id: stage-condition
  source: '0x8933dc7c1b5eebc9bcb5f071e5621232126563b2'
  file: contracts/MultiD.sol
  line: 141
  has: require(_stage == saleStage, "Current type of sale is not active");
  says: preSaleMint reverts unless the stage is PRESALE
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: stage-now
  call: '0x8933dc7c1b5eebc9bcb5f071e5621232126563b2'
  fn: saleStage()(uint8)
  is: 0
  says: the stage is 0 (INACTIVE) at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: stage-setter
  source: '0x8933dc7c1b5eebc9bcb5f071e5621232126563b2'
  file: contracts/MultiD.sol
  lines:
  - 39
  - 40
  has: function setSaleStage(SaleStage _newStage) external onlyOwnerOrDev { saleStage = _newStage;
  says: the owner or the developer can set the stage
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: presale-minted
  call: '0x8933dc7c1b5eebc9bcb5f071e5621232126563b2'
  fn: minted(uint8)(uint256)
  args:
  - 3
  is: 72
  says: 72 presale mints, below the presale supply
  for:
  - notes
- id: presale-supply
  call: '0x8933dc7c1b5eebc9bcb5f071e5621232126563b2'
  fn: supply(uint8)(uint256)
  args:
  - 3
  is: 1234
  says: the presale supply is 1,234
  for:
  - notes
- id: owner
  call: '0x8933dc7c1b5eebc9bcb5f071e5621232126563b2'
  fn: owner()(address)
  is: '0x3243b8cc65484937c0a6adef15a9b74396c2c679'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x3243b8cc65484937c0a6adef15a9b74396c2c679'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x3243b8cc65484937c0a6adef15a9b74396c2c679'
  min: 1
  says: the owner's account has sent transactions, so it can set the stage
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Source lines 39-40, 61, 120, 141 settle every claim; stage 0 at the block with a live code-less owner; stored replaceable signer fits PQ-17"
  claims: "a63c2dd2f13d05fbc8880db1e3a5a03e4b642789a2ed76a3b92116d8afc6039e"
related: []
---

## What happens

MultiD checks the stored signer's ECDSA signature for presale mints, but preSaleMint is shut at the block: the sale stage is inactive. The owner or the developer can set the presale stage; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work.

## Evidence

- [preSaleMint](https://etherscan.io/address/0x8933dc7c1b5eebc9bcb5f071e5621232126563b2#code) requires the presale stage, then recovers the signature with ECDSA against the stored signer.
- [setSaleStage and setSigner](https://etherscan.io/address/0x8933dc7c1b5eebc9bcb5f071e5621232126563b2#code) set the stage and replace the signer; the owner and the developer can call them.
- The stage is 0 (inactive) at the block; the owner is [0x3243…c679](https://etherscan.io/address/0x3243b8cc65484937c0a6adef15a9b74396c2c679), an account without code.

## Reviewer notes

### Mechanism

_isVerifiedSignature (contracts/MultiD.sol, line 109) recovers a signer on line 120 and tests it on line 120 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/MultiD.sol, line 61) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: preSaleMint requires saleStage == PRESALE (validateMint, line 141), and saleStage() is 0 (INACTIVE) at the block. The owner, an account without code that has sent transactions, or the developer can set it with setSaleStage (line 39); presale mints are 72 of 1,234. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#508) states the inactive sale stage and the owner's way to set it; migration notice and rating stand.
