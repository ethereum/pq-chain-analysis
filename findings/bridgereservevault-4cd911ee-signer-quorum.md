---
id: bridgereservevault-4cd911ee-signer-quorum
format: 2
title: "Bridge vault releases tokens on two of three signers' ECDSA keys"
status: confirmed
severity: MEDIUM
justification: "Two forged keys release what is locked once the vault is unpaused; its owner can replace signers only."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  name: "BridgeReserveVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf7761357f9ad72ac90e31613af89ddd1a6027cf3"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Use a vault that checks post-quantum signatures instead of opening this one."
evidence_level: source
checks:
- id: "check"
  source: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  file: "BridgeVault.sol"
  line: 174
  has: "_verifyThreshold(digest, sig)"
  says: "release needs the signers' signatures"
  for:
  - what
  - evidence-1
- id: "loop"
  source: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  file: "BridgeVault.sol"
  line: 307
  has: "function _verifyThreshold("
  says: "the signatures are checked one by one"
  for:
  - what
  - evidence-1
- id: "pay"
  source: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  file: "BridgeVault.sol"
  line: 192
  has: "_push(token, to, amount)"
  says: "release then pays the receiver"
  for:
  - what
  - evidence-1
- id: "need"
  call: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  fn: "threshold()(uint256)"
  is: 2
  says: "two signatures are needed"
  for:
  - what
  - evidence-2
- id: "count"
  call: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  fn: "signerCount()(uint256)"
  is: 3
  says: "three signers are set"
  for:
  - what
  - evidence-2
- id: "paused"
  call: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  fn: "paused()(bool)"
  is: true
  says: "the vault is paused at the block"
  for:
  - what
  - evidence-2
  - justification
- id: "add"
  source: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  file: "BridgeVault.sol"
  line: 228
  has: "function addSigner(address s) external onlyOwner"
  says: "the owner can add a signer"
  for:
  - justification
  - action
- id: "owner"
  call: "0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c"
  fn: "owner()(address)"
  is: "0xf7761357f9ad72ac90e31613af89ddd1a6027cf3"
  says: "the owner, one account"
  for:
  - justification
  - action
  - notes
- id: signer-1
  call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: isSigner(address)(bool)
  args:
  - '0x964dff7afdf87ca7576b87bd35c34cde48e74b79'
  is: true
  says: the first signer is authorized at the block
  for:
  - what
  - evidence-2
  - notes
- id: signer-2
  call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: isSigner(address)(bool)
  args:
  - '0xf92f0f8f12431dbbead774e947625b7a66b3fe58'
  is: true
  says: the second signer is authorized at the block
  for:
  - what
  - evidence-2
  - notes
- id: signer-3
  call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: isSigner(address)(bool)
  args:
  - '0x1668eceed84f906c275841d13d1e02c3476122bf'
  is: true
  says: the third signer is authorized at the block
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xf7761357f9ad72ac90e31613af89ddd1a6027cf3'
  is: empty
  says: the owner is an account without code
  for:
  - justification
  - notes
- id: owner-nonce
  nonce: '0xf7761357f9ad72ac90e31613af89ddd1a6027cf3'
  min: 35
  says: the owner has sent at least 35 transactions
  for:
  - justification
  - notes
- id: owner-add
  call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0xf7761357f9ad72ac90e31613af89ddd1a6027cf3'
  is: 0x
  says: the owner can add a signer
  for:
  - justification
  - action
  - notes
- id: other-add
  call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: addSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: OWNER
  says: an unrelated sender cannot add a signer
  for:
  - justification
  - notes
- id: owner-unpause
  call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: setPaused(bool)()
  args:
  - false
  from: '0xf7761357f9ad72ac90e31613af89ddd1a6027cf3'
  is: 0x
  says: the owner can unpause the vault
  for:
  - what
  - justification
  - notes
- id: guard-pause
  call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: setPaused(bool)()
  args:
  - true
  from: '0x1e5746f2d0ec2696862d3a5a39d16aaae1dab812'
  is: 0x
  says: the guard can pause the vault
  for:
  - notes
- id: guard-unpause
  call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: setPaused(bool)()
  args:
  - false
  from: '0x1e5746f2d0ec2696862d3a5a39d16aaae1dab812'
  reverts_with: GUARD_PAUSE_ONLY
  says: the guard cannot unpause it
  for:
  - notes
- id: other-pause
  call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: setPaused(bool)()
  args:
  - true
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: OWNER
  says: an unrelated sender cannot change the pause
  for:
  - notes
- id: allowlist-off
  call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: allowlistOn()(bool)
  is: false
  says: the token allowlist is off at the block
  for:
  - notes
