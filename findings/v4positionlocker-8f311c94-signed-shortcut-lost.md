---
id: v4positionlocker-8f311c94-signed-shortcut-lost
format: 2
title: Unused locker's signed rebalances stop if its keeper's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the keeper's account takes real code; the keeper, an operator, can still rebalance
  by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  name: V4PositionLocker
  code: verified
  code_url: https://etherscan.io/address/0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6#code
  copies: 2
  family: 6fdf43a54d0c1c94b72407b3c0c50db8
  upgradeable: 'no'
  admin: '0xbb1ff12a4a7fe05de23fecd553433bdd92d44910'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the keeper key with setAiSigner, or have the keeper rebalance by direct call, before its account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  file: contracts/V4PositionLocker.sol
  line: 1167
  has: address recovered = ecrecover(ethHash, v, r, s);
  says: the plan signature is recovered with Solidity's ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  file: contracts/V4PositionLocker.sol
  line: 1168
  has: return recovered != address(0) && recovered == expected;
  says: a zero recovery, or any address but the stored key, fails the check
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  file: contracts/V4PositionLocker.sol
  line: 1117
  has: if (!_verifyPlanSig(plan, signature, signer)) revert InvalidSigner();
  says: a failed check reverts the signed rebalance with InvalidSigner
  for:
  - evidence-1
  - justification
  - what
