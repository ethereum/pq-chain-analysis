---
id: walletfactory-fdd15f09-signed-shortcut-lost
format: 2
title: Argent wallet refunds fail for owners whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a wallet owner moves to real code first; the wallet can still be created without the
  refund.
category: migration-notice
pattern: PQ-19
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  name: WalletFactory
  project: argent
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: null
  admin: '0x19a5312e13f458e8afe59c2c213b41243285f2fd'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
unfixed: third-party
action: Create wallets for owners whose accounts have real code without a refund signature; that path skips the
  check.
evidence_level: source
checks:
- id: src-mgr
  source: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  file: /Users/Elena/Source/argent-contracts/contracts/infrastructure/WalletFactory.sol
  lines:
  - 80
  - 92
  has: onlyManager
  says: createCounterfactualWallet can be sent only by a manager
  for:
  - what
- id: src-mod
  source: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  file: /Users/Elena/Source/argent-contracts/contracts/infrastructure/base/Managed.sol
  line: 35
  has: 'require(managers[msg.sender] == true, "M: Must be manager");'
  says: onlyManager requires the sender to be in the managers mapping
  for:
  - what
- id: src-if
  source: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  file: /Users/Elena/Source/argent-contracts/contracts/infrastructure/WalletFactory.sol
  line: 99
  has: if (_refundAmount > 0 && _ownerSignature.length == 65) {
  says: the signature is checked only when a refund is asked for; otherwise the wallet is created without it
  for:
  - action
  - justification
  - what
- id: src-eq
  source: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  file: /Users/Elena/Source/argent-contracts/contracts/infrastructure/WalletFactory.sol
  lines:
  - 248
  - 249
  has: if (signer == _owner) {
  says: the recovered signer is compared with the owner named in the call
  for:
  - evidence-1
  - what
- id: src-pay
  source: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  file: /Users/Elena/Source/argent-contracts/contracts/infrastructure/WalletFactory.sol
  line: 251
  has: invokeWallet(_wallet, refundAddress, _refundAmount, "");
  says: on a match the new wallet pays the refund to refundAddress
  for:
  - evidence-1
  - what
- id: src-zero
  source: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  file: /Users/Elena/Source/argent-contracts/contracts/modules/common/Utils.sol
  line: 47
  has: 'require(recoveredAddress != address(0), "Utils: ecrecover returned 0");'
  says: an empty recovery reverts the call
  for:
  - evidence-1
  - justification
  - what
- id: argent
  source: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  file: /Users/Elena/Source/argent-contracts/contracts/infrastructure/WalletFactory.sol
  line: 1
  has: Argent Labs Ltd.
  says: the verified source is Argent's
  for:
  - project
  - what
- id: refund-addr
  call: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  fn: refundAddress()(address)
  args: []
  is: '0x482579F93dC13e6B434E38b5a0447ca543D88A46'
  says: the refund address is set
  for:
  - what
- id: mgr-live
  call: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  fn: managers(address)(bool)
  args:
  - '0xace18da0b36889d3ac75f30f42700bcddd94dd5c'
  is: true
  says: the sender of the last creation is a manager at the block
  for:
  - action
  - evidence-2
  - what
- id: last-tx
  tx: '0xb987fd03671ba01d9d3e9c4fea5d0a46ded719fb337d630ff3c560ae3c23f3b9'
  to: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  ok: true
  says: the last wallet creation succeeded
  for:
  - evidence-2
- id: last-replay
  call: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  data: '0xbcbdc83d00000000000000000000000089e1644173f07a0f6a9dba9f028e7a856df9bc2d000000000000000000000000dec1c7a7b5930871ddff751a0e07247a67f4a70700000000000000000000000056a0bfa47b4c61bd063fadf6ac1fbf06db79a74fbdd2605ba8f53f1efc1aaa0b1a4b02b3a187e87af72ca61e3cffcdc6496a67f00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000004e83d539894000000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041e2932099cf2e111312abb453f67076629e863743ed600dc94fee16b71564ad9064f84ea6c08652f0b87a3267c96cb849d07d50fa00d7aa7d4b5384813a9e88b01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xace18da0b36889d3ac75f30f42700bcddd94dd5c'
  at: 12335882
  is: '0x000000000000000000000000543876ba00e50757ff0d5d00ebc24456b8182c6c'
  says: one block earlier, the last creation's exact call, with its refund signature, passes
  for:
  - evidence-2
  - what
- id: last-empty
  call: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  data: '0xbcbdc83d00000000000000000000000089e1644173f07a0f6a9dba9f028e7a856df9bc2d000000000000000000000000dec1c7a7b5930871ddff751a0e07247a67f4a70700000000000000000000000056a0bfa47b4c61bd063fadf6ac1fbf06db79a74fbdd2605ba8f53f1efc1aaa0b1a4b02b3a187e87af72ca61e3cffcdc6496a67f00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000004e83d539894000000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000564f84ea6c08652f0b87a3267c96cb849d07d50fa00d7aa7d4b5384813a9e88b01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xace18da0b36889d3ac75f30f42700bcddd94dd5c'
  at: 12335882
  reverts_with: 'Utils: ecrecover returned 0'
  says: the same call with a signature that recovers nobody reverts
  for:
  - evidence-2
  - justification
  - what
- id: last-no-refund
  call: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  data: '0xbcbdc83d00000000000000000000000089e1644173f07a0f6a9dba9f028e7a856df9bc2d000000000000000000000000dec1c7a7b5930871ddff751a0e07247a67f4a70700000000000000000000000056a0bfa47b4c61bd063fadf6ac1fbf06db79a74fbdd2605ba8f53f1efc1aaa0b1a4b02b3a187e87af72ca61e3cffcdc6496a67f000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000564f84ea6c08652f0b87a3267c96cb849d07d50fa00d7aa7d4b5384813a9e88b01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xace18da0b36889d3ac75f30f42700bcddd94dd5c'
  at: 12335882
  is: '0x000000000000000000000000543876ba00e50757ff0d5d00ebc24456b8182c6c'
  says: with the refund set to zero, that empty signature no longer matters and the wallet is created
  for:
  - action
  - justification
  - what
- id: other-sender
  call: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  data: '0xbcbdc83d00000000000000000000000089e1644173f07a0f6a9dba9f028e7a856df9bc2d000000000000000000000000dec1c7a7b5930871ddff751a0e07247a67f4a70700000000000000000000000056a0bfa47b4c61bd063fadf6ac1fbf06db79a74fbdd2605ba8f53f1efc1aaa0b1a4b02b3a187e87af72ca61e3cffcdc6496a67f00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000004e83d539894000000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041e2932099cf2e111312abb453f67076629e863743ed600dc94fee16b71564ad9064f84ea6c08652f0b87a3267c96cb849d07d50fa00d7aa7d4b5384813a9e88b01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000d00d'
  at: 12335882
  reverts_with: 'M: Must be manager'
  says: the same call from an account that is not a manager reverts
  for:
  - what
- id: nonce-now
  nonce: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  is: 3
  says: the factory has created two wallets by the block
  for:
  - notes
- id: nonce-before
  nonce: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  is: 2
  at: 12335882
  says: the second and last is the one at block 12,335,883
  for:
  - evidence-2
  - notes
- id: open-now
  call: '0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661'
  data: '0xbcbdc83d00000000000000000000000089e1644173f07a0f6a9dba9f028e7a856df9bc2d000000000000000000000000dec1c7a7b5930871ddff751a0e07247a67f4a70700000000000000000000000056a0bfa47b4c61bd063fadf6ac1fbf06db79a74f000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee00000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000041e2932099cf2e111312abb453f67076629e863743ed600dc94fee16b71564ad9064f84ea6c08652f0b87a3267c96cb849d07d50fa00d7aa7d4b5384813a9e88b01b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xace18da0b36889d3ac75f30f42700bcddd94dd5c'
  is: '0x000000000000000000000000e6380d8a1a5d902c95d2e679e739393ee6175547'
  says: at the block, that manager can still create a new wallet
  for:
  - notes
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a40a-ea78-720e-aaf3-635a2e15046e, Amazon Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The last creation replays with its refund signature, reverts on empty recovery, and passes with a zero refund; the live manager can still create a wallet, and the fixed refundAddress is the third party that loses."
  claims: "4a708b5b65ad6acac0f4a4281672b6d07ade84394e168eaf15f5d8722ba4efdb"
related:
- walletfactory-1d09a6d1-signed-shortcut-lost
---

## What happens

Argent's wallet factory lets a manager create a wallet that pays a refund if its owner signs it. If the owner's account has real code, that call reverts; the wallet can still be created without a refund. Only a manager sends it, so the owner, who would vouch, is not who loses the refund.

## Evidence

- [validateAndRefund](https://etherscan.io/address/0xfdd15f09b19aaa2a4f18bfa8ba4ef311be553661#code) reverts on an empty recovery and pays the refund only when it equals the owner named in the call.
- [The last wallet creation](https://etherscan.io/tx/0xb987fd03671ba01d9d3e9c4fea5d0a46ded719fb337d630ff3c560ae3c23f3b9), in block 12,335,883, asked for a refund on its owner's signature; with a signature that recovers nobody, the same call reverts.

## Reviewer notes

### Mechanism

createCounterfactualWallet (WalletFactory.sol, lines 80-109) is onlyManager (Managed.sol line 35). It deploys the wallet by CREATE2, configures it, and only when _refundAmount > 0 and the signature is 65 bytes (line 99) calls validateAndRefund (lines 235-260). That recovers the signer of keccak(refundAmount, refundToken) through Utils.recoverSigner, which requires a non-zero result (Utils.sol line 47), and pays refundAddress from the new wallet when the signer equals _owner (lines 249-251). A different non-zero signer just skips the refund. Under EIP-8151 an owner with real code recovers to zero, so the whole creation with a refund reverts; the same call with a zero refund or no signature creates the same wallet, since the salt (line 210) does not include the refund. The owner's account is never called by this path, and only a manager sends it, so a vouch needs the owner's code to run first in the manager's transaction; the party that loses is the refund recipient, not the signer.

This factory has created two wallets, the last in block 12,335,883 with a refund on the owner's signature, and none since. It is dormant, not closed: the same manager can still create a wallet at the block.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Ruled out: entry only by the owner's signature: the same wallet is created without any signature when the refund is zero or the signature is not 65 bytes (line 99), as the last creation shows when it is run again with no refund, so this is a lost signed shortcut.
- Ruled out: an ERC-1271 or code-size path for an owner with code: validateAndRefund has none (lines 235-260).
- Ruled out: a signature checked later after another party acted on it: the signature is checked in the same call that uses it, and a revert undoes the creation.
- Ruled out: something that fails with nobody migrating: recoverSigner forwards all gas to the precompile.
- Ruled out: a sweep of what the factory holds: its verified code has no function that moves ETH or tokens out of the factory itself; invokeWallet calls only the new wallet.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: #4279: filed as a dormant copy of walletfactory-1d09a6d1-signed-shortcut-lost, whose card gives the path; its state and its last creation were read here.