- id: window
  call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: releaseWindow()(uint256)
  is: 299
  says: the release window is 299 blocks
  for:
  - notes
- id: cap-native
  call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: releaseCap(address)(uint256)
  args:
  - '0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE'
  is: 150000000000000000
  says: the native release cap is 0.15 ETH per window
  for:
  - notes
- id: locked-native
  call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: lockedOf(address)(uint256)
  args:
  - '0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE'
  is: 0
  says: the vault owes nothing for native at the block
  for:
  - notes
- id: lock-nonce
  call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: lockNonce()(uint256)
  is: 1
  says: one lock has been recorded
  for:
  - notes
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  is: 0
  says: the vault holds no ETH at the block
  for:
  - notes
- call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: release(address,address,uint256,uint256,bytes)()
  args:
  - '0x00000000000000000000000000000000000000cc'
  - '0x00000000000000000000000000000000000000dd'
  - 100
  - 1
  - '0xb8cb98e93ce413b4db2612dff45c07d793ee1b8f348db3dc093fd2d09ed15fdf41e1feb1f732a6181c7d722332ef83a02f9da9d349e8b53075afb5163ba311ee1cae21e3803b6a93cb2de76c0009e83d4a1d55221cdb3a0ebc6ecf0b1eb6b403f24fd5ebaa6c9ed701985bcc4e862856a0382b0ae9698b45266de89f593bc700ed1b'
  id: test-release
  override: &id001
    '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0xa3c1274aadd82e4d12c8004c33fb244ca686dad4fcc8957fc5668588c11d9502': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x3c8e904cdb19937d60d41c8d984b1a8803ad6e0891b4f9e032dcec2a22c2c7f5': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x4a84e98941d1b79c15450d58ed22fe417fda6dea62b3ec37c17c76acbefbfbf1': '0x0000000000000000000000000000000000000000000000000000000000000064'
    '0x00000000000000000000000000000000000000cc':
      code: '0x60006000f3'
  is: 0x
  says: with the pause cleared and two test keys set as signers (stateDiff), their signed release pays a stub token
  for:
  - what
  - evidence-1
  - evidence-3
  - notes
- call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: release(address,address,uint256,uint256,bytes)()
  args:
  - '0x00000000000000000000000000000000000000cc'
  - '0x00000000000000000000000000000000000000dd'
  - 100
  - 1
  - '0xb8cb98e93ce413b4db2612dff45c07d793ee1b8f348db3dc093fd2d09ed15fdf41e1feb1f732a6181c7d722332ef83a02f9da9d349e8b53075afb5163ba311ee1cae21e3803b6a93cb2de76c0009e83d4a1d55221cdb3a0ebc6ecf0b1eb6b403f24fd5ebaa6c9ed701985bcc4e862856a0382b0ae9698b45266de89f593bc700ed1b'
  id: test-release-paused
  reverts_with: PAUSED
  says: the vault is paused at the block and refuses the same release
  for:
  - what
  - evidence-2
  - notes
- call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: release(address,address,uint256,uint256,bytes)()
  args:
  - '0x00000000000000000000000000000000000000cc'
  - '0x00000000000000000000000000000000000000dd'
  - 100
  - 1
  - '0xb8cb98e93ce413b4db2612dff45c07d793ee1b8f348db3dc093fd2d09ed15fdf41e1feb1f732a6181c7d722332ef83a02f9da9d349e8b53075afb5163ba311ee1cae21e3803b6a93cb2de76c0009e83d4a1d55221cdb3a0ebc6ecf0b1eb6b403f24fd5ebaa6c9ed701985bcc4e862856a0382b0ae9698b45266de89f593bc700ed1b'
  id: test-release-nosigner
  override:
    '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0x4a84e98941d1b79c15450d58ed22fe417fda6dea62b3ec37c17c76acbefbfbf1': '0x0000000000000000000000000000000000000000000000000000000000000064'
    '0x00000000000000000000000000000000000000cc':
      code: '0x60006000f3'
  reverts_with: BAD_SIG
  says: with the pause cleared but no signer slots, the same signatures are refused
  for:
  - notes
- call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: release(address,address,uint256,uint256,bytes)()
  args:
  - '0x00000000000000000000000000000000000000cc'
  - '0x00000000000000000000000000000000000000dd'
  - 100
  - 1
  - '0xb8cb98e93ce413b4db2612dff45c07d793ee1b8f348db3dc093fd2d09ed15fdf41e1feb1f732a6181c7d722332ef83a02f9da9d349e8b53075afb5163ba311ee1c'
  id: test-release-one
  override: *id001
  reverts_with: BAD_SIG
  says: one signature is short of the threshold 2
  for:
  - what
  - justification
  - notes
