---
id: subscriptiongateway-0d7e0f9b-signed-shortcut-lost
format: 2
title: Gateway's settler loses signed confirmations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed confirmations stop if the signer's account takes real code; the settler still confirms by
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  name: SubscriptionGateway
  code: verified
  code_url: https://etherscan.io/address/0x0d7e0f9b0826c985542209ea6db1d98f42524166#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the signer's account takes real code, confirm by direct call, or set another key with setAuthorizedSettlerSigner.
evidence_level: source
checks:
- id: recover
  source: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  file: src/subscription/SubscriptionGateway.sol
  line: 204
  has: address signer = ECDSA.recover(digest, signature);
  says: confirmBySignature recovers the signer of the confirmation with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  file: src/subscription/SubscriptionGateway.sol
  line: 205
  has: require(signer == authorizedSettlerSigner && signer != address(0), "bad signer");
  says: the recovered signer must be the stored authorizedSettlerSigner
  for:
  - evidence-1
  - justification
  - what
- id: signed-open
  source: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  file: src/subscription/SubscriptionGateway.sol
  lines:
  - 185
  - 191
  has: ) external whenNotPaused nonReentrant {
  says: 'confirmBySignature has no role check: any relayer may submit it'
  for:
  - what
- id: signed-mint
  source: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  file: src/subscription/SubscriptionGateway.sol
  lines:
  - 207
  - 213
  has: SGT(s.sgt).mint(user, sgtAmount);
  says: a valid signed confirmation marks the subscription fulfilled and mints SGT to the user
  for:
  - what
- id: direct
  source: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  file: src/subscription/SubscriptionGateway.sol
  lines:
  - 159
  - 178
  has: onlyRole(SETTLER_ROLE)
  says: confirmSubscription does the same settlement and mint for a SETTLER_ROLE caller, with no signature
  for:
  - action
  - justification
  - what
- id: pay
  source: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  file: src/subscription/SubscriptionGateway.sol
  line: 147
  has: USDC.safeTransferFrom(msg.sender, TREASURY, usdcAmount);
  says: subscribe pulls the user's USDC straight to the treasury
  for:
  - what
  - whose
- id: setter
  source: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  file: src/subscription/SubscriptionGateway.sol
  lines:
  - 228
  - 232
  has: function setAuthorizedSettlerSigner(address newSigner) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: an admin replaces the signer with setAuthorizedSettlerSigner
  for:
  - action
  - evidence-1
- id: zero
  source: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 151
  has: if (signer == address(0)) {
  says: OpenZeppelin's ECDSA treats a zero recovery as an invalid signature
  for:
  - justification
  - what
- id: zero-revert
  source: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts with ECDSAInvalidSignature()
  for:
  - justification
  - what
- id: signer
  call: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  fn: authorizedSettlerSigner()(address)
  is: '0x25dca279af1dc898e733ba59234193351de88de7'
  says: the stored signer is 0x25dc...8de7
  for:
  - evidence-2
  - what
- id: signer-eoa
  code: '0x25dca279af1dc898e733ba59234193351de88de7'
  is: empty
  says: 'the signer account has no code: a plain key'
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x25dca279af1dc898e733ba59234193351de88de7'
  is: 393
  says: the signer account has sent 393 transactions
  for:
  - notes
- id: admin
  call: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x25dca279af1dc898e733ba59234193351de88de7'
  is: true
  says: 0x25dc...8de7 holds the admin role
  for:
  - action
  - evidence-1
  - evidence-2
- id: settler
  call: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x6666bf5bfee463d10a7fc50448047f8a53b7762d7e28fbc5c643182785f3fd3f'
  - '0x25dca279af1dc898e733ba59234193351de88de7'
  is: true
  says: 0x25dc...8de7 holds SETTLER_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: unpaused
  call: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  fn: paused()(bool)
  is: false
  says: the gateway is not paused
  for:
  - what
- id: sgt-valid
  call: '0x3aaef7f08ca13fda25304044661f799d22d43595'
  fn: isValidSGT(address)(bool)
  args:
  - '0x957f521a1b3264c9c6d77e9a2d99fc9614fe4bec'
  is: true
  says: the factory accepts SGT2 0x957f...4bec as a valid SGT
  for:
  - what
- id: minter
  call: '0x957f521a1b3264c9c6d77e9a2d99fc9614fe4bec'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  is: true
  says: the gateway holds MINTER_ROLE on SGT2
  for:
  - what
- id: sim-zero
  call: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  data: '0xe5d61a6d00000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000025dca279af1dc898e733ba59234193351de88de7000000000000000000000000000000000000000000000000000000174876e7ff00000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x0d7e0f9b0826c985542209ea6db1d98f42524166':
      stateDiff:
        '0x3e87fed9cda08916963d72e57b2df7d16ecabb7fb7fd2260730e0e3fdf688f9a': '0x00000000000000000000000025dca279af1dc898e733ba59234193351de88de7'
        '0x3e87fed9cda08916963d72e57b2df7d16ecabb7fb7fd2260730e0e3fdf688f9b': '0x0000000000000000000000000000000000000000000000000000000002160ec0'
        '0x3e87fed9cda08916963d72e57b2df7d16ecabb7fb7fd2260730e0e3fdf688f9d': '0x000000000000000000000000957f521a1b3264c9c6d77e9a2d99fc9614fe4bec'
  reverts_with: '0xf645eedf'
  says: with a pending subscription planted, a signature that recovers zero reverts with ECDSAInvalidSignature()
  for:
  - justification
  - what
- id: sim-direct
  call: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  data: '0xd752510300000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000025dca279af1dc898e733ba59234193351de88de7'
  from: '0x25dca279af1dc898e733ba59234193351de88de7'
  override:
    '0x0d7e0f9b0826c985542209ea6db1d98f42524166':
      stateDiff:
        '0x3e87fed9cda08916963d72e57b2df7d16ecabb7fb7fd2260730e0e3fdf688f9a': '0x00000000000000000000000025dca279af1dc898e733ba59234193351de88de7'
        '0x3e87fed9cda08916963d72e57b2df7d16ecabb7fb7fd2260730e0e3fdf688f9b': '0x0000000000000000000000000000000000000000000000000000000002160ec0'
        '0x3e87fed9cda08916963d72e57b2df7d16ecabb7fb7fd2260730e0e3fdf688f9d': '0x000000000000000000000000957f521a1b3264c9c6d77e9a2d99fc9614fe4bec'
  is: 0x
  says: the same pending subscription settles by direct call from 0x25dc...8de7
  for:
  - action
  - justification
  - what
- id: sim-other
  call: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  data: '0xd752510300000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000025dca279af1dc898e733ba59234193351de88de7'
  from: '0x3333333333333333333333333333333333333333'
  override:
    '0x0d7e0f9b0826c985542209ea6db1d98f42524166':
      stateDiff:
        '0x3e87fed9cda08916963d72e57b2df7d16ecabb7fb7fd2260730e0e3fdf688f9a': '0x00000000000000000000000025dca279af1dc898e733ba59234193351de88de7'
        '0x3e87fed9cda08916963d72e57b2df7d16ecabb7fb7fd2260730e0e3fdf688f9b': '0x0000000000000000000000000000000000000000000000000000000002160ec0'
        '0x3e87fed9cda08916963d72e57b2df7d16ecabb7fb7fd2260730e0e3fdf688f9d': '0x000000000000000000000000957f521a1b3264c9c6d77e9a2d99fc9614fe4bec'
  reverts_with: '0xe2517d3f'
  says: a direct call from an account without SETTLER_ROLE reverts
  for:
  - notes
- id: sim-rotate
  call: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  data: '0x1fcea2bb0000000000000000000000004444444444444444444444444444444444444444'
  from: '0x25dca279af1dc898e733ba59234193351de88de7'
  is: 0x
  says: setAuthorizedSettlerSigner called by 0x25dc...8de7 succeeds at the block
  for:
  - action
- id: no-1271
  bytecode: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the runtime code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature(bytes,bytes) selector in the runtime code
  for:
  - notes
- id: req-inc
  source: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  file: src/subscription/SubscriptionGateway.sol
  line: 153
  has: totalSubscriptionRequests++;
  says: each subscription raises totalSubscriptionRequests by one
  for:
  - evidence-2
- id: req-now
  call: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  fn: totalSubscriptionRequests()(uint256)
  is: 3
  says: three subscriptions in all at the block
  for:
  - evidence-2
  - whose
- id: req-before
  call: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  fn: totalSubscriptionRequests()(uint256)
  is: 2
  at: 23921474
  says: two subscriptions at block 23,921,474
  for:
  - evidence-2
- id: req-at
  call: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  fn: totalSubscriptionRequests()(uint256)
  is: 3
  at: 23921475
  says: the third subscription at block 23,921,475
  for:
  - evidence-2
- id: ful-now
  call: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  fn: totalSubscriptionFulfillments()(uint256)
  is: 3
  says: 'three settlements in all at the block: none pending'
  for:
  - evidence-2
- id: ful-before
  call: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  fn: totalSubscriptionFulfillments()(uint256)
  is: 2
  at: 24280611
  says: two settlements at block 24,280,611
  for:
  - evidence-2
- id: ful-at
  call: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  fn: totalSubscriptionFulfillments()(uint256)
  is: 3
  at: 24280612
  says: the third settlement at block 24,280,612
  for:
  - evidence-2
- id: usdc-bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  is: 0
  says: the gateway holds no USDC
  for:
  - whose
- id: eth-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  is: 0
  says: the gateway holds no ETH
  for:
  - whose
- id: last-tx
  tx: '0x140ea6b478c7c52f794e1c6aca27ba38f804ada1459145804b504b20c79207c6'
  to: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  ok: true
  says: the third settlement, a successful transaction to the gateway
  for:
  - evidence-2
- id: req-1
  logs: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  topic: '0x381f0069618a2575df668ecd0bd26aaa2e2cdcd247e83a313f5bebb7368d2549'
  from: 23908220
  to: 23908220
  topics:
  - '0x454d7a5f6053b2385a1027cf9475e6ed46ea043b15ed6b0474805fdedd2e6e3f'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x00000000000000000000000025dca279af1dc898e733ba59234193351de88de7'
  count: 1
  says: subscription 1 at block 23,908,220 was paid by 0x25dc...8de7
  for:
  - evidence-2
  - whose
- id: req-2
  logs: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  topic: '0x381f0069618a2575df668ecd0bd26aaa2e2cdcd247e83a313f5bebb7368d2549'
  from: 23915686
  to: 23915686
  topics:
  - '0x80028f39df3e1b6863256039050e5fb74613c1b127a586ac3703f98565dcaee7'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x00000000000000000000000025dca279af1dc898e733ba59234193351de88de7'
  count: 1
  says: subscription 2 at block 23,915,686 was paid by 0x25dc...8de7
  for:
  - evidence-2
  - whose
- id: req-3
  logs: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  topic: '0x381f0069618a2575df668ecd0bd26aaa2e2cdcd247e83a313f5bebb7368d2549'
  from: 23921475
  to: 23921475
  topics:
  - '0xd02c04651e49e6b2e3f4faf5e9a9a9ba6c3477bd5e8c33310e4c7d27168db8cc'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - '0x00000000000000000000000025dca279af1dc898e733ba59234193351de88de7'
  count: 1
  says: subscription 3 at block 23,921,475 was paid by 0x25dc...8de7
  for:
  - evidence-2
  - whose
- id: ful-1
  logs: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  topic: '0x14ca0a4b2770971cd2ca24c6e8c11f330912d71c57aeb717a92f95ea1a5a664a'
  from: 23908659
  to: 23908659
  has: 957f521a1b3264c9c6d77e9a2d99fc9614fe4bec000000000000000000000000000000000000000000000000000000000000000000000000000000000000000025dca279af1dc898e733ba59234193351de88de7
  says: settlement 1 at block 23,908,659 was a direct confirmation (type 0) executed by 0x25dc...8de7
  for:
  - evidence-2
- id: ful-2
  logs: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  topic: '0x14ca0a4b2770971cd2ca24c6e8c11f330912d71c57aeb717a92f95ea1a5a664a'
  from: 23915785
  to: 23915785
  has: 6446650b48a5227296e81dd4c4744d015f05ee8e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000025dca279af1dc898e733ba59234193351de88de7
  says: settlement 2 at block 23,915,785 was a direct confirmation (type 0) executed by 0x25dc...8de7
  for:
  - evidence-2
- id: ful-3
  logs: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  topic: '0x14ca0a4b2770971cd2ca24c6e8c11f330912d71c57aeb717a92f95ea1a5a664a'
  from: 24280612
  to: 24280612
  has: 957f521a1b3264c9c6d77e9a2d99fc9614fe4bec000000000000000000000000000000000000000000000000000000000000000000000000000000000000000025dca279af1dc898e733ba59234193351de88de7
  says: settlement 3 at block 24,280,612 was a direct confirmation (type 0) executed by 0x25dc...8de7
  for:
  - evidence-2
- id: gas
  bytecode: '0x0d7e0f9b0826c985542209ea6db1d98f42524166'
  has: 82805260015afa
  says: the recovery's STATICCALL to precompile 0x01 is given all remaining gas (GAS before STATICCALL)
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0d7e0f9b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SubscriptionGateway: one EOA 0x25dc is signer, admin and settler. confirmBySignature reverts ECDSAInvalidSignature()
    on a zero recovery, but the same key settles directly with confirmSubscription (SETTLER_ROLE), so a key with
    code loses only the signed shortcut. Moved from PQ-17 to PQ-19 under ''Choosing between patterns'' step 3. Not
    PQ-15: all 3 subscriptions are settled. Live but unused: the admin key made all 3; no subscription since block
    23,921,475. Holds no USDC or ETH (whose = operator). INFORMATIONAL, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks support PQ-19: the live ECDSA confirmation path fails after signer migration, while that signer's direct settlement remains available; no duplicate exists."
  claims: "d368f080ac990e09bc22e44ac9098ae2b427b43a1e8bb90163c3527f5b154b49"
related: []
---

## What happens

This gateway takes USDC for fund subscriptions and mints SGT when its settler confirms, directly or by an ECDSA signature any relayer submits; the signed path is live. If the signer's account takes real code, signed confirmations revert while direct ones work; an EIP-7702 delegation keeps signing.

## Evidence

- [confirmBySignature](https://etherscan.io/address/0x0d7e0f9b0826c985542209ea6db1d98f42524166#code) recovers the signer with ECDSA and requires the stored key, which the admin can replace.
- One plain key is signer, admin and settler. It paid all three subscriptions, the last at block 23,921,475, and settled each directly, the [last](https://etherscan.io/tx/0x140ea6b478c7c52f794e1c6aca27ba38f804ada1459145804b504b20c79207c6) at block 24,280,612.

## Reviewer notes

### Mechanism

subscribe (line 136) pulls the caller's USDC straight to the immutable TREASURY and records a pending subscription; the caller must pass the validator. confirmSubscription (lines 159-182), for SETTLER_ROLE only, and confirmBySignature (lines 185-217), open to any relayer, both mark the subscription fulfilled and mint SGT to the user. confirmBySignature recovers an EIP-712 Confirm message with OpenZeppelin ECDSA.recover and requires authorizedSettlerSigner. Under EIP-8151 a signer with real code recovers zero, and OpenZeppelin reverts with ECDSAInvalidSignature() before the comparison; the check would also refuse zero. At the block the gateway is unpaused, the signer is 0x25dc...8de7, a plain key with 393 transactions, which also holds the admin role and SETTLER_ROLE, and the gateway can mint SGT2, which the factory accepts: the signed path is live. The admin can point setAuthorizedSettlerSigner at another key, and the settler can settle by direct call. The key's three subscriptions are its own, all settled by direct call; requests and settlements both stand at 3, with no subscription since block 23,921,475 and no settlement since block 24,280,612 (both counters only increase). The gateway holds no USDC or ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the runtime code.
- Ruled out: a signature another party relies on later: the confirmation is checked in the same call that mints, and no subscription is pending (requests and settlements both 3).
- Ruled out: a break with nobody migrating: the recovery's call to the precompile forwards all remaining gas, no fixed amount.
- Ruled out: a stored-key notice: the signer's own account settles the same subscription by direct call, simulated at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
