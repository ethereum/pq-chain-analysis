---
id: multibridge-589cd66a-signer-key
format: 2
title: "Bridge pays withdrawals on one validator's ECDSA key"
status: confirmed
severity: MEDIUM
justification: "One forged key withdraws what the bridge holds; its admin account can upgrade it or replace the validator."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x589cd66adbe29e010cbe8176efc100fd8fb20868"
  name: "MultiBridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x589cd66adbe29e010cbe8176efc100fd8fb20868#code
  proxy_of: "0x7cdd652ea5a4c332e831746757e0aa150792e8a8"
  copies: 2
  family: '0xb8707d59efd549e04f6e44104be6486206d7da8cff568ef9b3bd70d3ce7f1c35'
  upgradeable: "yes"
  admin: "0x6c27ee5cf052b3b2cafe6b5c3562ba1cebba01ed"
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum signatures on withdrawals, or replace the validator."
evidence_level: source
checks:
- id: deposit
  source: '0x7cdd652ea5a4c332e831746757e0aa150792e8a8'
  file: contracts/MultiBridge.sol
  lines:
  - 135
  - 142
  has: function bridgeDeposit(
  says: the bridge takes token deposits for the other network
  for:
  - what
  - notes
- id: recover
  source: '0x7cdd652ea5a4c332e831746757e0aa150792e8a8'
  file: contracts/MultiBridge.sol
  line: 483
  has: ECDSA.recover(ethSignedHash, signatures[i])
  says: each signature is recovered with ECDSA
  for:
  - what
  - evidence-1
- id: active
  source: '0x7cdd652ea5a4c332e831746757e0aa150792e8a8'
  file: contracts/MultiBridge.sol
  line: 489
  has: if (!$.validators[signer].isActive) revert InvalidValidator(signer);
  says: the recovered address must be an active validator
  for:
  - what
  - evidence-1
- id: pay
  source: '0x7cdd652ea5a4c332e831746757e0aa150792e8a8'
  file: contracts/MultiBridge.sol
  line: 510
  has: IERC20(token).safeTransfer(to, amount);
  says: the bridge then pays the token to the receiver
  for:
  - what
  - evidence-1
- id: need
  call: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  fn: getRequiredSignatures()(uint256)
  is: 1
  says: one signature is enough at the block
  for:
  - what
  - evidence-2
- id: count
  call: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  fn: getValidatorCount()(uint256)
  is: 1
  says: one validator is set
  for:
  - what
  - evidence-2
- id: vset
  call: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  fn: getValidatorSet()(address[])
  is:
  - '0x8a690cb18cc45f0fcd50fb1fcf686b44065a6378'
  says: the validator set holds one account
  for:
  - what
  - evidence-2
  - notes
- id: vactive
  storage: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  slot: '0x8edc5950097ee597689714f5fc9bfdc00145433ef9093220a1ab38e1a9f4e680'
  is: '0x0000000000000000000000018a690cb18cc45f0fcd50fb1fcf686b44065a6378'
  says: the validator is active at the block
  for:
  - what
  - evidence-2
- id: unpaused
  call: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - what
  - notes
- id: wl
  call: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  fn: getWhitelistedTokens()(address[])
  is:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: USDT is the one whitelisted token
  for:
  - what
  - notes
- id: implslot
  storage: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007cdd652ea5a4c332e831746757e0aa150792e8a8'
  says: the implementation behind the proxy
  for:
  - notes
- id: adminslot
  storage: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the proxy admin slot is empty
  for:
  - notes
- id: beaconslot
  storage: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the proxy beacon slot is empty
  for:
  - notes
- id: upgrade
  source: '0x7cdd652ea5a4c332e831746757e0aa150792e8a8'
  file: contracts/MultiBridge.sol
  line: 128
  has: function _authorizeUpgrade(address newImplementation) internal override onlyRole(UPGRADER_ROLE) {}
  says: an upgrade needs the upgrader role
  for:
  - justification
  - action
  - notes
- id: setter
  source: '0x7cdd652ea5a4c332e831746757e0aa150792e8a8'
  file: contracts/MultiBridge.sol
  line: 409
  has: ) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: replacing the validator set needs the default admin role
  for:
  - justification
  - action
  - notes
