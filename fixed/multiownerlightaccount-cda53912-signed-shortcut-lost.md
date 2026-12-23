---
id: multiownerlightaccount-cda53912-signed-shortcut-lost
format: 2
title: Wallet owner loses signed user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code that cannot sign as a contract; direct calls keep
  working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcda53912afd0056f2ba22621c4d508b529ee426c'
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
action: Call execute or updateOwners directly, or give the new code ERC-1271 support, before the owner's account
  takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0xcda53912afd0056f2ba22621c4d508b529ee426c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  says: the proxy runs the verified MultiOwnerLightAccount implementation
  for:
  - notes
- id: owners
  call: '0xcda53912afd0056f2ba22621c4d508b529ee426c'
  fn: owners()(address[])
  is:
  - '0x18963b6a4aad59afe976b2569d5d46cad3b6272b'
  says: the wallet has one owner
  for:
  - what
  - whose
- id: owner-code
  code: '0x18963b6a4aad59afe976b2569d5d46cad3b6272b'
  is: empty
  says: the owner is a plain address
  for:
  - what
  - whose
- id: owner-nonce
  nonce: '0x18963b6a4aad59afe976b2569d5d46cad3b6272b'
  is: 0
  says: the owner has never sent a transaction itself
  for:
  - notes
- id: ep
  call: '0xcda53912afd0056f2ba22621c4d508b529ee426c'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the wallet trusts EntryPoint v0.7
  for:
  - evidence-3
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xcda53912afd0056f2ba22621c4d508b529ee426c'
  - 0
  is: '2'
  says: the EntryPoint has run two user operations of this wallet
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xcda53912afd0056f2ba22621c4d508b529ee426c'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: type
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 142
  - 154
  has: uint8 signatureType = uint8(userOp.signature[0]);
  says: a user operation's first byte picks ECDSA (EOA) or ERC-1271 with an owner address (CONTRACT_WITH_ADDR);
    any other type reverts
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 163
  - 164
  has: address recovered = digest.recover(signature);
  says: the EOA branch recovers with ECDSA and needs the recovered address in the owner set
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  lines:
  - 178
  - 179
  has: return SignatureChecker.isValidERC1271SignatureNow(contractOwner, digest, signature)
  says: the contract branch asks the named owner through ERC-1271 and needs it in the owner set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gate
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/common/BaseLightAccount.sol
  line: 112
  has: if (msg.sender != address(entryPoint()) && msg.sender != address(this) && !_isFromOwner()) {
  says: execute, updateOwners and upgrades accept the EntryPoint, the account itself, or a direct call from an owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: fromowner
  source: '0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d'
  file: src/MultiOwnerLightAccount.sol
  line: 221
  has: return _getStorage().owners.contains(msg.sender.toSetValue());
  says: a direct call needs only an owner as the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-owner
  call: '0xcda53912afd0056f2ba22621c4d508b529ee426c'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x18963b6a4aad59afe976b2569d5d46cad3b6272b'
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0xcda53912afd0056f2ba22621c4d508b529ee426c'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another address cannot call execute
  for:
  - evidence-2
- id: update-owner
  call: '0xcda53912afd0056f2ba22621c4d508b529ee426c'
  data: '0x39562247000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x18963b6a4aad59afe976b2569d5d46cad3b6272b'
  is: 0x
  says: the owner can add another owner with a direct call to updateOwners
  for:
  - action
  - evidence-2
- id: init
  call: '0xcda53912afd0056f2ba22621c4d508b529ee426c'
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
- who: r-cda53912, the row's refuter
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
    signature (or ERC-1271 from a contract owner), but the owner can still call execute, updateOwners and upgradeToAndCall
    directly (direct calls succeed at the block, others revert), so it is signed-shortcut-lost (PQ-19), not rotate-signer:
    moved, following the confirmed card lightaccount-8cb02411 (older reader-39 rows that removed LightAccounts on
    the ERC-1271 path disagree; this follows the confirmed card). Owner has no code; wallet holds no ETH. INFORMATIONAL.
    Refuter agreed; no correction by the reader.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultiOwnerLightAccount proxy of 0xd2c27f9e (verified): user operations need the one owner's ECDSA signature (or ERC-1271 from a contract owner), but the owner can still call execute, updateOwners a..."
  claims: "efbaaf4673508b083c3c081f5f5896b2e6e5f2e9614005dd04817fad6398e127"
related: []
---

## What happens

This smart wallet has one owner, a plain address, and runs user operations that owner signs by ECDSA or as a contract. If the owner's account takes real code that cannot sign as a contract, its operations fail; it can still call the wallet directly. The wallet holds no ETH at the block.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d#code) reads a type byte and needs an owner's ECDSA signature or its ERC-1271 answer.
- [execute and updateOwners](https://etherscan.io/address/0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d#code) accept a direct call from an owner, with no signature.
- The [EntryPoint](https://etherscan.io/address/0x0000000071727de22e5e9d8baf0edac6f37da032) has run two user operations of this [wallet](https://etherscan.io/address/0xcda53912afd0056f2ba22621c4d508b529ee426c).

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy of MultiOwnerLightAccount 0xd2c27f9ee8e4355f71915ffd5568cb3433b6823d (EntryPoint v0.7), initialized with one owner, 0x18963b6a4aad59afe976b2569d5d46cad3b6272b, which has no code and nonce 0. _validateSignature (MultiOwnerLightAccount.sol lines 139-154) reads signature[0]: type EOA recovers with ECDSA and needs the recovered address in the owner set (lines 162-165); type CONTRACT_WITH_ADDR asks the named owner through ERC-1271 with the rest of the signature (lines 173-180). isValidSignature uses the same two branches (lines 186-206). execute, executeBatch, withdrawDepositTo, updateOwners and the upgrade path are gated by _onlyAuthorized (BaseLightAccount.sol lines 111-115), which accepts the EntryPoint, the account itself, or a direct call from any owner (_isFromOwner, line 221), with no signature. Under EIP-8151 an owner whose account takes real code no longer recovers by ECDSA; it keeps the ERC-1271 type if its new code answers isValidSignature, and it keeps every act by direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a wallet locked by its stored key until it is replaced: the owner keeps every act by a direct call (execute, updateOwners, the upgrade path), so only the signed path is lost.
- Ruled out: an ERC-1271 route that saves the owner whatever it migrates to: the CONTRACT_WITH_ADDR type exists, but it counts only if the owner's new code answers isValidSignature, so the action names both.
- Ruled out: a break with nobody migrating: the recovery goes through the ECDSA library with no fixed gas amount.
- Ruled out: an unset or replaceable owner set: owners() returns one non-zero address and initialize reverts as already initialized.
- Ruled out: an unused copy: the EntryPoint's nonce for this wallet (key 0) is 2; note (6) of the lane does not apply to this row by the reader's instruction, so other proxies of 0xd2c27f9e are not compared here.
- Ruled out: a team name: the verified source has no @author or copyright line naming the team, so project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
