---
id: shadowstakingv3-7f364003-rotate-signer-before-migrating
format: 2
title: 'ShadowStakingV3: replace a signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Harvest pays nothing now. If the token's owner lets it mint, a signer with real code breaks paid harvests.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7f364003609004e83e96412a9d6f9794a91a5377'
  name: ShadowStakingV3
  code: verified
  code_url: https://etherscan.io/address/0x7f364003609004e83e96412a9d6f9794a91a5377#code
  copies: 1
  upgradeable: 'no'
  admin: '0x98920747575985df2db6227e39ed032013a8c467'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before a signer's account moves to real code, use setTrustedSigner so that another key can sign in its place.
evidence_level: source
checks:
- id: recover
  source: '0x7f364003609004e83e96412a9d6f9794a91a5377'
  file: browser/ALWN.sol
  line: 790
  has: address signedBy = _msgForSign.recover(_signature);
  says: harvest recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7f364003609004e83e96412a9d6f9794a91a5377'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7f364003609004e83e96412a9d6f9794a91a5377'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x7f364003609004e83e96412a9d6f9794a91a5377'
  file: browser/ALWN.sol
  line: 791
  has: require(trustedSigner[signedBy] == true, "Signature check failed!");
  says: the recovered address must be an address on the signer list it keeps
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7f364003609004e83e96412a9d6f9794a91a5377'
  file: browser/ALWN.sol
  line: 678
  has: function setTrustedSigner
  says: setTrustedSigner changes who may sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reward-mint
  source: '0x7f364003609004e83e96412a9d6f9794a91a5377'
  file: browser/ALWN.sol
  line: 806
  has: milk.mint(msg.sender, _amount);
  says: harvest pays a reward only by asking its token contract to mint it
  for:
  - what
  - justification
  - notes
- id: reward-token
  call: '0x7f364003609004e83e96412a9d6f9794a91a5377'
  fn: milk()(address)
  is: '0x80c8c3dcfb854f9542567c8dac3f44d709ebc1de'
  says: The reward token is 0x80c8c3dcfb854f9542567c8dac3f44d709ebc1de
  for:
  - what
  - notes
- id: guard-condition
  source: '0x80c8c3dcfb854f9542567c8dac3f44d709ebc1de'
  file: MilkyWayToken.sol
  line: 789
  has: require(governanceContracts[msg.sender]);
  says: The token's mint, which harvest calls to pay, reverts unless the caller is on its governance list
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x80c8c3dcfb854f9542567c8dac3f44d709ebc1de'
  fn: governanceContracts(address)(bool)
  args:
  - '0x7f364003609004e83e96412a9d6f9794a91a5377'
  is: false
  says: At the block ShadowStakingV3 is not on the token's governance list, so a paying harvest reverts
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x80c8c3dcfb854f9542567c8dac3f44d709ebc1de'
  file: MilkyWayToken.sol
  line: 794
  has: function addAddressToGovernanceContract(address addr) onlyOwner public returns(bool success) {
  says: The token's owner can add ShadowStakingV3 to the list with addAddressToGovernanceContract
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x80c8c3dcfb854f9542567c8dac3f44d709ebc1de'
  fn: owner()(address)
  is: '0xdedb5f78dabf7541c3367080695eb51458cd5317'
  says: The token's owner, who can reopen it, is 0xdedb5f78dabf7541c3367080695eb51458cd5317
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xdedb5f78dabf7541c3367080695eb51458cd5317'
  is: empty
  says: The token's owner is an account without code
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0xdedb5f78dabf7541c3367080695eb51458cd5317'
  min: 140
  says: The token's owner has sent 140 transactions
  for:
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: harvest recovers with ECDSA (ALWN.sol:790) and requires trustedSigner (791), no 1271 selector; onlyOwner setTrustedSigner (678) rotates and owner is a live EOA (nonce 232)."
  claims: "028e45acc50e7f956d35e8a714b9b128b6a4b36354390a0b0dbf0197010594fb"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: harvest recovers at ALWN.sol:790-791 and pays only via milk.mint (806, amount>0); mint needs governanceContracts (MilkyWayToken:789), false at the block; token owner can add it (794)"
  claims: "52b6c7b82b9f0425aeeef5c9c17852cc53046f3d1609654a8d9420183eb608f6"
related: []
---

## What happens

ShadowStakingV3 checks a listed signer's ECDSA signature for harvest, but harvest pays nothing: its reward token does not let it mint. The token's owner can allow it; then a signer that takes real code breaks paid harvests. EIP-7702 delegations still work. setTrustedSigner changes who may sign.

## Evidence

- [harvest](https://etherscan.io/address/0x7f364003609004e83e96412a9d6f9794a91a5377#code) recovers the signature with ECDSA and accepts only an address on the signer list it keeps; the code never asks that account.
- [setTrustedSigner](https://etherscan.io/address/0x7f364003609004e83e96412a9d6f9794a91a5377#code) changes who may sign; only the owner can call it. Paid harvests are off until the token's owner calls [addAddressToGovernanceContract](https://etherscan.io/address/0x80c8c3dcfb854f9542567c8dac3f44d709ebc1de#code).

## Reviewer notes

### Mechanism

harvest (browser/ALWN.sol, line 776) recovers a signer on line 790 and tests it on line 791 against an address on the signer list it keeps. Neither isValidSignature selector is in the code, so that account is never asked. setTrustedSigner (browser/ALWN.sol, line 678) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: harvest pays only through milk.mint (line 806), and the reward token 0x80c8…c1de reverts a mint unless the caller is on its governance list (MilkyWayToken.sol, line 789); ShadowStakingV3 is not on it at the block, so a paying harvest reverts, and one that pays nothing moves no value. The token's owner, an account without code that has sent transactions, can add it with addAddressToGovernanceContract (line 794); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
