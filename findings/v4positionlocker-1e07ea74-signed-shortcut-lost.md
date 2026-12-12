---
id: v4positionlocker-1e07ea74-signed-shortcut-lost
format: 2
title: LP locker's signed rebalances stop if its keeper's account takes real code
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
  address: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  name: V4PositionLocker
  code: verified
  code_url: https://etherscan.io/address/0x1e07ea74f31c1d6aff034bdacd27831d7469e84e#code
  copies: 1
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
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: address recovered = ecrecover(ethHash, v, r, s);
  says: the plan signature is recovered with Solidity's ecrecover
  line: 1167
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: return recovered != address(0) && recovered == expected;
  says: a zero recovery, or any address but the stored key, fails the check
  line: 1168
  for:
  - evidence-1
  - justification
  - what
- id: revert
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: if (!_verifyPlanSig(plan, signature, signer)) revert InvalidSigner();
  says: a failed check reverts the signed rebalance with InvalidSigner
  line: 1117
  for:
  - evidence-1
  - justification
  - what
- id: signed
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: ) external payable nonReentrant {
  says: rebalanceLockedSigned has no caller check, so anyone may submit a signed plan
  lines:
  - 1110
  - 1113
  for:
  - what
- id: signedrun
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: _doRebalanceLocked(
  says: the signed path runs the shared rebalance
  line: 1123
  for:
  - evidence-2
  - what
- id: nonceinc
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: unchecked { aiSignerNonce = plan.nonce + 1; }
  says: each accepted signed plan raises aiSignerNonce by one
  line: 1121
  for:
  - what
- id: direct
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: ) external payable nonReentrant onlyOwnerOrOperator {
  says: rebalanceLocked is open to the owner and operators without a signature
  line: 1048
  for:
  - action
  - evidence-2
  - justification
  - what
- id: directrun
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: _doRebalanceLocked(burnTokenId, mintedTokenIds, poolKeyEnc, unlockData, deadline);
  says: the direct path runs the same shared rebalance
  line: 1049
  for:
  - action
  - evidence-2
  - justification
  - what
- id: opmod
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: if (msg.sender != owner && !isOperator[msg.sender]) revert NotAuthorized();
  says: operators and the owner pass the direct path's gate
  line: 350
  for:
  - evidence-2
  - justification
  - what
- id: bounty
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: '(bool bok,) = msg.sender.call{value: bountyWei}("");'
  says: the rebalance bounty goes to whoever calls, on either path
  line: 1227
  for:
  - notes
- id: setter
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: aiSigner = newSigner;
  says: setAiSigner, owner-only, replaces the signing key
  lines:
  - 1088
  - 1091
  for:
  - action
- id: ownermod
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: if (msg.sender != owner) revert OnlyOwner();
  says: owner-only functions check the stored owner
  line: 14
  for:
  - action
- id: keeper
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: The owner sets `aiSigner` to the keeper's signing key.
  says: the signing key is the team's keeper key
  line: 1055
  for:
  - action
  - what
- id: needlock
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: if (!isLocked[burnTokenId]) revert NotLocked();
  says: a rebalance needs a locked position
  line: 1182
  for:
  - notes
- id: needwd
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: if (principalWithdrawn) revert PostWithdraw();
  says: a rebalance stops once the principal is withdrawn
  line: 1183
  for:
  - what
- id: needfrozen
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: if (!launchTickFrozen) revert LaunchTickUnset();
  says: a rebalance needs the launch tick frozen
  line: 1186
  for:
  - what
- id: lockactive
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: if (block.timestamp < unlockAt) revert LockActive();
  says: the principal cannot be withdrawn before unlockAt
  line: 1404
  for:
  - what
- id: wdowner
  source: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  file: contracts/V4PositionLocker.sol
  has: function withdrawPrincipal(address to) external nonReentrant onlyOwner {
  says: only the owner withdraws the locked principal
  line: 1401
  for:
  - notes
- id: owner
  call: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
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
  call: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  fn: aiSigner()(address)
  is: '0x13af1ac74bca686bd2c79a6c0036679f44013fc2'
  says: the stored signing key at the block
  for:
  - evidence-1
  - justification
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
  call: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  fn: isOperator(address)(bool)
  is: 'true'
  says: the signing key is also an operator here
  args:
  - '0x13af1ac74bca686bd2c79a6c0036679f44013fc2'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signedcount
  call: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  fn: aiSignerNonce()(uint256)
  is: '29'
  says: 29 signed plans were accepted here
  for:
  - what
- id: locked
  call: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  fn: lockedTokenIdsLength()(uint256)
  is: '26'
  says: 26 positions are locked at the block
  for:
  - what
- id: frozen
  call: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  fn: launchTickFrozen()(bool)
  is: 'true'
  says: the launch tick is frozen
  for:
  - what
- id: notwd
  call: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  fn: principalWithdrawn()(bool)
  is: 'false'
  says: the principal has not been withdrawn
  for:
  - what
- id: sv
  call: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  fn: stateView()(address)
  is: '0x7ffe42c4a5deea5b0fec41c94c136cf115597227'
  says: the pool-state reader is set
  for:
  - notes
- id: unlockat
  call: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  fn: unlockAt()(uint256)
  is: '1810569820'
  says: the lock ends at timestamp 1,810,569,820
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: '1794969479'
  says: the block's timestamp is 1,794,969,479, before unlockAt
  for:
  - what
- id: pm
  call: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  fn: positionManager()(address)
  is: '0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e'
  says: the position manager this locker accepts
  for:
  - notes
- id: nfts
  call: '0xbd216513d74c8cf14cf4747e6aaa6420ff64ee9e'
  fn: balanceOf(address)(uint256)
  is: '26'
  says: the locker holds 26 position NFTs
  args:
  - '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  is: '0'
  says: the locker holds no ETH
  args:
  - '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  for:
  - notes
- id: before
  code: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  is: empty
  at: 25115982
  says: no code at block 25,115,982
  for:
  - notes
- id: deployed
  code: '0x1e07ea74f31c1d6aff034bdacd27831d7469e84e'
  is: contract
  bytes: 24530
  at: 25115983
  says: the locker was deployed at block 25,115,983
  for:
  - notes
- id: o-locked
  call: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  fn: lockedTokenIdsLength()(uint256)
  is: '0'
  says: the owner's other locker holds no position
  for:
  - notes
- id: o-signer
  call: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  fn: aiSigner()(address)
  is: '0x13af1ac74bca686bd2c79a6c0036679f44013fc2'
  says: the owner's other locker trusts the same signing key
  for:
  - notes
- id: o-owner
  call: '0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6'
  fn: owner()(address)
  is: '0xbb1ff12a4a7fe05de23fecd553433bdd92d44910'
  says: the other locker has the same owner
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1e07ea74, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: V4PositionLocker 0x1e07 (added in review, sibling of 0x8f31): signed rebalances recover the keeper
    key 0x13af with ecrecover only and revert InvalidSigner on a zero recovery; that key is also an operator and
    can do the same rebalance through rebalanceLocked by direct call (both call _doRebalanceLocked with the same
    values), so PQ-19 (signed-shortcut-lost), as the sibling card. Live: 26 position NFTs locked; 29 signed plans
    landed in blocks 25,117,602-25,117,934. The NFTs leave only through the owner-only withdrawPrincipal. INFORMATIONAL,
    liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned-block checks support the live signed rebalance, 29 accepted plans, and keeper's surviving direct path, matching PQ-19; no duplicate is filed."
  claims: "262af540212566b04f6d4f83fe7d04843a17ff8e5e0f65d2ddabc8ded0e6913d"
related: []
---

## What happens

Anyone may submit a keeper-signed rebalance of its 26 locked positions; the keeper, an operator, can also rebalance directly. In use: it has accepted 29 signed plans and its principal is still locked. A keeper account with real code gets signed plans refused; an EIP-7702 delegation still works.

## Evidence

- [rebalanceLockedSigned](https://etherscan.io/address/0x1e07ea74f31c1d6aff034bdacd27831d7469e84e#code) reverts with InvalidSigner unless ecrecover returns the stored aiSigner.
- [rebalanceLocked](https://etherscan.io/address/0x1e07ea74f31c1d6aff034bdacd27831d7469e84e#code) runs the same rebalance for the owner or an operator; the keeper key is an operator.

## Reviewer notes

### Mechanism

rebalanceLockedSigned (lines 1110-1127) is open to anyone: it loads aiSigner, requires the current aiSignerNonce, and calls _verifyPlanSig (lines 1133-1169), which recovers the eth-signed plan hash with Solidity's ecrecover and returns true only for a non-zero result equal to aiSigner; otherwise it reverts with InvalidSigner (line 1117). Under EIP-8151 a key whose account has real code recovers as zero, so every signed plan reverts with InvalidSigner. rebalanceLocked (lines 1042-1049) runs the same _doRebalanceLocked, bounty to the caller included (line 1227), for the owner or an operator with no signature, and the key 0x13af...3fc2 (no code, 36 transactions) is an operator. setAiSigner (owner-only, lines 1088-1092) replaces the key; the owner 0xbb1f...4910 has no code and 1,989 transactions. At the block the locker holds 26 locked position NFTs, the launch tick is frozen, the principal is not withdrawn and unlockAt (1,810,569,820) is after the block's timestamp (1,794,969,479); aiSignerNonce is 29, so 29 signed plans have been accepted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a key-rotation notice: the key holder is an operator, and rebalanceLocked does the same rebalance by direct call (lines 1042-1049, 350), with the same bounty to the caller (line 1227).
- Ruled out: an ERC-1271 path for a key with code: _verifyPlanSig (lines 1133-1169) only runs ecrecover.
- Ruled out: breaks by itself: the recovery is Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: path closed or dormant: the signing key is set, the launch tick is frozen, 26 positions are locked and the principal is not withdrawn at the block.
- Ruled out: a removal: this is a standalone contract in use, not implementation code.
- Ruled out: whose value: the principal goes only to the owner (withdrawPrincipal, line 1401), but harvested fees are split to a dividend vault whose holders this review did not read, so whose is left open.
- Ruled out: the owner's other locker 0x8f311c9464d9a8150d3dec7a5cb6cefc99b07ff6 trusts the same key and holds no position; it has its own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