- id: signed
  source: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  file: contracts/V4PositionLocker.sol
  lines:
  - 1110
  - 1113
  has: ) external payable nonReentrant {
  says: rebalanceLockedSigned has no caller check, so anyone may submit a signed plan
  for:
  - what
- id: signedrun
  source: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  file: contracts/V4PositionLocker.sol
  line: 1123
  has: _doRebalanceLocked(
  says: the signed path runs the shared rebalance
  for:
  - evidence-2
  - what
- id: direct
  source: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  file: contracts/V4PositionLocker.sol
  line: 1048
  has: ) external payable nonReentrant onlyOwnerOrOperator {
  says: rebalanceLocked is open to the owner and operators without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: directrun
  source: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  file: contracts/V4PositionLocker.sol
  line: 1049
  has: _doRebalanceLocked(burnTokenId, mintedTokenIds, poolKeyEnc, unlockData, deadline);
  says: the direct path runs the same shared rebalance
  for:
  - evidence-2
  - justification
  - what
- id: opmod
  source: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  file: contracts/V4PositionLocker.sol
  line: 350
  has: if (msg.sender != owner && !isOperator[msg.sender]) revert NotAuthorized();
  says: operators and the owner pass the direct path's gate
  for:
  - evidence-2
  - justification
  - what
- id: setter
  source: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  file: contracts/V4PositionLocker.sol
  lines:
  - 1088
  - 1091
  has: aiSigner = newSigner;
  says: setAiSigner, owner-only, replaces the signing key
  for:
  - action
- id: ownermod
  source: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  file: contracts/V4PositionLocker.sol
  line: 14
  has: if (msg.sender != owner) revert OnlyOwner();
  says: owner-only functions check the stored owner
  for:
  - action
- id: keeper
  source: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  file: contracts/V4PositionLocker.sol
  line: 1055
  has: The owner sets `aiSigner` to the keeper's signing key.
  says: the signing key is the team's keeper key
  for:
  - action
  - what
- id: needlock
  source: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  file: contracts/V4PositionLocker.sol
  line: 1182
  has: if (!isLocked[burnTokenId]) revert NotLocked();
  says: a rebalance needs a locked position
  for:
  - notes
- id: needfrozen
  source: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  file: contracts/V4PositionLocker.sol
  line: 1186
  has: if (!launchTickFrozen) revert LaunchTickUnset();
  says: a rebalance needs the launch tick frozen
  for:
  - notes
- id: freeze
  source: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  file: contracts/V4PositionLocker.sol
  lines:
  - 1277
  - 1281
  has: launchTickFrozen = true;
  says: freezeLaunchTick, owner-only, freezes the launch tick
  for:
  - notes
- id: receive
  source: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  file: contracts/V4PositionLocker.sol
  line: 451
  has: if (msg.sender != positionManager) revert OnlyPmNft();
  says: positions are locked when the position manager sends one in
  for:
  - notes
- id: firstlock
  source: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  file: contracts/V4PositionLocker.sol
  lines:
  - 458
  - 459
  has: migrationTimestamp = uint64(block.timestamp);
  says: the first position received sets migrationTimestamp
  for:
  - what
- id: owner
  call: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  fn: owner()(address)
  is: '0xbb1ff12a4a7fe05de23fecd553433bdd92d44910'
  says: the owner at the block
  for:
  - action
- id: ownercode
  code: '0xbb1ff12a4a7fe05de23fecd553433bdd92d44910'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0xbb1ff12a4a7fe05de23fecd553433bdd92d44910'
  is: 1989
  says: the owner has sent 1,989 transactions
  for:
  - action
- id: signer
  call: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  fn: aiSigner()(address)
  is: '0x13af1ac74bca686bd2c79a6c0036679f44013fc2'
  says: the stored signing key at the block
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x13af1ac74bca686bd2c79a6c0036679f44013fc2'
  is: empty
  says: the signing key's account has no code
  for:
  - notes
- id: signernonce
  nonce: '0x13af1ac74bca686bd2c79a6c0036679f44013fc2'
  is: 36
  says: the signing key's account has sent 36 transactions
  for:
  - notes
- id: signerop
  call: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  fn: isOperator(address)(bool)
  args:
  - '0x13af1ac74bca686bd2c79a6c0036679f44013fc2'
  is: 'true'
  says: the signing key is also an operator here
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signedcount
  call: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  fn: aiSignerNonce()(uint256)
  is: '0'
  says: no signed plan was ever accepted here
  for:
  - what
- id: locked
  call: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  fn: lockedTokenIdsLength()(uint256)
  is: '0'
  says: no position is locked at the block
  for:
  - what
- id: frozen
  call: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  fn: launchTickFrozen()(bool)
  is: 'false'
  says: the launch tick is not frozen
  for:
  - notes
- id: never
  call: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  fn: migrationTimestamp()(uint64)
  is: '0'
  says: no position was ever received
  for:
  - what
- id: before
  code: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  is: empty
  at: 25114913
  says: no code at block 25,114,913
  for:
  - what
- id: deployed
  code: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  is: contract
  bytes: 24530
  at: 25114914
  says: the locker was deployed at block 25,114,914
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  is: '0'
  says: the locker holds no ETH
  for:
  - notes
- id: nfts
  call: '0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  is: '0'
  says: the locker holds no position NFT
  for:
  - notes
- id: pm
  call: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  fn: positionManager()(address)
  is: '0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e'
  says: the position manager this locker accepts
  for:
  - notes
- id: c-before
  code: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  is: empty
  at: 25115982
  says: no code at the second locker at block 25,115,982
  for:
  - what
- id: c-deployed
  code: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  is: contract
  bytes: 24530
  at: 25115983
  says: the second locker appeared at block 25,115,983 with code of the same size
  for:
  - what
- id: c-owner
  call: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  fn: owner()(address)
  is: '0xbb1ff12a4a7fe05de23fecd553433bdd92d44910'
  says: the second locker has the same owner
  for:
  - what
- id: c-signer
  call: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  fn: aiSigner()(address)
  is: '0x13af1ac74bca686bd2c79a6c0036679f44013fc2'
  says: the second locker trusts the same signing key
  for:
  - notes
- id: c-locked
  call: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  fn: lockedTokenIdsLength()(uint256)
  is: '26'
  says: the second locker holds 26 locked positions
  for:
  - what
- id: c-signed
  call: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  fn: aiSignerNonce()(uint256)
  is: '29'
  says: the second locker accepted 29 signed plans
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-8f311c94, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: V4PositionLocker (first locker): signed rebalance plans need the keeper key 0x13af, which is also
    an operator and can call rebalanceLocked directly (same _doRebalanceLocked), so a keeper with code loses only
    the signed shortcut (InvalidSigner). Moved from PQ-17 to PQ-19 under ''Choosing between patterns'' step 3. Dormant:
    never received a position (aiSignerNonce 0); the owner moved on to a second locker. INFORMATIONAL, liveness.
    The refuter agreed. No corrections. Lead: second locker 0x1e07ea74f31c1d6aff034bdacd27831d7469e84e (26 positions,
    same key) has no row.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned reads confirm ECDSA-only signed rebalances, the keeper's surviving direct path, and restartable dormancy; no duplicate is listed."
  claims: "c57336b3b0187d35debefdf73d8d9f2751edb669d3dec24a3895f724a9ab6272"
related: []
---

## What happens

Anyone may submit a rebalance signed by the stored keeper key; the keeper, an operator, can also do it directly. Unused: nothing locked since deployment at block 25,114,914; the owner runs another locker. A keeper account with real code gets signed plans refused; an EIP-7702 delegation still works.

## Evidence

- [rebalanceLockedSigned](https://etherscan.io/address/0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6#code) reverts with InvalidSigner unless ecrecover returns the stored aiSigner.
- [rebalanceLocked](https://etherscan.io/address/0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6#code) runs the same rebalance for the owner or an operator; the keeper key is an operator.

## Reviewer notes

### Mechanism

rebalanceLockedSigned (lines 1110-1127) is open to anyone: it loads aiSigner, requires the current aiSignerNonce, and calls _verifyPlanSig (lines 1133-1169), which recovers the eth-signed plan hash with Solidity's ecrecover and returns true only for a non-zero result equal to aiSigner; otherwise it reverts with InvalidSigner (line 1117). Under EIP-8151 a key whose account has real code recovers as zero, so every signed plan reverts with InvalidSigner. rebalanceLocked (lines 1042-1049) runs the same _doRebalanceLocked for the owner or an operator with no signature, and the key 0x13af...3fc2 (no code, 36 transactions) is an operator. setAiSigner (owner-only, lines 1088-1092) replaces the key; the owner 0xbb1f...4910 has no code and 1,989 transactions. At the block the path is dormant: _doRebalanceLocked needs a locked position (line 1182) and a frozen launch tick (line 1186); none is locked, the tick is not frozen, migrationTimestamp is 0 so no position was ever received (lines 458-459), and aiSignerNonce is 0. The owner can still freeze the tick (lines 1277-1281) and a position can arrive through the position manager (line 451), so it can restart. The same owner runs a second locker at 0x1e07...a84e with the same key, 26 positions and 29 accepted plans.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a key-rotation notice: the key holder is an operator, and rebalanceLocked does the same rebalance by direct call (lines 1042-1049, 350).
- Ruled out: an ERC-1271 path for a key with code: _verifyPlanSig (lines 1133-1169) only runs ecrecover.
- Ruled out: breaks by itself: the recovery is Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: path closed for good: the owner is a live account and can still freeze the launch tick, and positions can still be locked, so the path can restart.
- Ruled out: not in use as a removal: this is a standalone contract, not implementation code; it is dormant, not retired for good.
- Ruled out: value at stake here: the locker holds no ETH and no position NFT at the block.
- Ruled out: the second locker 0x1e07ea74f31c1d6aff034bdacd27831d7469e84e trusts the same key and is in use; it is not claimed here and needs its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