- id: upgrader
  call: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  - '0x6c27ee5cf052b3b2cafe6b5c3562ba1cebba01ed'
  is: true
  says: the admin account holds the upgrader role
  for:
  - justification
  - action
  - evidence-3
  - admin
  - notes
- id: adminrole
  call: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x6c27ee5cf052b3b2cafe6b5c3562ba1cebba01ed'
  is: true
  says: the admin account holds the default admin role
  for:
  - justification
  - action
  - evidence-3
  - admin
  - notes
- id: admin-code
  code: '0x6c27ee5cf052b3b2cafe6b5c3562ba1cebba01ed'
  is: empty
  says: the admin account has no code
  for:
  - admin
  - notes
- id: admin-nonce
  nonce: '0x6c27ee5cf052b3b2cafe6b5c3562ba1cebba01ed'
  is: 41
  says: the admin account has sent 41 transactions
  for:
  - admin
  - notes
- id: up-ok
  call: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  data: '0x4f1ef2860000000000000000000000007cdd652ea5a4c332e831746757e0aa150792e8a800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6c27ee5cf052b3b2cafe6b5c3562ba1cebba01ed'
  is: 0x
  says: the admin account's upgrade call passes
  for:
  - justification
  - action
  - evidence-3
  - admin
  - notes
- id: up-no
  call: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  data: '0x4f1ef2860000000000000000000000007cdd652ea5a4c332e831746757e0aa150792e8a800000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0xe2517d3f'
  says: an upgrade from another sender is refused
  for:
  - notes
- id: set-ok
  call: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  data: '0xf677e55700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0x6c27ee5cf052b3b2cafe6b5c3562ba1cebba01ed'
  is: 0x
  says: the admin account can replace the validator set
  for:
  - justification
  - action
  - evidence-3
  - admin
  - notes
- id: set-no
  call: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  data: '0xf677e55700000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0xe2517d3f'
  says: a validator set change from another sender is refused
  for:
  - notes
- id: tokenbal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  is: 1000000
  says: the bridge holds 1 USDT at the block
  for:
  - what
  - evidence-3
  - whose
  - notes
- id: dep
  tx: '0x2a0bdda6343361b9d240c42a2454626684d6bdeaa83a7a59dd50ddaa09280646'
  to: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  ok: true
  says: one deposit put 1 USDT in the bridge
  for:
  - what
  - evidence-3
  - whose
  - notes
- id: dcount
  call: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  fn: getDepositEventIdCounter()(uint256)
  is: 1
  says: one deposit was recorded
  for:
  - notes
- id: wcount
  call: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  fn: getWithdrawalEventIdCounter()(uint256)
  is: 0
  says: no withdrawal was recorded
  for:
  - notes
- id: test-wd
  call: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  data: '0xd4204c41000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000f424000000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000014111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004186a893003e2bdea3e8e27f5ef9894564be88071b88740e5aeff2b55ea00e26577cfab23208fe8b232179dfb356bea08857325c35722bd898e21bb76f512cbb341c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  override:
    '0x589cd66adbe29e010cbe8176efc100fd8fb20868':
      stateDiff:
        '0x7dc2c286c1a5aeb25dc4ca088e88b835cec83c90ffa46f1f7bb97bb4b34b0359': '0x000000000000000000000001f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: with a test key in the validator slot (stateDiff) the withdrawal pays 1 USDT
  for:
  - what
  - evidence-1
  - notes
