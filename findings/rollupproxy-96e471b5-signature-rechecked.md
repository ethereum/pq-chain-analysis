---
id: rollupproxy-96e471b5-signature-rechecked
format: 2
title: Habitat rollup challenges replay signatures a migrated signer voids
status: confirmed
severity: HIGH
justification: A signer with real code voids the challenge replaying its transaction; the manager can upgrade the implementation.
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-20
block: 26672000
contract:
  address: "0x96e471b5945373de238963b4e032d3574be4d195"
  name: "RollupProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x96e471b5945373de238963b4e032d3574be4d195#code
  proxy_of: "0xa0542eb5672572cf5e95bc06caff92b333eb6b43"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc97f82c80df57c34e84491c0eda050ba924d7429"
value:
  usd: 577
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Upgrade the challenge implementation so a replayed transaction does not depend on a recoverable ECDSA signer.
evidence_level: source
checks:
- id: recover
  source: '0xa0542eb5672572cf5e95bc06caff92b333eb6b43'
  file: HabitatV1Challenge.sol
  lines:
  - 94
  - 97
  has: success := staticcall(gas(), 1, 0, 128, 128, 32) // functionSig mstore(352, 0x11d4aec1) mstore(384, mload(128))
  says: the challenge handler recovers a transfer's signer with ecrecover and passes it as the handler's first argument
  for:
  - what
  - evidence-1
  - justification
