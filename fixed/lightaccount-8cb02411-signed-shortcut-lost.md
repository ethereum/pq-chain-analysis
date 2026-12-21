---
id: lightaccount-8cb02411-signed-shortcut-lost
format: 2
title: LightAccount owner loses user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code that cannot sign as the contract type; execute still works.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x8cb0241168b7bdeff72bbf793ac975d504c0874a"
  name: "LightAccount"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8cb0241168b7bdeff72bbf793ac975d504c0874a#code
  proxy_of: "0x8e8e658e22b12ada97b402ff0b044d6a325013c7"
  copies: 1002
  family: "0x93563051640d022f823d78ff93a9375f9e846cfc6035a983882f4a0dd7889531"
  upgradeable: "yes"
  admin: "0xd12d39cc72f31ae2e7a9bc41e49d30a3edc2b485"
value:
  usd: 389
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: "0x8cb0241168b7bdeff72bbf793ac975d504c0874a"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000008e8e658e22b12ada97b402ff0b044d6a325013c7"
  says: the proxy runs the verified LightAccount implementation, at the EIP-1967 slot
  for:
  - notes
- id: ep
  call: "0x8cb0241168b7bdeff72bbf793ac975d504c0874a"
  fn: entryPoint()(address)
  is: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  says: the EntryPoint the wallet trusts is v0.7
  for:
  - notes
- id: ep-nonce
  call: "0x0000000071727de22e5e9d8baf0edac6f37da032"
  fn: getNonce(address,uint192)(uint256)
  args:
  - "0x8cb0241168b7bdeff72bbf793ac975d504c0874a"
  - 0
  is: "1"
  says: the EntryPoint has run one user operation of this wallet
  for:
  - evidence-3
  - notes
- id: owner
  call: "0x8cb0241168b7bdeff72bbf793ac975d504c0874a"
  fn: owner()(address)
  is: "0xd12d39cc72f31ae2e7a9bc41e49d30a3edc2b485"
  says: the wallet's owner
  for:
  - justification
  - what
  - whose
  - admin
- id: owner-code
  code: "0xd12d39cc72f31ae2e7a9bc41e49d30a3edc2b485"
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: "0xd12d39cc72f31ae2e7a9bc41e49d30a3edc2b485"
  is: 0
  says: the owner has never sent a transaction
  for:
  - notes
- id: recover
  source: "0x8e8e658e22b12ada97b402ff0b044d6a325013c7"
  file: src/LightAccount.sol
  lines: [119, 140]
  has: uint8 signatureType = uint8(userOp.signature[0]);
  says: a user operation reads a type byte, which selects ECDSA against the owner (type EOA) or ERC-1271 against the owner (type CONTRACT)
  for:
  - evidence-1
  - justification
  - what
- id: recover-eoa
  source: "0x8e8e658e22b12ada97b402ff0b044d6a325013c7"
  file: src/LightAccount.sol
  line: 148
  has: address recovered = digest.recover(signature);
  says: the EOA branch needs ECDSA to recover the owner
  for:
  - evidence-1
  - what
