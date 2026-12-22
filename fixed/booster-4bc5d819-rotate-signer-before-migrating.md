---
id: booster-4bc5d819-rotate-signer-before-migrating
format: 2
title: 'Booster: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Bonded token paused and no PION minter role. If its owner reopens both, a signer with real code breaks boost.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8'
  name: Booster
  code: verified
  code_url: https://etherscan.io/address/0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x45b5a5a7d305ade28ffbc3dffe72a2d3dde642d9'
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
  source: '0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8'
  file: contracts/Booster.sol
  line: 81
  has: address recoveredSigner = messageHash.recover(signature);
  says: boost recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8'
  file: contracts/Booster.sol
  line: 82
  has: require(recoveredSigner == signer, "Invalid signature.");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8'
  file: contracts/Booster.sol
  line: 187
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8'
  fn: signer()(address)
  is: '0xf28badc5cbce790ff10eb9567fd9f2223c473c21'
  says: The signer it keeps in storage is 0xf28badc5cbce790ff10eb9567fd9f2223c473c21 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf28badc5cbce790ff10eb9567fd9f2223c473c21'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: boost-bonded-call
  source: '0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8'
  file: contracts/Booster.sol
  line: 118
  has: bondedToken.addBoostedBalance(nftId, amounts[0]+muonAmount);
  says: A signed boost adds to the bonded token's boosted balance after the signature check
  for:
  - what
  - evidence-1
  - notes
- id: boost-mint-call
  source: '0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8'
  file: contracts/Booster.sol
  line: 120
  has: muonToken.mint(address(this), amounts[0]);
  says: A signed boost then mints PION to the Booster
  for:
  - what
  - evidence-1
  - notes
- id: bonded-token
  call: '0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8'
  fn: bondedToken()(address)
  is: '0x3eb5c60ec8b1d90321f280ade4697cd31c3ee47e'
  says: The Booster's bonded token is 0x3eb5…e47e
  for:
  - evidence-3
  - notes
- id: muon-token
  call: '0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8'
  fn: muonToken()(address)
  is: '0xf81df93ab37d5b1396139f294418b2741143b280'
  says: The Booster's PION token is 0xf81d…b280
  for:
  - evidence-3
  - notes
- id: bonded-paused
  call: '0x3eb5c60ec8b1d90321f280ade4697cd31c3ee47e'
  fn: paused()(bool)
  is: true
  says: The bonded token is paused at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: bonded-reverts
  call: '0x3eb5c60ec8b1d90321f280ade4697cd31c3ee47e'
  fn: addBoostedBalance(uint256,uint256)()
  args:
  - 1
  - 1
  from: '0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8'
  reverts_with: 'Pausable: paused'
  says: The Booster's call to add a boosted balance reverts while the bonded token is paused
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: minter-role
  call: '0xf81df93ab37d5b1396139f294418b2741143b280'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8'
  is: false
  says: The Booster does not hold PION's minter role at the block
  for:
  - notes
  - what
  - evidence-3
  - justification
- id: mint-reverts
  call: '0xf81df93ab37d5b1396139f294418b2741143b280'
  fn: mint(address,uint256)()
  args:
  - '0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8'
  - 1
  from: '0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8'
  reverts_with: 'AccessControl: account 0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8 is missing role 0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  says: The Booster's PION mint reverts for lack of the minter role
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: pion-admin
  call: '0xf81df93ab37d5b1396139f294418b2741143b280'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x45b5a5a7d305ade28ffbc3dffe72a2d3dde642d9'
  is: true
  says: The Booster's owner is PION's role admin and can grant the minter role
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: bonded-owner
  call: '0x3eb5c60ec8b1d90321f280ade4697cd31c3ee47e'
  fn: owner()(address)
  is: '0x45b5a5a7d305ade28ffbc3dffe72a2d3dde642d9'
  says: The Booster's owner also owns the bonded token
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: bonded-unpause
  call: '0x3eb5c60ec8b1d90321f280ade4697cd31c3ee47e'
  data: '0x3f4ba83a'
  from: '0x45b5a5a7d305ade28ffbc3dffe72a2d3dde642d9'
  is: '0x'
  says: The bonded token's owner can unpause it at the block
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: owner-code
  code: '0x45b5a5a7d305ade28ffbc3dffe72a2d3dde642d9'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-2
  - notes
- id: owner-live
  nonce: '0x45b5a5a7d305ade28ffbc3dffe72a2d3dde642d9'
  is: 122
  says: The owner has sent 122 transactions, so it can act
  for:
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: boost compares the ECDSA-recovered address with the stored signer (Booster.sol:81-82); the code has no 1271 path; the owner can call setSigner (line 187); the signer 0xf28b\u20263c21 has no code."
  claims: "cc0ae7d62bb842159cdf16180cc5ba6471cd182f001921016538794953d3aa05"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: boost recovers against stored signer (Booster.sol), no 1271; bonded token paused and PION minter role missing, both reopenable by the live EOA owner; setSigner rotates"
  claims: "d79e8df26a96583ee2e501027e23870bfca4628fb2834f0691f6a89eb4b5866d"
related: []
---

## What happens

Booster accepts a boost only with an ECDSA signature of its stored signer, but boost reverts: its bonded token is paused and it lacks the PION minter role. Its owner can reopen both; then a signer with real code breaks boost. EIP-7702 delegations still work. setSigner changes the signer.

## Evidence

- [boost](https://etherscan.io/address/0x4bc5d819715e7242a6a58a4903bc5a83cf66f9d8#code) recovers the signature with ECDSA against the stored signer, then adds to the bonded token's boosted balance and mints PION.
- The owner [0x45b5…42d9](https://etherscan.io/address/0x45b5a5a7d305ade28ffbc3dffe72a2d3dde642d9), an account without code that has sent transactions, can unpause the bonded token and grant the role; setSigner changes the signer.
- At the block the [bonded token](https://etherscan.io/address/0x3eb5c60ec8b1d90321f280ade4697cd31c3ee47e) is paused and the Booster lacks [PION](https://etherscan.io/address/0xf81df93ab37d5b1396139f294418b2741143b280)'s minter role, so boost reverts.

## Reviewer notes

### Mechanism

boost (contracts/Booster.sol, line 64) recovers a signer on line 81 and tests it on line 82 against the signer it keeps in storage (signer() returns 0xf28badc5cbce790ff10eb9567fd9f2223c473c21). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Booster.sol, line 187) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: after the signature check boost calls bondedToken.addBoostedBalance (contracts/Booster.sol:118), which reverts 'Pausable: paused' (bonded token 0x3eb5c60ec8b1d90321f280ade4697cd31c3ee47e paused at the block), and then muonToken.mint (line 120), which reverts because the Booster lacks PION (0xf81df93ab37d5b1396139f294418b2741143b280) MINTER_ROLE. createAndBoost calls boost. The owner 0x45b5a5a7d305ade28ffbc3dffe72a2d3dde642d9, an account without code with nonce 122, owns the bonded token (its unpause simulates from the owner) and holds PION's DEFAULT_ADMIN_ROLE, so it can reopen both. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states its bonded token is paused and it lacks the PION minter role, and how its owner reopens both; migration notice and rating stand.
