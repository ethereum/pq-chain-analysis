---
id: jeergirl-916fe24b-rotate-signer-before-migrating
format: 2
title: 'JeerGirl: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: All 3,000 are minted. If the owner upgrades past the cap, a signer with real code breaks purchase; replace it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x916fe24bb07049922f78a82f8872fe845900ffd8'
  name: JeerGirl
  code: verified
  code_url: https://etherscan.io/address/0xcf55f841d926eab28126060a128eae7b59586dc1#code
  proxy_of: '0xcf55f841d926eab28126060a128eae7b59586dc1'
  copies: 2
  family: b337465f9f22261e75d9f13dfb71b210
  upgradeable: 'yes'
  admin: '0xbec38eb68b5c000220d96493f94a234decb8aa67'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 53
impact: liveness
action: Replace the signer with setValidator before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcf55f841d926eab28126060a128eae7b59586dc1'
  file: contracts/tokens/JeerGirl.sol
  line: 194
  has: if (ECDSA.recover(digest, signature) != validator_) {
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcf55f841d926eab28126060a128eae7b59586dc1'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcf55f841d926eab28126060a128eae7b59586dc1'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xcf55f841d926eab28126060a128eae7b59586dc1'
  file: contracts/tokens/JeerGirl.sol
  line: 179
  has: function setValidator
  says: setValidator changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x22c0302d63b41e1bc85001675d7234e5cf9792e8'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cap-constant
  source: '0xcf55f841d926eab28126060a128eae7b59586dc1'
  file: contracts/tokens/JeerGirl.sol
  line: 47
  has: uint256 public constant maxSupply_ = 3000;
  says: The supply cap is 3,000, fixed in this implementation
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap-condition
  source: '0xcf55f841d926eab28126060a128eae7b59586dc1'
  file: contracts/tokens/JeerGirl.sol
  lines:
  - 139
  - 142
  has: 'maxSupply_ == 0 || totalSupply() + quantity <= maxSupply_, "Mint count exceed MAX_SUPPLY!"'
  says: Every purchase must keep the supply within the cap
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: minted
  call: '0x916fe24bb07049922f78a82f8872fe845900ffd8'
  fn: totalSupply()(uint256)
  is: '3000'
  says: All 3,000 tokens are minted at the block, so no positive quantity fits
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: implementation
  storage: '0x916fe24bb07049922f78a82f8872fe845900ffd8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cf55f841d926eab28126060a128eae7b59586dc1'
  says: The proxy runs this implementation (EIP-1967 slot)
  for:
  - what
  - notes
- id: upgrade-auth
  source: '0xcf55f841d926eab28126060a128eae7b59586dc1'
  file: contracts/tokens/JeerGirl.sol
  line: 51
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: The implementation's owner may upgrade it (UUPS)
  for:
  - what
  - action
  - evidence-2
  - notes
- id: upgrade-selector
  selector: '0xcf55f841d926eab28126060a128eae7b59586dc1'
  fn: upgradeTo(address)
  says: The implementation exposes upgradeTo
  for:
  - evidence-2
  - notes
- id: impl-owner
  storage: '0x916fe24bb07049922f78a82f8872fe845900ffd8'
  slot: '0x33'
  is: '0x00000000000000000000000087ae26d7cdf9bddb9af597002962021431e8f176'
  says: The implementation's owner (OwnableUpgradeable _owner, slot 51) at the block
  for:
  - what
  - evidence-3
  - notes
- id: owner-code
  code: '0x87ae26d7cdf9bddb9af597002962021431e8f176'
  is: empty
  says: That owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x87ae26d7cdf9bddb9af597002962021431e8f176'
  min: 1
  says: That owner's transaction count at the block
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3,000 of the constant 3,000 cap minted (JeerGirl.sol:47,139-142); the owner can upgrade via UUPS _authorizeUpgrade; setValidator replaces the signer"
  claims: "9fbe09cd4484f001400b714e51941293fc3e9c77cbeff3b478364ebf7e76db5c"
related: []
---

## What happens

JeerGirl's purchase, its signed sale, is dormant: all 3,000 tokens of the cap are minted. The owner can upgrade the code; a sale then needs the stored validator's ECDSA signature, and fails if that signer takes real code. EIP-7702 delegations still work. setValidator replaces it first.

## Evidence

- [purchase](https://etherscan.io/address/0xcf55f841d926eab28126060a128eae7b59586dc1#code) keeps the supply within a 3,000 cap, then checks an ECDSA signature against the stored validator.
- [_authorizeUpgrade and setValidator](https://etherscan.io/address/0xcf55f841d926eab28126060a128eae7b59586dc1#code) let the owner upgrade the code and replace the signer.
- 3,000 of 3,000 are minted; the owner is [0x87ae…f176](https://etherscan.io/address/0x87ae26d7cdf9bddb9af597002962021431e8f176), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/tokens/JeerGirl.sol, line 184) recovers a signer on line 194 and tests it on line 194 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setValidator (contracts/tokens/JeerGirl.sol, line 179) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the cap is the constant 3,000 (line 47) and totalSupply is 3,000, so purchase (lines 139-142) admits no positive quantity. The owner (slot 51), an account without code that has sent transactions, can upgrade this UUPS proxy (line 51); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the cap of 3,000 reached and the owner's upgrade that can reopen it; migration notice and rating stand.
