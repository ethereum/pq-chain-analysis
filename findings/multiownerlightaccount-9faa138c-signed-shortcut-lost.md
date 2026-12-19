---
id: multiownerlightaccount-9faa138c-signed-shortcut-lost
format: 2
title: Multi-owner LightAccount owner loses user operations if it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code that cannot sign by ERC-1271; a direct call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9faa138c66a53141cbb69913f176b4003a33083b'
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
unfixed: no-vouch
action: Call the wallet directly, add an owner with updateOwners, or upgrade, before the owner's account takes real
  code.
evidence_level: source
checks:
- id: impl
  storage: '0x9faa138c66a53141cbb69913f176b4003a33083b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  says: the proxy runs the verified MultiOwnerLightAccount implementation
  for:
  - notes
- id: ep
  call: '0x9faa138c66a53141cbb69913f176b4003a33083b'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the wallet trusts EntryPoint v0.7
  for:
  - evidence-3
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x9faa138c66a53141cbb69913f176b4003a33083b'
  - 0
  is: '2'
  says: the EntryPoint has run two user operations of this wallet
  for:
  - evidence-3
- id: owners
  call: '0x9faa138c66a53141cbb69913f176b4003a33083b'
  data: '0xaffe39c1'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ad9be8fc547c8369f16fa987880549b40378db6f'
  says: owners() returns one owner, 0xad9be8fc547c8369f16fa987880549b40378db6f
  for:
  - what
  - whose
- id: owner-code
  code: '0xad9be8fc547c8369f16fa987880549b40378db6f'
  is: empty
  says: the owner is a plain address
  for:
  - what
- id: owner-nonce
  nonce: '0xad9be8fc547c8369f16fa987880549b40378db6f'
  is: 0
  says: the owner has never sent a transaction itself
  for:
  - notes
- id: recover
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 142
  - 154
  has: uint8 signatureType = uint8(userOp.signature[0]);
  says: 'a user operation reads a type byte: ECDSA against the owners (EOA) or ERC-1271 from a named owner (CONTRACT_WITH_ADDR),
    else it reverts'
  for:
  - evidence-1
  - justification
  - what
- id: recover-eoa
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 162
  - 164
  has: address recovered = digest.recover(signature);
  says: the EOA branch needs ECDSA to recover a stored owner
  for:
  - evidence-1
  - justification
  - what