- id: exec-src
  source: "0x8e8e658e22b12ada97b402ff0b044d6a325013c7"
  file: src/common/BaseLightAccount.sol
  lines: [111, 114]
  has: if (msg.sender != address(entryPoint()) && msg.sender != address(this) && !_isFromOwner()) {
  says: execute and executeBatch accept the EntryPoint, the account itself, or a direct call from the owner, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: isfromowner
  source: "0x8e8e658e22b12ada97b402ff0b044d6a325013c7"
  file: src/LightAccount.sol
  line: 198
  has: return msg.sender == owner();
  says: a direct call needs only the owner's address as caller
  for:
  - action
  - evidence-2
  - what
- id: upg-src
  source: "0x8e8e658e22b12ada97b402ff0b044d6a325013c7"
  file: src/common/BaseLightAccount.sol
  line: 134
  has: function _authorizeUpgrade(address newImplementation) internal view override onlyAuthorized {
  says: an upgrade needs the EntryPoint, the account, or the owner as caller, the same gate as execute
  for:
  - action
  - evidence-2
  - what
- id: exec-owner
  call: "0x8cb0241168b7bdeff72bbf793ac975d504c0874a"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0xd12d39cc72f31ae2e7a9bc41e49d30a3edc2b485"
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: "0x8cb0241168b7bdeff72bbf793ac975d504c0874a"
  data: "0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: another address cannot call execute
  for:
  - evidence-2
- id: init
  call: "0x8cb0241168b7bdeff72bbf793ac975d504c0874a"
  fn: initialize(address)
  args:
  - "0x000000000000000000000000000000000000dead"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: initialize cannot set another owner
  for:
  - notes
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0x8cb0241168b7bdeff72bbf793ac975d504c0874a"
  is: "388986726"
  says: the wallet holds 388.99 USDT
  for:
  - evidence-3
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- who: "CPerezz:01a257f1"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
  pattern: PQ-19
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature takes ECDSA (type 0) or ERC-1271 (type 1) against the owner; execute accepts the owner's direct call (line 198); checks ok."
  claims: "1f1e2f35fd577b6f8f329d7fd73ee1789b10fab77912b07f09140834a0a7ccfd"
related: []
---

## What happens

This Alchemy LightAccount v2 wallet runs user operations signed by its owner, a plain address, by ECDSA or as the contract type. If that owner's account takes real code that cannot sign as the contract type, operations revert; the owner can still call execute directly, no signature.

## Evidence

- [_validateSignature](https://sourcify.dev/server/repo-ui/1/0x8e8e658e22b12ada97b402ff0b044d6a325013c7) reads a type byte and needs either ECDSA or ERC-1271 against the owner.
- [execute](https://sourcify.dev/server/repo-ui/1/0x8e8e658e22b12ada97b402ff0b044d6a325013c7) accepts a direct call from the owner, with no signature at all; the owner can also upgrade the wallet directly.
- The [wallet](https://etherscan.io/address/0x8cb0241168b7bdeff72bbf793ac975d504c0874a) holds 388.99 USDT, and the EntryPoint has run one of its user operations.

## Reviewer notes

### Mechanism

The address is a custom-slot proxy of LightAccount 0x8e8e658e22b12ada97b402ff0b044d6a325013c7 (version 2, domain name/version "LightAccount"/"2"; EntryPoint v0.7 0x0000000071727de22e5e9d8baf0edac6f37da032), initialized. _validateSignature (LightAccount.sol lines 119-140) reads signature[0] as a type byte: type EOA (0) recovers the owner by ECDSA (line 148, _isValidEOAOwnerSignature); type CONTRACT (1) asks the owner through ERC-1271 with the remaining bytes (line 157, _isValidContractOwnerSignatureNow), no other type is accepted. execute, executeBatch and the upgrade path (BaseLightAccount.sol lines 41-71, 111-114, 134) are gated by onlyAuthorized/_onlyAuthorized, which accepts the EntryPoint, the account itself, or a direct call from the owner (_isFromOwner, LightAccount.sol line 198: msg.sender == owner()), with no signature at all. The owner 0xd12d39cc72f31ae2e7a9bc41e49d30a3edc2b485 has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,590,000; the family counts 1,002 addresses running this proxy code, each its own wallet; this is the family's richest by stablecoin holdings.
- Ruled out: a wallet fully locked by its stored key (PQ-17): the owner keeps every act by direct call (execute, executeBatch, the upgrade path), bypassing the signature entirely, so this is a lost signed shortcut, not a key the wallet refuses until it is replaced.
- Ruled out: an ERC-1271 route: there is one (the explicit CONTRACT signature type), but it answers only if the owner's new code implements isValidSignature for whatever bytes the caller sends, so the direct-call escape, not this type, is what the action relies on.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas.
- Ruled out: an unset owner: owner() returns a non-zero address and initialize reverts as already initialized.
- Ruled out: an unused copy: the EntryPoint's nonce for this wallet (key 0) is 1, so it has run a user operation.

### History

- 2026-12-09: filed as the parent of a post-snapshot family, from the verified source and reads at block 26,590,000.
