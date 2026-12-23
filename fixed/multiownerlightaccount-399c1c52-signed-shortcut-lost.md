---
id: multiownerlightaccount-399c1c52-signed-shortcut-lost
format: 2
title: MultiOwnerLightAccount owner loses user operations if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code that cannot sign as a contract; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x399c1c527d1f5c8e6eafd028886b0130be5f8f54'
  name: MultiOwnerLightAccount
  code: verified
  code_url: https://etherscan.io/address/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d#code
  proxy_of: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call execute directly, or add another owner with updateOwners, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x399c1c527d1f5c8e6eafd028886b0130be5f8f54'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  says: the proxy runs the verified MultiOwnerLightAccount implementation, at the EIP-1967 slot
  for:
  - notes
- id: ep
  call: '0x399c1c527d1f5c8e6eafd028886b0130be5f8f54'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the EntryPoint the wallet trusts is v0.7
  for:
  - evidence-3
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x399c1c527d1f5c8e6eafd028886b0130be5f8f54'
  - 0
  is: '2'
  says: the EntryPoint has run two user operations of this wallet
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x399c1c527d1f5c8e6eafd028886b0130be5f8f54'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
- id: owners
  call: '0x399c1c527d1f5c8e6eafd028886b0130be5f8f54'
  fn: owners()(address[])
  is:
  - '0xd88469672d4a6a39ef3f53568520c2e34aa185d2'
  says: the wallet has one owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0xd88469672d4a6a39ef3f53568520c2e34aa185d2'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0xd88469672d4a6a39ef3f53568520c2e34aa185d2'
  is: 0
  says: the owner has never sent a transaction itself
  for:
  - notes
- id: init
  call: '0x399c1c527d1f5c8e6eafd028886b0130be5f8f54'
  fn: initialize(address[])
  args:
  - - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: initialize cannot set other owners
  for:
  - notes
- id: recover
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 142
  - 154
  has: uint8 signatureType = uint8(userOp.signature[0]);
  says: a user operation reads a type byte, which selects ECDSA against the owners (EOA) or ERC-1271 from a named
    owner (CONTRACT_WITH_ADDR)
  for:
  - evidence-1
  - justification
  - what
- id: recover-eoa
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 163
  - 164
  has: address recovered = digest.recover(signature);
  says: the EOA branch needs ECDSA to recover an address in the owner set
  for:
  - evidence-1
  - justification
  - what
- id: exec-src
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/common/BaseLightAccount.sol
  lines:
  - 111
  - 114
  has: if (msg.sender != address(entryPoint()) && msg.sender != address(this) && !_isFromOwner()) {
  says: authorized functions accept the EntryPoint, the account itself, or a direct call from an owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: isfromowner
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  line: 221
  has: return _getStorage().owners.contains(msg.sender.toSetValue());
  says: a direct call needs only an owner's address as caller
  for:
  - action
  - evidence-2
  - what
- id: update-src
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 79
  - 85
  has: function updateOwners(address[] memory ownersToAdd, address[] memory ownersToRemove)
  says: updateOwners adds and removes owners, gated by onlyAuthorized
  for:
  - action
  - evidence-2
- id: exec-owner
  call: '0x399c1c527d1f5c8e6eafd028886b0130be5f8f54'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd88469672d4a6a39ef3f53568520c2e34aa185d2'
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0x399c1c527d1f5c8e6eafd028886b0130be5f8f54'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot call execute
  for:
  - evidence-2
- id: update-owner
  call: '0x399c1c527d1f5c8e6eafd028886b0130be5f8f54'
  data: '0x39562247000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000d88469672d4a6a39ef3f53568520c2e34aa185d2'
  from: '0xd88469672d4a6a39ef3f53568520c2e34aa185d2'
  is: 0x
  says: the owner can replace itself with another owner by a direct call
  for:
  - action
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-399c1c52, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MultiOwnerLightAccount proxy of 0xd2c27f9e (verified): user operations need the one owner''s ECDSA
    signature, but the owner can still call execute, updateOwners and the upgrade directly (owner calls succeed
    at the block), so it is signed-shortcut-lost (PQ-19), not rotate-signer: moved, following the confirmed card
    lightaccount-8cb02411. Owner has no code, nonce 0; wallet holds no ETH. The refuter noted the wallet''s own
    isValidSignature also uses the owner''s ECDSA path, a gap the direct call covers. INFORMATIONAL. Refuter agreed;
    no correction by the reader.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiOwnerLightAccount proxy of 0xd2c27f9e (verified): user operations need the one owner's ECDSA signature, but the owner can still call execute, updateOwners and the upgrade directly (owner calls..."
  claims: "63f0a837f8656e0038ea0716aac95acab3dccabc489d7e34329d1b44473238fc"
related: []
---

## What happens

This wallet runs user operations signed by an owner, by ECDSA or as a named contract owner; its one owner is a plain address. If that account takes real code that cannot sign as a contract, operations revert; an EIP-7702 delegation still works. The owner can still call execute directly.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d#code) reads a type byte and needs ECDSA by an owner or ERC-1271 from a named owner.
- [execute](https://etherscan.io/address/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d#code) and updateOwners accept a direct call from an owner, with no signature; another caller is refused.
- The [wallet](https://etherscan.io/address/0x399c1c527d1f5c8e6eafd028886b0130be5f8f54) holds no ETH, and the EntryPoint has run two of its user operations.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of MultiOwnerLightAccount 0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d (domain MultiOwnerLightAccount/2, EntryPoint v0.7), initialized (initialize reverts InvalidInitialization). _validateSignature (MultiOwnerLightAccount.sol lines 133-155) reads signature[0]: type EOA recovers by ECDSA and requires the recovered address to be in the owner set (line 163-164); type CONTRACT_WITH_ADDR asks a named owner through ERC-1271 (lines 173-180). isValidSignature (lines 186-206) uses the same two branches. execute, executeBatch, withdrawDepositTo, updateOwners and the upgrade are gated by _onlyAuthorized (BaseLightAccount.sol lines 111-115), which accepts the EntryPoint, the account itself, or any owner calling directly (_isFromOwner, line 221). The owner set at the block is one address, 0xd88469672d4a6a39ef3f53568520c2e34aa185d2, with no code and nonce 0. updateOwners (lines 79-85) lets an owner add or remove owners directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a stored key the wallet refuses until it is replaced (rotate-signer-before-migrating): the owner keeps every act by direct call (execute, executeBatch, updateOwners, the upgrade), as eth_call from the owner shows, so this is a lost signed shortcut, as on the confirmed LightAccount card lightaccount-8cb02411-signed-shortcut-lost.
- Ruled out: an ERC-1271 route: there is one (CONTRACT_WITH_ADDR), but it answers only if the owner's new code implements isValidSignature, so the action relies on the direct call.
- Ruled out: a break with nobody migrating: the recovery uses OpenZeppelin ECDSA through the precompile with all gas forwarded, no fixed gas.
- Ruled out: an unused or uninitialized address: owners() returns one owner, initialize reverts InvalidInitialization, and the EntryPoint nonce for key 0 is 2.
- Ruled out: the owner never sending a transaction (nonce 0) does not make the key dead: a key that has not sent is presumed live, and it signs user operations through the EntryPoint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