- id: handler
  source: '0xa0542eb5672572cf5e95bc06caff92b333eb6b43'
  file: HabitatWallet.sol
  lines:
  - 124
  - 127
  has: function onTransferToken (address msgSender, uint256 nonce, address token, address to, uint256 value) external { HabitatBase._commonChecks(); HabitatBase._checkUpdateNonce(msgSender, nonce); _transferToken(token, msgSender, to, value);
  says: the replayed transfer requires the recovered signer's nonce and moves its tokens
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: challenge-call
  source: '0xa0542eb5672572cf5e95bc06caff92b333eb6b43'
  file: NutBerryCore.sol
  lines:
  - 423
  - 424
  has: let success := callcode(gas(), challengeHandler, 0, 156, add(calldatasize(), 64), 0, 32) if iszero(success) {
  says: the challenge runs the handler in its own context and checks whether it failed
  for:
  - what
  - justification
- id: challenge-revert
  source: '0xa0542eb5672572cf5e95bc06caff92b333eb6b43'
  file: NutBerryCore.sol
  lines:
  - 430
  - 431
  has: // For simplicity, just revert now. This situation can be resolved via chain governance. revert(0, 0)
  says: a failed handler call reverts the challenge
  for:
  - what
  - evidence-2
  - justification
- id: finalize
  source: '0xa0542eb5672572cf5e95bc06caff92b333eb6b43'
  file: NutBerryCore.sol
  lines:
  - 483
  - 486
  has: function finalizeSolution () external { if (_challengeOffset() != 0) { revert(); }
  says: a part-finished challenge blocks finalization
  for:
  - what
  - justification
- id: finalize-target
  source: '0xa0542eb5672572cf5e95bc06caff92b333eb6b43'
  file: NutBerryCore.sol
  lines:
  - 523
  - 526
  has: let finalizationTarget := shr(1, sload(k)) if or( lt( number(), finalizationTarget ), iszero(finalizationTarget) ) {
  says: finalization needs only the inspection period to have passed, not a successful challenge
  for:
  - what
  - justification
- id: manager
  source: '0xa0542eb5672572cf5e95bc06caff92b333eb6b43'
  file: HabitatV1.sol
  lines:
  - 54
  - 56
  has: function ROLLUP_MANAGER () public virtual override pure returns (address) { // Habitat multisig - will be replaced by the community governance proxy in the future return 0xc97f82c80DF57c34E84491C0EDa050BA924D7429;
  says: the rollup's manager is 0xc97f…
  for:
  - admin
  - justification
  - notes
- id: upgrade
  source: '0xa0542eb5672572cf5e95bc06caff92b333eb6b43'
  file: UpgradableRollup.sol
  lines:
  - 18
  - 22
  has: function upgradeRollup (address newImplementation) external { require(msg.sender == ROLLUP_MANAGER()); assembly { // uint256(-1) - stores the contract address to delegate calls to (RollupProxy) sstore(not(returndatasize()), newImplementation)
  says: the manager can replace the implementation the proxy runs
  for:
  - upgradeable
  - action
  - justification
  - notes
- id: impl
  storage: '0x96e471b5945373de238963b4e032d3574be4d195'
  slot: '0xffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  is: '0xa0542eb5672572cf5e95bc06caff92b333eb6b43'
  says: the proxy's implementation slot holds the verified HabitatV1 implementation
  for:
  - proxy_of
  - notes
- id: manager-path
  call: '0xc97f82c80df57c34e84491c0eda050ba924d7429'
  data: '0x4dc326f10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000beef'
  from: '0x26a76f4fe7a21160274d060acb209f515f35429c'
  override:
    '0x000000000000000000000000000000000000beef':
      code: '0x60246030600039600060006024600060007396e471b5945373de238963b4e032d3574be4d1955af160005260206000f3659675d70000000000000000000000001f2878d778f7619aa786ebbae6cf66c56632399c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the manager account can run a helper through the manager proxy, and the helper's upgradeRollup call succeeds
  for:
  - justification
  - notes
- id: manager-code
  code: '0xc97f82c80df57c34e84491c0eda050ba924d7429'
  is: contract
  bytes: 170
  says: the rollup manager is a 170-byte proxy contract
  for:
  - notes
- id: manager-master
  call: '0xc97f82c80df57c34e84491c0eda050ba924d7429'
  data: '0xa619486e'
  is: '0x00000000000000000000000009afae029d38b76a330a1bdee84f6e03a4979359'
  says: the manager proxy's master copy is 0x09afae…
  for:
  - notes
- id: proxy-delegates
  source: '0x96e471b5945373de238963b4e032d3574be4d195'
  file: RollupProxy.sol
  lines:
  - 27
  - 29
  has: let success := delegatecall( gas(), sload(not(returndatasize())),
  says: the proxy delegates to the implementation in slot -1
  for:
  - notes
- id: offset
  storage: '0x96e471b5945373de238963b4e032d3574be4d195'
  slot: '0xd733644cc0b916a23c558a3a2815e430d2373e6f5bf71acb729373a0dd995878'
  is: 96
  says: a challenge is part-finished at the block
  for:
  - notes
- id: finalized
  call: '0x96e471b5945373de238963b4e032d3574be4d195'
  fn: finalizedHeight()(uint256)
  is: 293
  says: the rollup has finalized 293 blocks
  for:
  - notes
- id: pending
  call: '0x96e471b5945373de238963b4e032d3574be4d195'
  fn: pendingHeight()(uint256)
  is: 294
  says: block 294 is the pending block
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96e471b5945373de238963b4e032d3574be4d195'
  is: 367583080974239654
  says: the proxy holds 0.3676 WETH
  for:
  - evidence-3
  - notes
- id: crv
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96e471b5945373de238963b4e032d3574be4d195'
  is: 10000000000000000
  says: the proxy holds 0.01 CRV
  for:
  - evidence-3
  - notes
- id: deposit
  source: '0xa0542eb5672572cf5e95bc06caff92b333eb6b43'
  file: NutBerryTokenBridge.sol
  lines:
  - 92
  - 100
  has: // transferFrom mstore(0, 0x23b872dd) mstore(32, caller()) mstore(64, address()) mstore(96, amountOrId) let success := call(gas(), token, 0, 28, 100, 0, 32)
  says: deposits pull the caller's tokens into the rollup, so the balance is users' money
  for:
  - whose
- id: last-tx
  tx: '0x8620a13517da1f2c96b2f94dae27a0c3feb87c520cc9b9f90b1b179acea0621e'
  to: '0x722122df12d4e14e13ac3b6895a86e84145b6967'
  ok: true
  says: the manager's caller's last outgoing transaction is from 2021-12-01
  for:
  - notes
- id: nonce-2021
  nonce: '0x26a76f4fe7a21160274d060acb209f515f35429c'
  is: 28
  at: 13721804
  says: the manager's caller had made 28 transactions by the end of 2021-12-01
  for:
  - notes
- id: nonce-block
  nonce: '0x26a76f4fe7a21160274d060acb209f515f35429c'
  is: 28
  says: the manager's caller has sent nothing between 2021-12-01 and the block
  for:
  - notes
sources:
- who: "skylenet:T-01a293a0-21cc-72b7-bd91-fee64605f0dd, Amazon Ergo"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A challenge replays users' signed transactions and recovers each signer (recover, handler); a signer with real code makes the replay and so the challenge revert (challenge-revert), letting a fraudulent solution finalize (finalize). The live manager can upgrade the implementation (manager, upgrade, manager-path), a simple update: LOW voided-by-migration. Every check re-ran ok at block 26,672,000."
  claims: "3eab9b59217ce0bd9c57ab9f7b062f95b968261505380c72be8499b4a8928f0d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R4: a migrated user makes the challenge revert, so a false block stands or funds lock; only the manager's upgrade prevents it, and its caller's key is presumed live (manager-path). Every check re-ran."
  claims: "17bb8d137acde897539768181ffe9980f19aef049bc7564bf121f6970b0ab2ef"
related: []
---

## What happens

This rollup holds users' L1 tokens. A challenge replays a block's user-signed transactions and recovers each signer. If a signer's account has real code, the recovery returns nothing and the replayed transaction reverts, so the challenge cannot finish and a fraudulent solution can finalize.

## Evidence

- The [challenge handler](https://etherscan.io/address/0xa0542eb5672572cf5e95bc06caff92b333eb6b43#code) recovers a transfer's signer with ecrecover and passes it to the handler.
- The [wallet handler](https://etherscan.io/address/0xa0542eb5672572cf5e95bc06caff92b333eb6b43#code) spends the recovered signer's tokens, and a failed handler call reverts the challenge.
- The [rollup proxy](https://etherscan.io/address/0x96e471b5945373de238963b4e032d3574be4d195) holds 0.3676 WETH and 0.01 CRV.

## Reviewer notes

### Mechanism

`challenge()` (NutBerryCore.sol lines 387-451) checks the supplied block against its stored hash and callcodes the implementation's `onChallenge`. `_parseTransaction` in HabitatV1Challenge.sol (lines 90-97 for a transfer) builds the EIP-712 digest, calls the ecrecover precompile, and passes the recovered address as the first argument to `onTransferToken`. HabitatWallet.sol lines 124-127 requires that address's nonce and moves its tokens. Under EIP-8151 an account with real code recovers to no address, so the handler reverts; the challenge reverts at NutBerryCore.sol lines 423-431 and the offset stays where it was. If the offset is zero, `finalizeSolution` (lines 483-526) finalizes the submitted solution after the inspection period without a successful challenge, so a fraudulent solution stands. If a challenge is part-finished, its non-zero offset blocks `finalizeSolution` and the rollup's funds stay locked. The rollup manager can replace the implementation (UpgradableRollup.sol lines 18-24).

Rated HIGH (R4, the owner, 2026-12-25): a fraudulent solution can finalize and funds lock without the update.

### Checks

- At block 26,672,000 the proxy reports finalizedHeight 293 and pendingHeight 294, and the challenge offset is 96: a challenge is part-finished.
- The proxy's slot -1 holds 0xa0542eb5…, the verified HabitatV1 implementation; the proxy delegates to it (RollupProxy.sol lines 20-32).
- Manager path: ROLLUP_MANAGER is 0xc97f…, a 170-byte proxy whose slot 0 holds 0x09afae…; that contract's allowed caller 0x26a76f4f… can run a helper through it, and the helper's upgradeRollup call returns success (the manager-path check).
- Ruled out: a challenge succeeding without the signer's recovery: the handler requires the recovered address's nonce and moves that address's tokens.
- Value at block 26,672,000: 0.3676 WETH and 0.01 CRV, $577.
- The upgrade key's last outgoing transaction is 0x8620a13517da1f2c96b2f94dae27a0c3feb87c520cc9b9f90b1b179acea0621e at block 13721804 (2021-12-01); its nonce was 28 by the end of that block and is 28 at this block and at the chain tip, so it has sent nothing since. An admin is unable to act only when that is shown (zero or dead address, renounced, no way to call); nothing shows this key lost, so the upgrade path stands; without it a fraudulent solution can finalize and funds lock, so HIGH under R4.

### History

- 2026-12-20: scaffolded by tools/new_finding.py at block 26672000; mechanism read from the verified implementation and the manager path executed with a state override.
- 2026-12-20: confirmed by parithosh:01a25f3a-cd7a (Zhipu GLM), a reader of another model family: every check re-read at block 26672000 on the node and reproduced; the open question about the upgrade key resolved from the nonce and last-transaction reads (2021-12-01, presumed live).
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): a fraudulent solution can finalize and funds lock without the update.

