---
id: multiownerlightaccount-5df6fa4b-signed-shortcut-lost
format: 2
title: LightAccount owner loses user operations if its account takes real code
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
  address: '0x5df6fa4b193d9277b831b29fb95d5b273fad5f4b'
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
action: Use execute or updateOwners directly, or add an owner that signs another way, before the owner's account
  takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x5df6fa4b193d9277b831b29fb95d5b273fad5f4b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  says: the proxy runs the verified MultiOwnerLightAccount implementation
  for:
  - what
- id: ep
  call: '0x5df6fa4b193d9277b831b29fb95d5b273fad5f4b'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the wallet trusts EntryPoint v0.7
  for:
  - evidence-3
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x5df6fa4b193d9277b831b29fb95d5b273fad5f4b'
  - 0
  is: '1'
  says: the EntryPoint has run one user operation of this wallet
  for:
  - evidence-3
- id: owners
  call: '0x5df6fa4b193d9277b831b29fb95d5b273fad5f4b'
  fn: owners()(address[])
  is:
  - '0x6070a95c47e01cc9f8840da3d9b8315b79929e47'
  says: the wallet has one owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0x6070a95c47e01cc9f8840da3d9b8315b79929e47'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x6070a95c47e01cc9f8840da3d9b8315b79929e47'
  is: 0
  says: the owner has never sent a transaction itself
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5df6fa4b193d9277b831b29fb95d5b273fad5f4b'
  is: '0'
  says: the wallet holds no ETH
  for:
  - evidence-3
- id: recover-type
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 142
  - 153
  has: uint8 signatureType = uint8(userOp.signature[0]);
  says: a user operation reads a type byte selecting ECDSA (EOA) or ERC-1271 with an address (CONTRACT_WITH_ADDR)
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
  says: the EOA branch recovers by ECDSA and requires the address to be in the owner set
  for:
  - evidence-1
  - justification
  - what
- id: erc1271-src
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 178
  - 179
  has: SignatureChecker.isValidERC1271SignatureNow(contractOwner, digest, signature)
  says: the contract branch asks the named owner through ERC-1271
  for:
  - evidence-1
- id: exec-src
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/common/BaseLightAccount.sol
  line: 112
  has: if (msg.sender != address(entryPoint()) && msg.sender != address(this) && !_isFromOwner()) {
  says: protected functions accept the EntryPoint, the account itself or an owner as caller
  for:
  - action
  - evidence-2
  - what
- id: isfromowner
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  line: 221
  has: return _getStorage().owners.contains(msg.sender.toSetValue());
  says: a direct call needs only a caller in the owner set
  for:
  - action
  - evidence-2
  - what
- id: update-src
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 79
  - 84
  has: onlyAuthorized
  says: updateOwners adds or removes owners under the same gate
  for:
  - action
  - evidence-2
- id: upg-src
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/common/BaseLightAccount.sol
  line: 134
  has: function _authorizeUpgrade(address newImplementation) internal view override onlyAuthorized {
  says: an upgrade has the same gate
  for:
  - evidence-2
- id: exec-owner
  call: '0x5df6fa4b193d9277b831b29fb95d5b273fad5f4b'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6070a95c47e01cc9f8840da3d9b8315b79929e47'
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0x5df6fa4b193d9277b831b29fb95d5b273fad5f4b'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot call execute
  for:
  - evidence-2
- id: update-owner
  call: '0x5df6fa4b193d9277b831b29fb95d5b273fad5f4b'
  data: '0x39562247000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000006070a95c47e01cc9f8840da3d9b8315b79929e47'
  from: '0x6070a95c47e01cc9f8840da3d9b8315b79929e47'
  is: 0x
  says: the owner can replace itself with another owner by a direct call
  for:
  - action
  - evidence-2
- id: init
  call: '0x5df6fa4b193d9277b831b29fb95d5b273fad5f4b'
  fn: initialize(address[])
  args:
  - - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: initialize cannot set other owners
  for:
  - notes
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
- who: r-5df6fa4b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: ''Alchemy'' is backed by no check and the wallet''s own source never names its team (only
    imported library copyright lines say Alchemy Insights); drop the name or back it with a source check of such
    a line (the card was edited after this answer)'
- who: reader-17, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: MultiOwnerLightAccount proxy of 0xd2c27f9e (verified): user operations need the one owner''s ECDSA
    signature, but the owner (0x6070a95c, no code, nonce 0) can still call execute, updateOwners and the upgrade
    directly, so it is signed-shortcut-lost (PQ-19): moved, following the confirmed card lightaccount-8cb02411.
    Refuter objected that ''Alchemy'' was unbacked (named only in imported library copyright lines): removed by
    the reader. No ETH or tokens checked. INFORMATIONAL.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiOwnerLightAccount proxy of 0xd2c27f9e (verified): user operations need the one owner's ECDSA signature, but the owner (0x6070a95c, no code, nonce 0) can still call execute, updateOwners and th..."
  claims: "467bd8320b9c7f576e3f6c86e20e07fb79992cdbea1338ef0aec57243d298ffa"
related: []
---

## What happens

This MultiOwnerLightAccount wallet runs user operations its one owner, a plain address, signs by ECDSA or as a contract. If the owner's account takes real code that cannot sign as a contract, operations fail; an EIP-7702 delegation still works, and the owner can still call it directly.

## Evidence

- [_validateSignature](https://sourcify.dev/server/repo-ui/1/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d) reads a type byte and needs ECDSA or ERC-1271 from an owner.
- [execute](https://sourcify.dev/server/repo-ui/1/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d) and updateOwners accept a direct call from an owner, with no signature; so does an upgrade.
- The [wallet](https://etherscan.io/address/0x5df6fa4b193d9277b831b29fb95d5b273fad5f4b) holds no ETH, and the EntryPoint has run one of its user operations.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of MultiOwnerLightAccount 0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d (domain MultiOwnerLightAccount/2), EntryPoint v0.7, initialized (initializable slot 1). _validateSignature (MultiOwnerLightAccount.sol lines 133-155) reads signature[0]: type EOA recovers by ECDSA and checks the owner set (lines 162-165); type CONTRACT_WITH_ADDR asks the named owner through ERC-1271 and checks it is in the set (lines 173-180). execute, executeBatch, withdrawDepositTo, updateOwners and the upgrade path are gated by onlyAuthorized (BaseLightAccount.sol lines 111-115): the EntryPoint, the account itself, or a caller in the owner set (_isFromOwner, line 221), with no signature. The one owner 0x6070a95c47e01cc9f8840da3d9b8315b79929e47 has no code and nonce 0 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a key the wallet refuses until it is replaced (the row's old root issue): the owner keeps every act by direct call (execute, updateOwners, upgrade), so this is a lost signed shortcut, as on the confirmed LightAccount card for the same code line.
- Ruled out: an ERC-1271 route: there is one (type CONTRACT_WITH_ADDR, lines 148-152), but it answers only if the owner's new code implements isValidSignature, so the action relies on the direct call.
- Ruled out: a break with nobody migrating: the recovery gets no fixed gas (OpenZeppelin ECDSA.recover).
- Ruled out: an unset owner or a takeover by initialize: owners() returns one non-zero address and initialize reverts InvalidInitialization.
- Ruled out: an unused address: the EntryPoint's nonce for this wallet (key 0) is 1. It holds no ETH and none of USDT, USDC, WETH or DAI, and no EntryPoint deposit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
