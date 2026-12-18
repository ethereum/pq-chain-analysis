---
id: staking-31b83444-rotate-signer-before-migrating
format: 2
title: 'Staking: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract holds no reward tokens at the block. If the owner funds it, a signer with real code breaks claimReward.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31b83444125363cea3abcd25e87f5206d5e074bc'
  name: Staking
  code: verified
  code_url: https://etherscan.io/address/0x31b83444125363cea3abcd25e87f5206d5e074bc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x091bd5f28c2fbb17a64d255cf31b3e318cd26381'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with transferOwnership before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x31b83444125363cea3abcd25e87f5206d5e074bc'
  file: contracts/Staking.sol
  line: 107
  has: address signer = ECDSA.recover(messageHash, signature);
  says: claimReward recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x31b83444125363cea3abcd25e87f5206d5e074bc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x31b83444125363cea3abcd25e87f5206d5e074bc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x31b83444125363cea3abcd25e87f5206d5e074bc'
  file: contracts/Staking.sol
  line: 108
  has: require(signer == owner(), "Invalid signature");
  says: the recovered address must be its owner
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x31b83444125363cea3abcd25e87f5206d5e074bc'
  fn: transferOwnership(address)
  says: the code has transferOwnership
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x31b83444125363cea3abcd25e87f5206d5e074bc'
  fn: owner()(address)
  is: '0x091bd5f28c2fbb17a64d255cf31b3e318cd26381'
  says: Its owner is 0x091bd5f28c2fbb17a64d255cf31b3e318cd26381 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x091bd5f28c2fbb17a64d255cf31b3e318cd26381'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x31b83444125363cea3abcd25e87f5206d5e074bc'
  file: 'contracts/Staking.sol'
  line: 112
  has: 'require(_stakingToken.transfer(msg.sender, amount), "Transfer failed");'
  says: 'claimReward pays the reward from the contract''s own staking-token balance and reverts unless that transfer succeeds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x0e7375c46a0552520ce6c976dc268ae1b341f45f'
  fn: 'balanceOf(address)(uint256)'
  args: ['0x31b83444125363cea3abcd25e87f5206d5e074bc']
  is: 0
  says: 'the contract holds no staking tokens at the block: claimReward, which needs an amount above zero, is shut'
  for: [what, justification, evidence-3, notes]
- id: shut-transfer
  call: '0x0e7375c46a0552520ce6c976dc268ae1b341f45f'
  fn: 'transfer(address,uint256)(bool)'
  args: ['0x0000000000000000000000000000000000001234', 1]
  from: '0x31b83444125363cea3abcd25e87f5206d5e074bc'
  reverts_with: '0xe450d38c'
  says: 'a transfer of one unit from the contract reverts with ERC20InsufficientBalance at the block'
  for: [what, justification, notes]
- id: shut-setter
  source: '0x31b83444125363cea3abcd25e87f5206d5e074bc'
  file: 'contracts/Staking.sol'
  lines: [96, 97]
  has: 'function addReward(uint256 amount) external onlyOwner { require(_stakingToken.transferFrom(msg.sender, address(this), amount), "Transfer failed");'
  says: 'the owner can fund rewards with addReward'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x31b83444125363cea3abcd25e87f5206d5e074bc'
  fn: 'owner()(address)'
  is: '0x091bd5f28c2fbb17a64d255cf31b3e318cd26381'
  says: 'the owner, an account without code (signer-code), can call addReward'
  for: [what, evidence-3, notes]
- id: shut-owner-nonce
  nonce: '0x091bd5f28c2fbb17a64d255cf31b3e318cd26381'
  min: 43
  says: 'the owner has sent transactions'
  for: [what, notes]
- id: shut-owner-funds
  call: '0x0e7375c46a0552520ce6c976dc268ae1b341f45f'
  fn: 'balanceOf(address)(uint256)'
  args: ['0x091bd5f28c2fbb17a64d255cf31b3e318cd26381']
  is: 144356659448418655486837404
  says: 'the owner holds staking tokens it could add with addReward'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimReward recovers with ECDSA (Staking.sol:107) and requires owner() (line 108); no 1271 selector; Ownable transferOwnership replaces it; owner 0x091b\u20266381 has no code."
  claims: "d4a016513466fd7232aadacc3a9f1f39f745b1ad0bbc5b3cbdc170131ac7bbad"
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimReward requires recovery == owner() (Staking.sol:108); owner 0x091b\u20266381 is codeless with nonce 43 and holds the token, so addReward can reopen it; _stakingToken() is 0x0e73\u2026 at the block"
  claims: "76ea3cb4e6d77a759f33095559e4cb4b69f3c5119fcd8ce843cb80306034339d"
related: []
---

## What happens

Staking's claimReward checks its owner's ECDSA signature, and at the block claimReward is shut: the contract holds no reward tokens. The owner can fund it with addReward; then an owner account with real code breaks claimReward. EIP-7702 delegations still work. The owner can be replaced first.

## Evidence

- [claimReward](https://etherscan.io/address/0x31b83444125363cea3abcd25e87f5206d5e074bc#code) recovers the signature with ECDSA and accepts only its owner; the code never asks that account.
- [transferOwnership](https://etherscan.io/address/0x31b83444125363cea3abcd25e87f5206d5e074bc#code) changes the signer; only the owner can call it.
- The signer at the block is [0x091b…6381](https://etherscan.io/address/0x091bd5f28c2fbb17a64d255cf31b3e318cd26381), an account without code. The contract holds no reward tokens; the owner can fund it with [addReward](https://etherscan.io/address/0x31b83444125363cea3abcd25e87f5206d5e074bc#code).

## Reviewer notes

### Mechanism

claimReward (contracts/Staking.sol, line 101) recovers a signer on line 107 and tests it on line 108 against its owner (owner() returns 0x091bd5f28c2fbb17a64d255cf31b3e318cd26381). Neither isValidSignature selector is in the code, so that account is never asked. transferOwnership is in the code. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the contract's staking-token balance is 0 at the block, so claimReward, which needs an amount above zero, reverts at its transfer (line 112). The owner, an account without code that has sent transactions and holds staking tokens, can fund it with addReward (line 96); the path is not closed for good. Nothing else on the path can stop it for good: there is no pause, and the owner is not zero.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#515) states the shut signed path and how it reopens; migration notice and rating stand.
