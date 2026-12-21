---
id: opbridgevault-e528eacd-rotate-signer-before-migrating
format: 2
title: Bridge vault stops releasing if relay signers move accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless relay signers move to real code, and the owner can replace their keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  name: OpBridgeVault
  code: verified
  code_url: https://etherscan.io/address/0xe528eacd1801abf7df6c9bebf592fbe2659426d8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456'
value:
  usd: 31
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a relay signer's key with setRelaySigner, while paused, before that signer's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  file: OpBridgeVault.sol
  line: 336
  has: recovered = ecrecover(digest, v, r, s);
  says: each relay signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: expected
  source: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  file: OpBridgeVault.sol
  line: 313
  has: address expectedSigner = relaySigners[relayIndex];
  says: the expected signer is read from the stored relay signer list
  for:
  - evidence-1
  - what
- id: compare
  source: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  file: OpBridgeVault.sol
  line: 317
  has: if (recovered == address(0) || recovered != expectedSigner) revert InvalidRelaySignature();
  says: the recovered address must equal the stored signer, else the release reverts
  for:
  - evidence-1
  - what
- id: threshold
  call: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  fn: relayThreshold()(uint8)
  is: '2'
  says: two relay signatures are required
  for:
  - what
- id: count
  call: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  fn: relayCount()(uint8)
  is: '3'
  says: three relay signer slots are in use
  for:
  - what
- id: signer0
  call: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  fn: relaySigners(uint8)(address)
  args:
  - 0
  is: '0xe37728ed0b55a0d315a37dda02aa76bc57c79cc7'
  says: relay signer 0
  for:
  - notes
- id: signer1
  call: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  fn: relaySigners(uint8)(address)
  args:
  - 1
  is: '0x6f8b2016d4c2722123bb76eb993884f0936aae97'
  says: relay signer 1
  for:
  - notes
- id: signer2
  call: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  fn: relaySigners(uint8)(address)
  args:
  - 2
  is: '0x4dd0af83ea6ab151fbbf49ce3a3294ceb7331259'
  says: relay signer 2
  for:
  - notes
- id: s0code
  code: '0xe37728ed0b55a0d315a37dda02aa76bc57c79cc7'
  is: empty
  says: relay signer 0 has no code
  for:
  - notes
- id: s1code
  code: '0x6f8b2016d4c2722123bb76eb993884f0936aae97'
  is: empty
  says: relay signer 1 has no code
  for:
  - notes
- id: s2code
  code: '0x4dd0af83ea6ab151fbbf49ce3a3294ceb7331259'
  is: empty
  says: relay signer 2 has no code
  for:
  - notes
- id: rotate
  source: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  file: OpBridgeVault.sol
  lines:
  - 191
  - 195
  has: function setRelaySigner(uint8 relayIndex, address signer) external onlyOwner whenPaused {
  says: the owner replaces a relay signer while the vault is paused
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setpaused
  source: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  file: OpBridgeVault.sol
  line: 133
  has: function setPaused(bool nextPaused) external onlyOwner {
  says: the owner can pause and unpause at any time
  for:
  - action
  - evidence-2
  - what
- id: release
  source: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  file: OpBridgeVault.sol
  line: 245
  has: ) external whenNotPaused {
  says: the signed release runs only when the vault is not paused
  for:
  - what
- id: paused
  call: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  fn: paused()(bool)
  is: 'true'
  says: the vault is paused at the block
  for:
  - what
- id: owner
  call: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  fn: owner()(address)
  is: '0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456'
  says: the owner that can unpause and replace signers
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456'
  is: delegation
  says: the owner is an account with an EIP-7702 delegation, not a contract
  for:
  - notes
- id: ownernonce
  nonce: '0xf4a731ce3fdea8f4be1c31bf2e733fd68cf2d456'
  is: 93
  says: the owner has a nonce of 93, so it has sent transactions
  for:
  - justification
- id: deposit
  source: '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  file: OpBridgeVault.sol
  line: 375
  has: _safeTransferFrom(config.token, msg.sender, address(this), amount);
  says: deposits pull the depositor's tokens into the vault
  for:
  - whose
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe528eacd1801abf7df6c9bebf592fbe2659426d8'
  is: '10000000000000000'
  says: the vault holds 0.01 WETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e528eacd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OpBridgeVault: 2-of-3 relay signers by plain ecrecover, owner can setRelaySigner while paused;
    PQ-17 INFORMATIONAL. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran at block 26438999 and back every part. OpBridgeVault: 2-of-3 relay signers by plain ecrecover, owner can setRelaySigner while paused; PQ-17 INFORMATIONAL. Refuter agreed."
  claims: "71c21dbc965d54844803e1de7977b4251f7c80d0045e5d3dbc1203bf144968c7"
related: []
---

## What happens

This bridge vault releases tokens when two of its three stored relay signers sign with ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The vault is paused at this block; its owner can unpause it and replace signers.

## Evidence

- [The release check](https://etherscan.io/address/0xe528eacd1801abf7df6c9bebf592fbe2659426d8#code) recovers each signature with ecrecover and requires it to equal the stored relay signer.
- [setRelaySigner](https://etherscan.io/address/0xe528eacd1801abf7df6c9bebf592fbe2659426d8#code) lets the owner replace a relay signer while the vault is paused; the owner can pause it.

## Reviewer notes

### Mechanism

releaseWithRelaySignatures (line 236, whenNotPaused) calls _releaseWithRelaySignatures, which requires exactly relayThreshold indexes and 65-byte signatures and calls _verifyRelaySignatures (lines 299-319): for each strictly increasing index below relayCount it loads relaySigners[index] (line 313), recovers the signature with the ecrecover builtin (line 336) and reverts unless the recovered address equals the stored signer (line 317). At the block relayThreshold is 2, relayCount is 3 and relaySigners 0 to 2 are set to three accounts with no code and a nonce of 0. setRelaySigner (lines 191-195) is onlyOwner and whenPaused; setPaused (line 133) is onlyOwner. The owner is an account with an EIP-7702 delegation and a nonce of 93. The vault is paused at the block, so releases and deposits are dormant until the owner unpauses it. Deposits (line 375) pull users' tokens into the vault; the vault holds 0.01 WETH and small amounts of USDT, WBTC and one other token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for relay signers with code: _verifyRelaySignatures has none (lines 299-319).
- Ruled out: a fixed gas amount for the recovery: the code uses the ecrecover builtin, which forwards the gas it needs (line 336), so nothing fails under the change with nobody migrating.
- Ruled out: a direct path for the same act: no function moves vault tokens out except the signed release (lines 236-297); the owner can only replace the signers, so this is not a signed shortcut beside a direct call (patterns.md step 3).
- Ruled out: a path closed for good: the vault is paused, but the owner is a live account (a nonce of 93) and setPaused is onlyOwner, so it can reopen.
- Ruled out: copies, proxies or EIP-7702 accounts running this code: the dossier lists no copies, no proxies and no dependents.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
