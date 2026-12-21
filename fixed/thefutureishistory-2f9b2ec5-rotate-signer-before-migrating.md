---
id: thefutureishistory-2f9b2ec5-rotate-signer-before-migrating
format: 2
title: 'TheFutureIsHistory: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Signed mints are off. If an admin starts a presale stage, a signer with real code breaks them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  name: TheFutureIsHistory
  code: verified
  code_url: https://etherscan.io/address/0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2c1cdc45528608e6140a98eb9a0bd48152f074f7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  file: contracts/SignaturePresale.sol
  line: 24
  has: .recover(signature) == _signer,
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  file: contracts/TheFutureIsHistory.sol
  line: 238
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x93bd679ec2fca6ecfd8f0174b56c70fbaad3a53e'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  file: contracts/TheFutureIsHistory.sol
  line: 43
  has: 'require(_saleActive[stageId], "Sale not active");'
  says: redeem, the signed entry, carries onlyMintable, which reverts unless the stage's sale is active
  for:
  - what
  - justification
  - notes
- id: guard-condition-presale
  source: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  file: contracts/TheFutureIsHistory.sol
  line: 183
  has: 'require(_presaleActive[stageId], "Presale not active");'
  says: redeem also needs the stage to be a presale before it checks the signature
  for:
  - what
  - notes
- id: start-needs-created
  source: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  file: contracts/TheFutureIsHistory.sol
  line: 139
  has: 'require(_saleCreated[stageId], "Sale does not exist");'
  says: startSale only starts a stage that createSale made
  for:
  - what
  - notes
- id: created-emits
  source: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  file: contracts/TheFutureIsHistory.sol
  line: 119
  has: 'emit SaleCreated('
  says: createSale emits SaleCreated for every stage it makes
  for:
  - notes
- id: event-decl
  source: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  file: contracts/interfaces/ITheFutureIsHistory.sol
  line: 5
  has: 'event SaleCreated('
  says: SaleCreated(uint256,uint256,uint256,uint256,uint256,uint256[],uint256[],bool,bytes32), whose keccak is the logs topic below
  for:
  - notes
- id: deploy-before
  code: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  at: 16042933
  is: empty
  says: The address has no code one block before deployment
  for:
  - notes
- id: deploy-at
  code: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  at: 16042934
  is: contract
  says: The contract is deployed at block 16042934
  for:
  - notes
- id: stages-created
  logs: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  topic: '0x71ec04563b33a708d47c5e7604dc9d0ae36b1d84fad726e68c51a0e39de81d3e'
  from: 16042934
  count: 26
  says: SaleCreated was emitted 26 times from deployment to the block, for stages 1 to 26
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-1
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 1
  is: false
  says: At the block stage 1 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-2
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 2
  is: false
  says: At the block stage 2 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-3
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 3
  is: false
  says: At the block stage 3 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-4
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 4
  is: false
  says: At the block stage 4 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-5
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 5
  is: false
  says: At the block stage 5 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-6
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 6
  is: false
  says: At the block stage 6 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-7
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 7
  is: false
  says: At the block stage 7 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-8
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 8
  is: false
  says: At the block stage 8 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-9
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 9
  is: false
  says: At the block stage 9 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-10
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 10
  is: false
  says: At the block stage 10 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-11
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 11
  is: false
  says: At the block stage 11 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-12
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 12
  is: false
  says: At the block stage 12 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-13
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 13
  is: false
  says: At the block stage 13 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-14
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 14
  is: false
  says: At the block stage 14 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-15
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 15
  is: false
  says: At the block stage 15 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-16
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 16
  is: false
  says: At the block stage 16 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-17
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 17
  is: false
  says: At the block stage 17 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-18
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 18
  is: false
  says: At the block stage 18 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-19
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 19
  is: false
  says: At the block stage 19 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-20
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 20
  is: false
  says: At the block stage 20 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-21
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 21
  is: false
  says: At the block stage 21 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-22
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 22
  is: false
  says: At the block stage 22 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-23
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 23
  is: false
  says: At the block stage 23 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-24
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 24
  is: false
  says: At the block stage 24 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-25
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 25
  is: false
  says: At the block stage 25 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-26
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: saleActive(uint256)(bool)
  args:
  - 26
  is: false
  says: At the block stage 26 is not active
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  file: contracts/TheFutureIsHistory.sol
  lines:
  - 132
  - 134
  has: 'onlyRole(DEFAULT_ADMIN_ROLE)'
  says: An admin role holder can start a stage with startSale (or make a new one with createSale)
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: admin
  call: '0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2c1cdc45528608e6140a98eb9a0bd48152f074f7'
  is: true
  says: 0x2c1cdc45528608e6140a98eb9a0bd48152f074f7 holds DEFAULT_ADMIN_ROLE and can reopen it
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: admin-code
  code: '0x2c1cdc45528608e6140a98eb9a0bd48152f074f7'
  is: empty
  says: The admin is an account without code
  for:
  - what
  - notes
- id: admin-nonce
  nonce: '0x2c1cdc45528608e6140a98eb9a0bd48152f074f7'
  min: 1
  says: The admin has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: redeem needs saleActive (line 43), set only by startSale on a created stage (139, MultiStage 98); 26 SaleCreated, ids 1-26, all saleActive false; admin EOA (nonce 380) holds the role"
  claims: "0df010525eaf2ee2c54ef5cec626ee89195a58b9f368c5762c65891e114925e3"
related: []
---

## What happens

TheFutureIsHistory checks the signer's ECDSA signature for presale redeems, but no sale stage is active. An admin can start one; then a signer that takes real code breaks signed redeems. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and startSale](https://etherscan.io/address/0x2f9b2ec511d3c6765fa2a5de1b29033f15a6a0d5#code) change the signer and start a sale stage, none of which is active; only an admin role holder can call them.
- The address recovered in its latest signature check on record is [0x93bd…a53e](https://etherscan.io/address/0x93bd679ec2fca6ecfd8f0174b56c70fbaad3a53e), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (contracts/SignaturePresale.sol, line 13) recovers a signer on line 24 and tests it on line 24 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. _setSigner (contracts/SignaturePresale.sol, line 31) writes it, called by setSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: redeem needs saleActive and presaleActive for its stage (lines 43 and 183). startSale starts only a stage createSale made (line 139), and createSale emits SaleCreated (line 119); SaleCreated was emitted 26 times since deployment at block 16,042,934, for stages 1 to 26, and saleActive is false for each of them. The DEFAULT_ADMIN_ROLE holder 0x2c1c…74f7, an account without code that has sent transactions, can start a stage with startSale (line 132); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
