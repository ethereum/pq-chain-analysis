---
id: chilltuna-0735a296-rotate-signer-before-migrating
format: 2
title: 'ChillTuna: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The public mint is off. If the owner turns it on, a signer with real code breaks public mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0735a2961eb2b18b28daa72b593dfbaa7f9d1929'
  name: ChillTuna
  code: verified
  code_url: https://etherscan.io/address/0xb80ed4068e4e208a31e088ce66bc89ec85b602c9#code
  proxy_of: '0xb80ed4068e4e208a31e088ce66bc89ec85b602c9'
  copies: 3
  family: 9dee1740e9733aaf452107ff34b6f20b
  upgradeable: 'yes'
  admin: '0x0da48e97958a785b5d8972beef5fe7d7b180ebcd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 28
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb80ed4068e4e208a31e088ce66bc89ec85b602c9'
  file: contracts/ChillTuna.sol
  line: 206
  has: .recover(signature) == signerAddress;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb80ed4068e4e208a31e088ce66bc89ec85b602c9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb80ed4068e4e208a31e088ce66bc89ec85b602c9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb80ed4068e4e208a31e088ce66bc89ec85b602c9'
  file: contracts/ChillTuna.sol
  line: 199
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-condition
  source: '0xb80ed4068e4e208a31e088ce66bc89ec85b602c9'
  file: 'contracts/ChillTuna.sol'
  line: 84
  has: 'require(isMintLive.pub, "Mint not live");'
  says: mint, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x0735a2961eb2b18b28daa72b593dfbaa7f9d1929'
  fn: 'isMintLive()(bool,bool,bool,bool)'
  is:
  - false
  - true
  - true
  - false
  says: At the block the pub field of isMintLive() is false, so the public mint reverts
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xb80ed4068e4e208a31e088ce66bc89ec85b602c9'
  file: 'contracts/ChillTuna.sol'
  lines:
  - 167
  - 168
  has: 'function setIsMintLive(IsMintLive memory _isMintLive) external onlyOwner {'
  says: The owner can turn it on with setIsMintLive
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x0735a2961eb2b18b28daa72b593dfbaa7f9d1929'
  fn: 'owner()(address)'
  is: '0xe7d6d90e79a3f4009f82444a2e7fb739c3be31b2'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
- id: proxy-admin
  storage: '0x0735a2961eb2b18b28daa72b593dfbaa7f9d1929'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000da48e97958a785b5d8972beef5fe7d7b180ebcd'
  says: the EIP-1967 admin slot names the ProxyAdmin that can upgrade the code
  for: [notes]
- id: proxy-admin-owner
  call: '0x0da48e97958a785b5d8972beef5fe7d7b180ebcd'
  fn: owner()(address)
  is: '0xe7d6d90e79a3f4009f82444a2e7fb739c3be31b2'
  says: the ProxyAdmin's owner is the same live account that owns the contract
  for: [notes]
- id: proxy-admin-owner-live
  nonce: '0xe7d6d90e79a3f4009f82444a2e7fb739c3be31b2'
  is: 27
  says: the ProxyAdmin's owner has sent transactions, so it can act
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isMintLive.pub, \"Mint not live\");') that fails at the block ( fn: 'isMintLive()(bool,bool,bool,bool)'  is: ); the owner, an account without code, can reopen it ('function setIsMintLive(IsMintLive memory _isMintLive) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "0d20c9df395e62e4adcd1693d97f027a4efd64313df615412cf70e62a22b38ac"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The dormancy and owner-setter claims hold; the notes now add the live ProxyAdmin upgrade path, read from the EIP-1967 admin slot and owner()."
  claims: "c90ef4691b8ead757557c0959ef52b5fd3d3c2e3b5f3a3e6b1bb6687fa15e0b8"
related: []
---

## What happens

ChillTuna checks the signer's ECDSA signature for public mints, but the public mint is off. The owner can turn it on; then a signer that takes real code breaks public mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verify](https://etherscan.io/address/0xb80ed4068e4e208a31e088ce66bc89ec85b602c9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignerAddress and setIsMintLive](https://etherscan.io/address/0xb80ed4068e4e208a31e088ce66bc89ec85b602c9#code) change the signer and turn the public mint on, which is off; only the owner can call them.

## Reviewer notes

### Mechanism

_verify (contracts/ChillTuna.sol, line 203) recovers a signer on line 206 and tests it on line 206 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/ChillTuna.sol, line 199) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the pub field of isMintLive() is false, so mint, the only entry that checks a signature (line 94), reverts at line 84; the OG and whitelist mints use Merkle proofs. The owner, an account without code that has sent transactions, can turn it on with setIsMintLive (line 167); the path is not closed for good.
- Also open through the proxy: the EIP-1967 admin slot names ProxyAdmin 0x0da48e97958a785b5d8972beef5fe7d7b180ebcd, and its owner() is 0xe7d6d90e79a3f4009f82444a2e7fb739c3be31b2, the same account without code that owns the contract (nonce 27 at the block). An upgrade of the implementation can also reopen or replace the path, so the reopening above is not the only one.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-09: the removal batch's second reader found the live ProxyAdmin; the checks and notes now state the upgrade path beside the owner's setters, and the card stays (dropped from removal pull request #685).
