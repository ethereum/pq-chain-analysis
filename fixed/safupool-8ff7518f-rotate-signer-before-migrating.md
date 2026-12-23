---
id: safupool-8ff7518f-rotate-signer-before-migrating
format: 2
title: 'SAFUPool: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner unpauses it, a signer with real code breaks stakeETH.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ff7518ff9352f4a81d6914e8a08a47085042896'
  name: SAFUPool
  code: verified
  code_url: https://etherscan.io/address/0x8ff7518ff9352f4a81d6914e8a08a47085042896#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setOracle before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8ff7518ff9352f4a81d6914e8a08a47085042896'
  file: contracts/SAFUPoolV7.sol
  line: 299
  has: require(ECDSA.recover(ethHash, sig) == oracle, "invalid oracle sig");
  says: stakeETH recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8ff7518ff9352f4a81d6914e8a08a47085042896'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8ff7518ff9352f4a81d6914e8a08a47085042896'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x8ff7518ff9352f4a81d6914e8a08a47085042896'
  file: contracts/SAFUPoolV7.sol
  line: 936
  has: function setOracle
  says: setOracle changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8ff7518ff9352f4a81d6914e8a08a47085042896'
  fn: oracle()(address)
  is: '0x5a648f7037f32817996fc12d660425b5b9b1bdfb'
  says: The signer it keeps in storage is 0x5a648f7037f32817996fc12d660425b5b9b1bdfb at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x5a648f7037f32817996fc12d660425b5b9b1bdfb'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x8ff7518ff9352f4a81d6914e8a08a47085042896'
  file: contracts/SAFUPoolV7.sol
  line: 274
  has: ') external payable nonReentrant whenNotPaused {'
  says: 'stakeETH reverts while the contract is paused'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x8ff7518ff9352f4a81d6914e8a08a47085042896'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: stakeETH is shut'
  for: [what, evidence-2, justification, notes]
- id: shut-setter
  source: '0x8ff7518ff9352f4a81d6914e8a08a47085042896'
  file: contracts/SAFUPoolV7.sol
  line: 971
  has: 'function unpause() external onlyOwner { _unpause(); }'
  says: 'the owner can unpause it with unpause'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x8ff7518ff9352f4a81d6914e8a08a47085042896'
  fn: 'owner()(address)'
  is: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
  says: 'the owner is 0x1b91087ccd57aa0116201419971af5a01c04ef35 at the block'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
  is: empty
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-owner-nonce
  nonce: '0x1b91087ccd57aa0116201419971af5a01c04ef35'
  min: 1
  says: 'the owner has sent transactions'
  for: [what, notes]
- id: shut-no-renounce
  source: '0x8ff7518ff9352f4a81d6914e8a08a47085042896'
  file: contracts/SAFUPoolV7.sol
  lines: [956, 957]
  has: 'revert("SAFU: renounce disabled");'
  says: 'renounceOwnership reverts: the owner cannot be set to zero'
  for: [what, notes]
- id: shut-pool-room
  call: '0x8ff7518ff9352f4a81d6914e8a08a47085042896'
  fn: 'totalStaked()(uint256)'
  is: 0
  says: 'nothing is staked at the block: the 60 ETH pool caps leave room for a stake'
  for: [what, notes]
- id: shut-pool-cap
  call: '0x8ff7518ff9352f4a81d6914e8a08a47085042896'
  fn: 'maxPoolSize()(uint256)'
  is: 60000000000000000000
  says: 'maxPoolSize is 60 ETH at the block'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: stakeETH line 299 accepts only ECDSA.recover == oracle with no 1271 path; onlyOwner setOracle (line 936) replaces it; oracle() is 0x5a64\u2026bdfb, which has no code."
  claims: "19f71ee83ef3a54f4c20f2b44fd79c451a46c5b4c18d2a2f469298f2ff06636a"
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: stakeETH recovers only the stored oracle (line 299), setOracle rotates it; paused, but the live owner (no code, nonce 38, renounce disabled) can unpause (line 971) with 60 ETH caps empty"
  claims: "c859a6f5f40b68cdd1c00fac27dc68b8ab6158971637ea800e70476d2a6c625e"
related: []
---

## What happens

SAFUPool's stakeETH checks the stored signer's ECDSA signature, and at the block stakeETH is shut: the contract is paused. The owner can unpause it; then a signer that takes real code breaks stakeETH. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [stakeETH](https://etherscan.io/address/0x8ff7518ff9352f4a81d6914e8a08a47085042896#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setOracle](https://etherscan.io/address/0x8ff7518ff9352f4a81d6914e8a08a47085042896#code) changes the signer; only the owner can call it. The contract is paused at the block; the owner can reopen stakeETH with [unpause](https://etherscan.io/address/0x8ff7518ff9352f4a81d6914e8a08a47085042896#code).
- The signer at the block is [0x5a64…bdfb](https://etherscan.io/address/0x5a648f7037f32817996fc12d660425b5b9b1bdfb), an account without code.

## Reviewer notes

### Mechanism

stakeETH (contracts/SAFUPoolV7.sol, line 267) recovers a signer on line 299 and tests it on line 299 against the signer it keeps in storage (oracle() returns 0x5a648f7037f32817996fc12d660425b5b9b1bdfb). Neither isValidSignature selector is in the code, so that account is never asked. setOracle (contracts/SAFUPoolV7.sol, line 936) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is true at the block, so stakeETH reverts (whenNotPaused, line 274). The owner, an account without code that has sent transactions, can unpause it with unpause (line 971). renounceOwnership reverts (line 957) and totalStaked is 0 under both 60 ETH caps; the path is not closed for good. No signature recovery by this address is on record.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#513) states the shut signed path and how it reopens; migration notice and rating stand.