- call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: release(address,address,uint256,uint256,bytes)()
  args:
  - '0x00000000000000000000000000000000000000cc'
  - '0x00000000000000000000000000000000000000dd'
  - 100
  - 1
  - '0xae21e3803b6a93cb2de76c0009e83d4a1d55221cdb3a0ebc6ecf0b1eb6b403f24fd5ebaa6c9ed701985bcc4e862856a0382b0ae9698b45266de89f593bc700ed1bb8cb98e93ce413b4db2612dff45c07d793ee1b8f348db3dc093fd2d09ed15fdf41e1feb1f732a6181c7d722332ef83a02f9da9d349e8b53075afb5163ba311ee1c'
  id: test-release-order
  override: *id001
  reverts_with: ORDER
  says: signatures out of ascending order are refused
  for:
  - notes
- call: '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c'
  fn: release(address,address,uint256,uint256,bytes)()
  args:
  - '0x00000000000000000000000000000000000000cc'
  - '0x00000000000000000000000000000000000000dd'
  - 100
  - 1
  - '0xb8cb98e93ce413b4db2612dff45c07d793ee1b8f348db3dc093fd2d09ed15fdf41e1feb1f732a6181c7d722332ef83a02f9da9d349e8b53075afb5163ba311ee1cae21e3803b6a93cb2de76c0009e83d4a1d55221cdb3a0ebc6ecf0b1eb6b403f24fd5ebaa6c9ed701985bcc4e862856a0382b0ae9698b45266de89f593bc700ed1b'
  id: test-release-nolocked
  override:
    '0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000004': '0x0000000000000000000000000000000000000000000000000000000000000000'
        '0xa3c1274aadd82e4d12c8004c33fb244ca686dad4fcc8957fc5668588c11d9502': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x3c8e904cdb19937d60d41c8d984b1a8803ad6e0891b4f9e032dcec2a22c2c7f5': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x00000000000000000000000000000000000000cc':
      code: '0x60006000f3'
  reverts_with: EXCEEDS_LOCKED
  says: a release above what the vault owes is refused
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: signer set, test-key release, guards, owner/guard paths checked"
  claims: "e730ae43df1e5aa91bc0ec5b473c9d27e6a40527f283084df1a39cc2dc363f61"
related: []
---

## What happens

This vault locks users' tokens for another chain and releases them when two of its three signers have signed with ECDSA. It is paused and empty at the block. Once its owner opens it, a quantum attacker who derives two keys can take what users lock.

## Evidence

- [release](https://etherscan.io/address/0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c#code) recovers the signatures with ECDSA, needs the threshold of listed signers, then pays the token out.
- The vault has [three signers](https://etherscan.io/address/0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c), needs two, and is paused.
- With the pause cleared and two test keys put in signer slots, [a signed release](https://etherscan.io/address/0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c) pays out.

## Reviewer notes

### Mechanism

release (line 166) hashes token, receiver, amount and nonce into an EIP-712 digest, and _verifyThreshold (line 307) walks the 65-byte signatures, recovers each with ecrecover, requires ascending distinct signers and counts listed signers until the threshold of 2 of 3. The payment is limited by lockedOf and by a release cap per window (0.15 ETH for native, other tokens uncapped, window 299 blocks). addSigner, removeSigner, setThreshold, setReleaseCap, setPaused and setOwner belong to the owner 0xf776…, a live account with nonce 35; the guard 0x1e57… can only pause. The vault is paused and owes nothing at the block. The contract is no proxy and cannot change its signature scheme. Rated MEDIUM (exposure rubric, step 3): a new vault that users move to.

### Checks

- eth_getCode at block 26,700,000: 11,055 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xf7761357f9ad72ac90e31613af89ddd1a6027cf3
- Etherscan for 0x4cd911ee89aa4b5fb2e4ddc0084b91baca4fff7c: verified, name BridgeReserveVault
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the keys.
- Signed path at the block: with the pause cleared and two test keys set as signers (stateDiff), a release signed by both pays a stub token; without the override it reverts PAUSED; without signer slots, with one signature, in the wrong order or above the locked balance it reverts BAD_SIG, ORDER or EXCEEDS_LOCKED.
- Guards on release at the block: paused true (owner can unpause; the guard can only pause), threshold 2 of 3 listed signers, ascending distinct signers, release window 299 blocks, 0.15 ETH cap for native, lockedOf 0. The path is dormant until the owner unpauses it.
- Replacement path: the owner 0xf776… (no code, nonce 35) can add or remove signers, set the threshold, caps and pause; the code always checks ECDSA, so a fix is a new vault deployment.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: second reading: signer set, test-key release, guards and replacement path checked; MEDIUM kept (step 3: a new vault deployment).