- id: test-wd-no
  call: '0x589cd66adbe29e010cbe8176efc100fd8fb20868'
  data: '0xd4204c41000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000f424000000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000014111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004186a893003e2bdea3e8e27f5ef9894564be88071b88740e5aeff2b55ea00e26577cfab23208fe8b232179dfb356bea08857325c35722bd898e21bb76f512cbb341c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0x11d5c560'
  says: without the test key in the slot the signature check refuses the signer
  for:
  - what
  - evidence-1
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6d-0637-76e7-95f8-5a61ed7998e4, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: tools/verify_card.py, another model, from --prepare: all checks pass; admin account, role and guard reads, 1 USDT deposit by the admin, test-key withdrawal pays; MEDIUM kept"
  claims: "685f7df1d78452bd13a34a92a66f94afc4a8b0bf353fcc8a1b1cc22930acca17"
related: []
---

## What happens

This bridge takes deposits for another network and pays withdrawals that its validators sign with ECDSA. One validator is set and one signature is enough. A quantum attacker who derives that key can withdraw what the bridge holds.

## Evidence

- [bridgeWithdrawal](https://etherscan.io/address/0x7cdd652ea5a4c332e831746757e0aa150792e8a8#code) recovers each signature with ECDSA, requires an active validator, then pays the token out.
- The bridge has [one validator](https://etherscan.io/address/0x589cd66adbe29e010cbe8176efc100fd8fb20868) and needs one signature.
- The admin's [deposit](https://etherscan.io/tx/0x2a0bdda6343361b9d240c42a2454626684d6bdeaa83a7a59dd50ddaa09280646) put 1 USDT in the bridge; the [admin account](https://etherscan.io/address/0x6c27ee5cf052b3b2cafe6b5c3562ba1cebba01ed) can upgrade it or replace the validator.

## Reviewer notes

### Mechanism

bridgeWithdrawal (MultiBridge.sol, lines 443 to 528) runs while the bridge is not paused: it requires a whitelisted token, an unprocessed withdrawal id and a non-empty signature list, hashes token, amount, receiver, accAddress, withdrawal id, block height and chain id, recovers each signature over the eth-signed hash (line 483), requires each signer to be an active validator (line 489) with no repeat, and needs ceil(667/1000 x validator count) signers, 1 for the one validator at the block; it marks the withdrawal processed and pays the token (line 510). updateValidatorSet belongs to DEFAULT_ADMIN_ROLE (line 409) and _authorizeUpgrade to UPGRADER_ROLE (line 128); the account 0x6c27ee5c… holds both roles, so that key can replace the validator set and upgrade the code. USDT is the one whitelisted token (active, 6 decimals); the bridge holds 1 USDT (1,000,000 units) from one deposit the admin account made at block 26,297,933; deposit counter 1, withdrawal counter 0. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by its admin.

### Checks

- eth_getCode at block 26,700,000: 170 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x7cdd652ea5a4c332e831746757e0aa150792e8a8; admin and beacon slots empty
- Sourcify for 0x7cdd652ea5a4c332e831746757e0aa150792e8a8: verified, name MultiBridge; _authorizeUpgrade needs UPGRADER_ROLE (line 128)
- admin account 0x6c27ee5c… has no code and nonce 41 at the block; it holds DEFAULT_ADMIN_ROLE, UPGRADER_ROLE, PAUSER_ROLE and CONFIG_ROLE
- upgradeToAndCall and updateValidatorSet sent from that account pass; from another sender both revert with AccessControlUnauthorizedAccount (0xe2517d3f)
- not paused at the block; one active validator 0x8a690cb1… (count 1, required 1)
- USDT is the one whitelisted token; its balance at the bridge is 1,000,000 units (1 USDT); deposit counter 1, withdrawal counter 0
- the deposit transaction 0x2a0bdda6343361b9d240c42a2454626684d6bdeaa83a7a59dd50ddaa09280646 is from the admin account and put the 1 USDT in the bridge
- signed path at the block: with a test key in the validator slot (stateDiff), bridgeWithdrawal passes the signature check and pays the 1 USDT; without the override it reverts InvalidValidator (0x11d5c560)
- Ruled out: a way to pass the check without the keys.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: confirmed; added the admin account, the role checks, the guard reads, the deposit and test-key withdrawal checks.
