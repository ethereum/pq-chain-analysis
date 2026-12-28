---
id: opbridgevault-e528eacd-relay-signatures
format: 2
title: Paused bridge vault releases deposits on two of three relay signers' ECDSA keys
status: confirmed
severity: MEDIUM
justification: Two forged relay keys take the deposits once unpaused; an owner contract with a post-quantum check can prevent it.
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
action: Hand ownership to a contract that checks a post-quantum signature and approves a one-time signer for each payout.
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
- id: only-payout
  source: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  file: OpBridgeVault.sol
  line: 350
  has: _safeTransfer(tokenAddress, request.recipient, netAmount);
  says: the signed release is the only function that pays out tokens already in the vault
  for:
  - justification
  - evidence-1
  - notes
- id: handover
  call: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  fn: transferOwnership(address)()
  args:
  - '0xca11bde05977b3631167028862be2a173976ca11'
  from: '0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456'
  is: ''
  says: the owner can hand its role to a contract
  for:
  - justification
  - action
  - notes
- id: owner-key
  nonce: '0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456'
  min: 1
  says: the owner has sent transactions, so its public key is known
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f, Claude"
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
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 2-of-3 ecrecover relay release (OpBridgeVault.sol 313-336) is dormant while paused; owner can unpause; one-time-signer route run on fork per #5330; no $ figure in claims"
  claims: "7f7b36161d0b87cb6c2befa7ae17fe32863d306b4404734b51bc73c5aa092be5"
- who: "skylenet:T-01a2ae05-1679-727b-ab5e-0ce56bdb4b07, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM kept: the owner key moves to a contract with its own check; each payout unpauses and re-pauses in that contract's one transaction, so the listed relay keys never act alone."
  claims: "5c1d38f3495d1e077ee8adf4c9f36616e6ba57c78046f18a8a1e06c985dc8887"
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

releaseWithRelaySignatures (line 236, whenNotPaused) calls _releaseWithRelaySignatures, which requires relayThreshold (2) indexes and signatures and _verifyRelaySignatures (299-319): each is recovered with ecrecover (336) and must equal relaySigners[index] (313, 317); then the tokens are released. The vault is paused; setPaused (133) lets the owner, an account with an EIP-7702 delegation and nonce 93, unpause at any time, so the path is dormant, not closed. setRelaySigner (191-195) and the other setters install ECDSA keys only, and the contract has no upgrade. Deposits (375) pull users' tokens in; it holds 0.01 WETH and small amounts of other tokens. Rated MEDIUM (exposure rubric, step 3; the owner, 2026-12-26, #5330): no upgrade, but the owner can make the check unforgeable with a new contract.

The fix: the owner hands its role to a contract that first checks a post-quantum signature, then approves a made-up ECDSA signer for one payout and removes it. Nobody holds that signer's key. Run on a fork at block 26,700,000: in one transaction it installed two made-up relay signers, unpaused, paid out all the WETH, paused and removed them. The present three relay signers stay listed in that run, so between payouts only the pause keeps their forged keys out; the owner contract can also take them off. The post-quantum check itself was run on paradoxbridgeeth-7dfb4c9d. It helps only while the owner still controls its key: 0xf4a731ce is a key-held account with 93 transactions, so its public key is known, and a forger who recovers it first takes the role.

### Checks

- eth_getCode at block 26,600,000: 7,812 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,600,000: 0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456
- Sourcify/Blockscout for 0xe528eacd1801abf7df6c9bebf592fbe2659426d8: verified, name OpBridgeVault
- value at block 26,600,000: 0.00 ETH + 4 priced tokens = $26
- Checks taken over from the migration notice on the same address, re-read at block 26,600,000.
- Project left empty: no check names the team.
- Run on a fork at block 26,700,000: the owner's and a stranger's calls moved nothing. With test keys as relays, two signatures released all the WETH once unpaused; one signature, unlisted keys, or a paused vault were refused.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-11: checked at block 26,600,000 and moved to findings; added a check of the owner's EIP-7702 delegation.
- 2026-12-26: read again for R1; MEDIUM kept by the owner's answer (#5330): the one-time-signer route is a fix. Exits, a signed payout and the route run on a fork.
- 2026-12-28: the notes say what keeps the present keys out once the fix is in place: the pause (#5908).
