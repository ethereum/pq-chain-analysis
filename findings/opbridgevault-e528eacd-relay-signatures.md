---
id: opbridgevault-e528eacd-relay-signatures
format: 2
title: Paused bridge vault releases deposits on two of three relay signers' ECDSA keys
status: confirmed
severity: MEDIUM
justification: Two forged relay keys release the deposits once unpaused; the vault cannot be upgraded, so a new one is the fix.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xe528eacd1801abf7df6c9bebf592fbe2659426d8"
  name: "OpBridgeVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xe528eacd1801abf7df6c9bebf592fbe2659426d8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456"
value:
  usd: 26
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Keep the vault paused and move users to a vault that checks post-quantum relay signatures.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  file: OpBridgeVault.sol
  line: 336
  has: recovered = ecrecover(digest, v, r, s);
  says: each relay signature is recovered with ecrecover
  for:
  - what
  - evidence-1
  - justification
- id: expected
  source: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  file: OpBridgeVault.sol
  line: 313
  has: address expectedSigner = relaySigners[relayIndex];
  says: the expected signer is read from the stored relay signer list
  for:
  - what
  - evidence-1
- id: compare
  source: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  file: OpBridgeVault.sol
  line: 317
  has: if (recovered == address(0) || recovered != expectedSigner) revert InvalidRelaySignature();
  says: the recovered address must equal the stored signer, else the release reverts
  for:
  - what
  - evidence-1
- id: threshold
  call: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  fn: relayThreshold()(uint8)
  is: '2'
  says: two relay signatures are required
  for:
  - what
  - evidence-1
- id: count
  call: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  fn: relayCount()(uint8)
  is: '3'
  says: three relay signer slots are in use
  for:
  - what
  - evidence-1
- id: rotate
  source: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  file: OpBridgeVault.sol
  lines:
  - 191
  - 195
  has: function setRelaySigner(uint8 relayIndex, address signer) external onlyOwner whenPaused {
  says: the owner replaces a relay signer while the vault is paused
  for:
  - evidence-3
  - notes
- id: setpaused
  source: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  file: OpBridgeVault.sol
  line: 133
  has: function setPaused(bool nextPaused) external onlyOwner {
  says: the owner can pause and unpause at any time
  for:
  - evidence-2
  - notes
  - action
- id: release
  source: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  file: OpBridgeVault.sol
  line: 245
  has: ) external whenNotPaused {
  says: the signed release runs only when the vault is not paused
  for:
  - what
  - evidence-2
- id: paused
  call: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  fn: paused()(bool)
  is: 'true'
  says: the vault is paused at the block
  for:
  - what
  - evidence-2
  - justification
  - action
- id: owner
  call: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  fn: owner()(address)
  is: '0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456'
  says: the owner that can unpause and replace signers
  for:
  - evidence-2
  - notes
- id: ownernonce
  nonce: '0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456'
  is: 93
  says: the owner has a nonce of 93, so it has sent transactions
  for:
  - notes
- id: ownercode
  code: '0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456'
  is: delegation
  target: '0x000000005c84f8fd50b21cac312528a64437030e'
  says: the owner account carries an EIP-7702 delegation
  for:
  - notes
- id: deposit
  source: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  file: OpBridgeVault.sol
  line: 375
  has: _safeTransferFrom(config.token, msg.sender, address(this), amount);
  says: deposits pull the depositor's tokens into the vault
  for:
  - whose
  - evidence-2
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  is: '10000000000000000'
  says: the vault holds 0.01 WETH
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a262dd-6be5-718f-954d-1f3f26e6c7e8, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 relay ECDSA release confirmed in source (313-336) and node (threshold 2, count 3); paused but owner can unpause; no upgrade, so PQ-5 committee forgery stands"
  claims: "273bb205ab1ec9a9fd02e100b8d1df6cdeca43dd12540d9eaa26edd204559626"
- who: "skylenet:T-01a262dd-6be5-718f-954d-1f3f26e6c7e8, Z.ai GLM"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 relay ECDSA release confirmed in source (ecrecover 336, signer compare 313/317) and node (threshold 2, count 3); paused but owner can unpause, so dormant as the card states."
  claims: "3bba6b47b7186f21dfc5290d198fc1b19f56bd893145f7d27a93b4d508394175"
related: []
---

## What happens

This vault holds tokens users deposit to bridge out and releases tokens when two of its three relay signers sign with ECDSA. It is paused, and its owner can unpause it. A quantum attacker with two relay keys could then release what it holds to any address.

## Evidence

- [_verifyRelaySignatures](https://etherscan.io/address/0xe528eacd1801abf7df6c9bebf592fbe2659426d8#code) recovers each signature with ecrecover and requires two of the three stored relay signers.
- The vault is [paused](https://etherscan.io/address/0xe528eacd1801abf7df6c9bebf592fbe2659426d8#readContract); its owner, an account that has sent transactions, can unpause it at any time.
- [setRelaySigner](https://etherscan.io/address/0xe528eacd1801abf7df6c9bebf592fbe2659426d8#code) installs only another ECDSA signer; the vault has no upgrade.

## Reviewer notes

### Mechanism

releaseWithRelaySignatures (line 236, whenNotPaused) calls _releaseWithRelaySignatures, which requires relayThreshold (2) indexes and signatures and _verifyRelaySignatures (299-319): each is recovered with ecrecover (336) and must equal relaySigners[index] (313, 317); then the tokens are released. The vault is paused; setPaused (133) lets the owner, an account with an EIP-7702 delegation and nonce 93, unpause at any time, so the path is dormant, not closed. setRelaySigner (191-195) and the other setters install ECDSA keys only, and the contract has no upgrade. Deposits (375) pull users' tokens in; it holds 0.01 WETH and small amounts of other tokens. Rated MEDIUM (exposure rubric, step 3): no upgrade; the fix is a new vault that users move to.

### Checks

- eth_getCode at block 26,600,000: 7,812 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456
- Sourcify/Blockscout for 0xe528eacd1801abf7df6c9bebf592fbe2659426d8: verified, name OpBridgeVault
- value at block 26,600,000: 0.00 ETH + 4 priced tokens = $26
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- Project left empty: no check names the team.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked at block 26,600,000 and moved to findings; added a check of the owner's EIP-7702 delegation.
