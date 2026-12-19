---
id: taikafwb-133a5b56-rotate-signer-before-migrating
format: 2
title: 'TaikaFWB: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Mints are sold out. If the owner reopens the raffle, a signer with real code breaks raffle mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  name: TaikaFWB
  code: verified
  code_url: https://etherscan.io/address/0x133a5b56017a9c8e0c02019ce985c449d71ddce6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd0bdd3a8676bab89cafce1708e7dce8566cd13c7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setAuthorizerSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  file: contracts/TaikaFWB.sol
  line: 468
  has: if (getSigner(signature) != authorizerSigner) {
  says: mintRaffle recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  file: contracts/TaikaFWB.sol
  line: 311
  has: function setAuthorizerSigner
  says: setAuthorizerSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  fn: authorizerSigner()(address)
  is: '0x1c22eb3c39d631bdb4d6ec6f1390003e57de093d'
  says: The signer it keeps in storage is 0x1c22eb3c39d631bdb4d6ec6f1390003e57de093d at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x1c22eb3c39d631bdb4d6ec6f1390003e57de093d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  file: contracts/TaikaFWB.sol
  line: 139
  has: if (numberOfMintedTokens >= cumulativeAllocationMap[targetState]) {
  says: isSaleValid, on every mint, reverts once the minted count reaches the stage's cumulative allocation
  for:
  - what
  - justification
  - notes
- id: guard-condition-stage
  source: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  file: contracts/TaikaFWB.sol
  line: 135
  has: if (msg.sender != owner() && saleState != targetState) {
  says: isSaleValid reverts a mint whose stage is not the current sale state
  for:
  - notes
- id: guard-state
  call: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  fn: numberOfMintedTokens()(uint256)
  is: 400
  says: At the block 400 tokens are minted
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-cap
  call: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  fn: cumulativeAllocationMap(uint8)(uint256)
  args:
  - 3
  is: 400
  says: The public stage's cumulative allocation is 400, so every stage is sold out
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-raffle
  call: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  fn: cumulativeAllocationMap(uint8)(uint256)
  args:
  - 1
  is: 63
  says: The raffle stage's allocation is 63, below the 400 minted
  for:
  - notes
- id: guard-state-stage
  call: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  fn: saleState()(uint8)
  is: 3
  says: The sale state is 3, PUBLIC, not the raffle
  for:
  - notes
- id: guard-setter
  source: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  file: contracts/TaikaFWB.sol
  lines:
  - 233
  - 235
  has: function setMintAllocationRaffle(uint256 newRaffleAllocation) public onlyOwner
  says: The owner can raise the raffle allocation with setMintAllocationRaffle
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter-stage
  source: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  file: contracts/TaikaFWB.sol
  line: 217
  has: function unlockSaleToRaffle() public onlyOwner {
  says: The owner can reopen the raffle stage with unlockSaleToRaffle
  for:
  - what
  - notes
- id: guard-setter-lock
  source: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  file: contracts/TaikaFWB.sol
  line: 213
  has: function lockSale() public onlyOwner {
  says: The owner can lock the sale, the state in which setMintAllocationRaffle may run
  for:
  - notes
- id: guard-setter-window
  source: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  file: contracts/TaikaFWB.sol
  line: 240
  has: if (saleState == SaleState.ALLOWLIST || saleState == SaleState.PUBLIC) {
  says: setMintAllocationRaffle reverts while the sale is in the allowlist or public stage
  for:
  - notes
- id: owner
  call: '0x133a5b56017a9c8e0c02019ce985c449d71ddce6'
  fn: owner()(address)
  is: '0xd0bdd3a8676bab89cafce1708e7dce8566cd13c7'
  says: The owner can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xd0bdd3a8676bab89cafce1708e7dce8566cd13c7'
  is: empty
  says: The owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xd0bdd3a8676bab89cafce1708e7dce8566cd13c7'
  min: 173
  says: The owner has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: isSaleValid (line 139) reverts with 400 minted vs cumulative caps 63/400; the live owner EOA can lockSale, setMintAllocationRaffle above 400 and unlockSaleToRaffle (lines 213-243)"
  claims: "3d11b010f0c276d62b37024c0a648af1fdd52cd2ed55456b6fd9bcb7d2a79d85"
related: []
---

## What happens

TaikaFWB checks the signer's ECDSA signature for raffle mints, but all 400 tokens are minted. The owner can raise the allocation and reopen the raffle; then a signer that takes real code breaks raffle mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintRaffle](https://etherscan.io/address/0x133a5b56017a9c8e0c02019ce985c449d71ddce6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setAuthorizerSigner and setMintAllocationRaffle](https://etherscan.io/address/0x133a5b56017a9c8e0c02019ce985c449d71ddce6#code) change the signer and raise the sold-out allocation; only the owner can call them.
- The signer at the block is [0x1c22…093d](https://etherscan.io/address/0x1c22eb3c39d631bdb4d6ec6f1390003e57de093d), an account without code.

## Reviewer notes

### Mechanism

mintRaffle (contracts/TaikaFWB.sol, line 462) recovers a signer on line 468 and tests it on line 468 against the signer it keeps in storage (authorizerSigner() returns 0x1c22eb3c39d631bdb4d6ec6f1390003e57de093d). Neither isValidSignature selector is in the code, so that account is never asked. setAuthorizerSigner (contracts/TaikaFWB.sol, line 311) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: numberOfMintedTokens() is 400, the public stage's cumulative allocation, and the raffle's is 63, so isSaleValid reverts every mint at line 139 before the signature; saleState() is 3, PUBLIC, so a raffle mint also fails line 135. The owner, an account without code that has sent transactions, can lockSale (line 213), raise the raffle allocation with setMintAllocationRaffle (line 233; it refuses the allowlist and public stages, line 240) and reopen the raffle with unlockSaleToRaffle (line 217); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
