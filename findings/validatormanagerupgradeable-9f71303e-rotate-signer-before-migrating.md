---
id: validatormanagerupgradeable-9f71303e-rotate-signer-before-migrating
format: 2
title: Zilliqa bridge validator must be replaced before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the validator's account takes real code; the owner can replace the validator first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f71303ee8e1aa74dee0bc70a009420953e82915'
  name: ValidatorManagerUpgradeable
  project: zilliqa
  code: verified
  code_url: https://etherscan.io/address/0x0bf8b3f2a0e5143b28ce288a96874c000fee621a#code
  proxy_of: '0x0bf8b3f2a0e5143b28ce288a96874c000fee621a'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb9366e401713664447c3e35ccb3d5dd255daad8c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Add a new validator key and remove the old one with addValidator and removeValidator before its account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x0bf8b3f2a0e5143b28ce288a96874c000fee621a'
  file: contracts/core/SignatureValidator.sol
  line: 57
  has: address signer = ethSignedMessageHash.recover(signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: contains
  source: '0x0bf8b3f2a0e5143b28ce288a96874c000fee621a'
  file: contracts/core/SignatureValidator.sol
  line: 62
  has: if (!self.contains(signer)) {
  says: each recovered address must be in the stored validator set, else the call reverts
  for:
  - evidence-1
  - justification
  - what
- id: quorum
  source: '0x0bf8b3f2a0e5143b28ce288a96874c000fee621a'
  file: contracts/core/SignatureValidator.sol
  line: 39
  has: return count * 3 > self.length() * 2;
  says: the signatures must come from more than two thirds of the validators
  for:
  - evidence-1
  - what
- id: purpose
  source: '0x0bf8b3f2a0e5143b28ce288a96874c000fee621a'
  file: contracts/core-upgradeable/ValidatorManagerUpgradeable.sol
  line: 31
  has: It can be used by `ChainGateway` contract to verify the signatures of the validators
  says: the code states that ChainGateway uses it to check validator signatures
  for:
  - what
- id: team
  source: '0x0bf8b3f2a0e5143b28ce288a96874c000fee621a'
  file: contracts/core-upgradeable/ValidatorManagerUpgradeable.sol
  line: 49
  has: erc7201:zilliqa.storage.ValidatorManager
  says: the verified source names Zilliqa in its storage namespace
  for:
  - project
- id: add
  source: '0x0bf8b3f2a0e5143b28ce288a96874c000fee621a'
  file: contracts/core-upgradeable/ValidatorManagerUpgradeable.sol
  lines:
  - 119
  - 121
  has: function addValidator(address user) public onlyOwner returns (bool) {
  says: the owner adds a validator by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0x0bf8b3f2a0e5143b28ce288a96874c000fee621a'
  file: contracts/core-upgradeable/ValidatorManagerUpgradeable.sol
  lines:
  - 126
  - 128
  has: function removeValidator(address user) external onlyOwner returns (bool) {
  says: the owner removes a validator by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9f71303ee8e1aa74dee0bc70a009420953e82915'
  fn: owner()(address)
  is: '0xb9366e401713664447c3e35ccb3d5dd255daad8c'
  says: the owner that can change the validator set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xb9366e401713664447c3e35ccb3d5dd255daad8c'
  is: empty
  says: the owner is an account without code, so it can call the setters
  for:
  - action
  - evidence-2
  - justification
- id: validators
  call: '0x9f71303ee8e1aa74dee0bc70a009420953e82915'
  fn: validatorsSize()(uint256)
  is: '1'
  says: the validator set has one member
  for:
  - what
- id: val-eoa
  code: '0x092a47c0c4041b7abd5ff3db737607ab35a1a3a8'
  is: empty
  says: the one validator, read with isValidator below, has no code at the block
  for:
  - what
- id: is-val
  call: '0x9f71303ee8e1aa74dee0bc70a009420953e82915'
  fn: isValidator(address)(bool)
  args:
  - '0x092a47c0c4041b7abd5ff3db737607ab35a1a3a8'
  is: 'true'
  says: 0x092a47c0 is the validator
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9f71303e, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-178, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Zilliqa ValidatorManager proxy: each message signature is recovered by ECDSA against the stored validator
    set (one validator, 0x092a47c0, no code), needing over two thirds; no ERC-1271. The owner (no code, live) replaces
    validators with addValidator/removeValidator by direct calls. PQ-17 INFORMATIONAL, covered, so no unfixed; the
    old ''third-party'' reading does not hold. Refuter agreed; no correction by the reader.'
- who: "reader-178"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SignatureValidator.sol lines 39-62 recover each signature with ECDSA and require a stored validator and a two-thirds quorum; onlyOwner addValidator/removeValidator (119-128) and a codeless owner replace it"
  claims: "cd006ad3ac578c0bf709faa60b7cbfaedd0d4bdd852e4c4bf6c8882203e1370f"
related: []
---

## What happens

It checks cross-chain messages for Zilliqa's ChainGateway: each signature is recovered with ECDSA and must come from its stored validators, over two thirds of them. It has one validator. If that account takes real code, messages fail until the owner replaces it; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x0bf8b3f2a0e5143b28ce288a96874c000fee621a#code) recovers each signature with ECDSA, requires it to be in the validator set and a two-thirds majority.
- The [owner](https://etherscan.io/address/0xb9366e401713664447c3e35ccb3d5dd255daad8c), an account without code, can add and remove validators at any time.

## Reviewer notes

### Mechanism

The proxy runs ValidatorManagerUpgradeable. validateMessageWithSupermajority (lines 161-169) calls the SignatureValidator library: validateSignaturesWithSupermajority (lines 48-74) recovers each signature with OpenZeppelin ECDSA.recover, which calls the ecrecover precompile with all gas and reverts on a zero result, requires signers in ascending order, requires each to be in the stored set, and requires count*3 > size*2. At the block the set holds one address, 0x092a47c0...a3a8, an account without code (nonce 21), so its signature alone is the majority. addValidator and removeValidator (lines 119-128) are onlyOwner; the owner 0xb9366e40...ad8c has no code (nonce 15) and no pending owner. The owner can also upgrade the implementation (_authorizeUpgrade, line 95). Under EIP-8151 a validator whose account takes real code recovers nothing, ECDSA.recover reverts, and every message fails until the owner swaps the key with a direct call; the amended vouch also lets the validator's own code vouch in the transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: validateSignaturesWithSupermajority has none (SignatureValidator.sol lines 48-74).
- Ruled out: an empty recovery taken for a match: ECDSA.recover reverts when ecrecover returns the zero address, so nobody passes once the validator has code.
- Ruled out: a key that only an upgrade or the validators themselves can replace: addValidator and removeValidator are owner-only direct calls, and the owner is a live account without code (nonce 15); so the card leaves unfixed out.
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile with all remaining gas.
- Ruled out: an unused address: the proxy is initialized, with an owner and a one-member validator set at the block.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