- id: exec-src
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/common/BaseLightAccount.sol
  lines:
  - 111
  - 115
  has: if (msg.sender != address(entryPoint()) && msg.sender != address(this) && !_isFromOwner()) {
  says: guarded functions accept the EntryPoint, the account itself, or a direct call from an owner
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
  says: updateOwners adds and removes owners, under the same gate
  for:
  - action
  - evidence-2
- id: upg-src
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/common/BaseLightAccount.sol
  line: 134
  has: function _authorizeUpgrade(address newImplementation) internal view override onlyAuthorized {
  says: an upgrade has the same gate as execute
  for:
  - action
  - evidence-2
- id: exec-owner
  call: '0x9faa138c66a53141cbb69913f176b4003a33083b'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xad9be8fc547c8369f16fa987880549b40378db6f'
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0x9faa138c66a53141cbb69913f176b4003a33083b'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot call execute
  for:
  - notes
- id: update-owner
  call: '0x9faa138c66a53141cbb69913f176b4003a33083b'
  data: '0x39562247000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ad9be8fc547c8369f16fa987880549b40378db6f'
  from: '0xad9be8fc547c8369f16fa987880549b40378db6f'
  is: 0x
  says: the owner can replace itself with another owner by a direct call
  for:
  - action
  - evidence-2
- id: update-other
  call: '0x9faa138c66a53141cbb69913f176b4003a33083b'
  data: '0x39562247000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000ad9be8fc547c8369f16fa987880549b40378db6f'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot change the owners
  for:
  - notes
- id: init
  call: '0x9faa138c66a53141cbb69913f176b4003a33083b'
  fn: initialize(address[])
  args:
  - - '0x000000000000000000000000000000000000dEaD'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: initialize cannot set other owners
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9faa138c66a53141cbb69913f176b4003a33083b'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9faa138c66a53141cbb69913f176b4003a33083b'
  is: '0'
  says: the wallet holds no USDT
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9faa138c66a53141cbb69913f176b4003a33083b'
  is: '0'
  says: the wallet holds no USDC
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9faa138c, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MultiOwnerLightAccount proxy of 0xd2c27f9e (verified): the only ECDSA path is the EOA branch (lines
    162-164) beside an ERC-1271 branch; the owner (no code, nonce 0) can still call execute, updateOwners and upgradeToAndCall
    directly (owner calls succeed, others revert), so it is signed-shortcut-lost (PQ-19): moved, following the confirmed
    card lightaccount-8cb02411. No ETH, WETH or EntryPoint deposit. INFORMATIONAL. Refuter agreed; no correction
    by the reader.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiOwnerLightAccount proxy of 0xd2c27f9e (verified): the only ECDSA path is the EOA branch (lines 162-164) beside an ERC-1271 branch; the owner (no code, nonce 0) can still call execute, updateOw..."
  claims: "274f0f7447f82acb62d0329d6c8dc1a47e269ae6cc4dafe1c16828aeef0ab009"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "45c866b365464b47da45bc1c858810a8348d30ae8071aa9e834c433aacdd771e"
related: []
---

## What happens

This multi-owner wallet runs user operations its one owner signs by ECDSA or through ERC-1271. If that owner takes real code that cannot answer ERC-1271, operations fail: the recovery runs before any code of the the owner. The owner can still call the wallet directly.

## Evidence

- [_validateSignature](https://sourcify.dev/server/repo-ui/1/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d) reads a type byte and needs ECDSA recovering an owner, or ERC-1271 from an owner.
- [execute and updateOwners](https://sourcify.dev/server/repo-ui/1/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d) accept a direct call from an owner, with no signature; so does an upgrade.
- The [wallet](https://etherscan.io/address/0x9faa138c66a53141cbb69913f176b4003a33083b) has run two user operations through the EntryPoint and holds no ETH.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (61 bytes) of MultiOwnerLightAccount 0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d, trusting EntryPoint v0.7. owners() returns one address, 0xad9be8fc547c8369f16fa987880549b40378db6f, with no code and nonce 0: it acts only through user operations (EntryPoint nonce 2). _validateSignature (MultiOwnerLightAccount.sol lines 142-154) reads signature[0]: type EOA (0) recovers by ECDSA and accepts any stored owner (lines 162-164); type CONTRACT_WITH_ADDR (2) asks a named owner through ERC-1271 (lines 173-179). Under EIP-8151 the ECDSA branch stops recovering an owner with real code; the ERC-1271 branch works only if the new code answers isValidSignature. execute, executeBatch, withdrawDepositTo, updateOwners (lines 79-85) and the upgrade (BaseLightAccount.sol line 134) are gated by _onlyAuthorized (lines 111-115): the EntryPoint, the account itself, or a direct call from any owner (_isFromOwner, line 221), with no signature. The signed path is open at the block: no pause, flag or window guards validateUserOp.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a key the wallet refuses until it is replaced (rotate-signer-before-migrating, the row's old issue): the owner keeps every act by direct call, so it is a lost signed shortcut, as on the confirmed LightAccount precedent card for the same code line.
- Ruled out: a break with nobody migrating: recovery uses the ECDSA library with no fixed gas.
- Ruled out: an unset or replaceable-by-anyone owner: owners() names one address, initialize reverts as already initialized, and updateOwners from another address reverts NotAuthorized.
- Ruled out: an unused copy: the EntryPoint nonce for this wallet (key 0) is 2.
- Ruled out: other copies of this implementation: none listed in the dossier and none searched; this card covers this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
