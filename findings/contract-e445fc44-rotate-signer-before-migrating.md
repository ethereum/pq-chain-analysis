---
id: contract-e445fc44-rotate-signer-before-migrating
format: 2
title: Swap users' refunds lock if every validator key moves to real code
status: candidate
severity: CRITICAL
justification: Users submit validator signatures; a validator is replaced only with validators' signatures, and only
  they vouch.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  code: bytecode
  code_url: https://etherscan.io/address/0xe445fc44a267dfb02ea116ad43f6788e91df44c8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Replace a validator key with setValidator, signed by the current threshold, before that validator's account
  takes real code.
evidence_level: bytecode
checks:
- id: sel-check
  selector: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: checkSignatures(bytes32,bytes[])
  says: the contract has checkSignatures
  for:
  - evidence-1
- id: sel-setval
  selector: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: setValidator(address,bool,uint256,bytes[])
  says: the contract has setValidator
  for:
  - action
  - evidence-2
- id: sel-setthr
  selector: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: setThreshold(uint256,uint256,bytes[])
  says: the contract has setThreshold
  for:
  - notes
- id: no1271
  selector: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 isValidSignature of its own
  for:
  - notes
- id: threshold
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: threshold()(uint256)
  is: 1
  says: one validator signature is enough at the block
  for:
  - evidence-2
  - justification
  - what
- id: nonce
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: nonce()(uint256)
  is: 3
  says: the setter nonce is 3 at the block
  for:
  - notes
- id: sig-pass
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  data: '0x5a0f883052982f0504a06c9538d24d6a946e1c12e874e9144e00d7bd3329ab797e4c3c830000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041e283a878dc7c4412232ba959ce7e9f699b80319377fca5e80ec82bda60d75996109045b19bc8d137448627134e7a724a61fcba75017fe822f7e77ec291a6cdbe1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xe445fc44a267dfb02ea116ad43f6788e91df44c8':
      stateDiff:
        '0xf941e9456f5ae2a65108d9d8a2456faf6903e35d5891d5f0cccf2450a8c0d425': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with a test key written into the validator mapping, checkSignatures accepts that key's ECDSA signature
  for:
  - what
- id: sig-other
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  data: '0x5a0f883052982f0504a06c9538d24d6a946e1c12e874e9144e00d7bd3329ab797e4c3c830000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041e283a878dc7c4412232ba959ce7e9f699b80319377fca5e80ec82bda60d75996109045b19bc8d137448627134e7a724a61fcba75017fe822f7e77ec291a6cdbe1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: ERR_NOT_VALIDATOR
  says: the same signature from a key that is not a stored validator reverts ERR_NOT_VALIDATOR
  for:
  - what
- id: zero-recover
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  data: '0x5a0f883052982f0504a06c9538d24d6a946e1c12e874e9144e00d7bd3329ab797e4c3c830000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a signature that recovers zero reverts ''ECDSA: invalid signature'' before any validator lookup'
  for:
  - evidence-1
  - what
- id: zero-not-validator
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: validators(address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: false
  says: the zero address is not a validator, so the revert above comes before the lookup
  for:
  - evidence-1
  - what
- id: rotate-ok
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  data: '0xda8bd3fe000000000000000000000000000000000000000000000000000000000000c0de000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041dbb3f3fce85b1ecbc0ffe739a5783d3350a28ba2480b12337992deac239e4e177646a5037c02aae912d3b3a308d6f3256ab1aeadd4a1bb9ae6a1bd104a50e8731c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xe445fc44a267dfb02ea116ad43f6788e91df44c8':
      stateDiff:
        '0xf941e9456f5ae2a65108d9d8a2456faf6903e35d5891d5f0cccf2450a8c0d425': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: setValidator adding a new validator passes with one stored validator's signature over the nonce-3 message
  for:
  - action
  - evidence-2
  - justification
- id: rotate-refused
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  data: '0xda8bd3fe000000000000000000000000000000000000000000000000000000000000c0de000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041dbb3f3fce85b1ecbc0ffe739a5783d3350a28ba2480b12337992deac239e4e177646a5037c02aae912d3b3a308d6f3256ab1aeadd4a1bb9ae6a1bd104a50e8731c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: ERR_NOT_VALIDATOR
  says: the same setValidator signed by a key that is not a validator reverts ERR_NOT_VALIDATOR
  for:
  - evidence-2
  - justification
  - what
- id: count-ok
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  data: '0x935d91dd000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041639876431e0c9c29c2f0e5cb5050e26dc50b5c37aa360dd8ff9a59f55d2dd1eb42f3100dc6d03d34e2aebbff0c08174be87111ae83a44cb9b62cb53e3c860f0e1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xe445fc44a267dfb02ea116ad43f6788e91df44c8':
      stateDiff:
        '0xf941e9456f5ae2a65108d9d8a2456faf6903e35d5891d5f0cccf2450a8c0d425': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: a validator-signed setThreshold to 5 passes
  for:
  - what
- id: count-max
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  data: '0x935d91dd000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041944c7ba09431060a9a5b1d505638b3920c3b964a506a48fba24338794980ed6374ec0fd12827b94a860d78af2291aba3d8bb8452cacf7e1ff0211dc708e9ae791c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xe445fc44a267dfb02ea116ad43f6788e91df44c8':
      stateDiff:
        '0xf941e9456f5ae2a65108d9d8a2456faf6903e35d5891d5f0cccf2450a8c0d425': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: ERR_INVALID_THRESHOLD
  says: 'setThreshold to 6 reverts ERR_INVALID_THRESHOLD: the stored validator count is 5'
  for:
  - what
- id: gas
  bytecode: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  has: 5afa
  says: the precompile call forwards all remaining gas (GAS then STATICCALL)
  for:
  - notes
- id: owner
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: owner()(address)
  reverts: true
  says: the contract has no owner() to replace validators without signatures
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: sup
  call: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  fn: supervisor()(address)
  is: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  says: the swapper names this contract its supervisor
  for:
  - evidence-3
  - what
- id: paused
  call: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  fn: paused()(bool)
  is: true
  says: the swapper is paused at the block
  for:
  - evidence-3
  - what
- id: unpause
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: XSwapper.sol
  line: 388
  has: function unpause() external onlyRole(ROLE_MANAGER)
  says: the swapper's manager role can unpause it
  for:
  - notes
- id: refund-sig
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: XSwapper.sol
  lines:
  - 336
  - 343
  has: supervisor.checkSignatures(sigIdHash, signatures);
  says: the swapper's refund needs the supervisor's signature check
  for:
  - evidence-3
  - what
- id: claim-sig
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: XSwapper.sol
  lines:
  - 316
  - 323
  has: supervisor.checkSignatures(sigIdHash, signatures);
  says: the swapper's claim needs the supervisor's signature check
  for:
  - evidence-3
  - what
- id: refund-pay
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: XSwapper.sol
  line: 347
  has: _safeTransferAsset(request.sender, request.YPoolToken, request.YPoolTokenAmount - refundGasFee);
  says: a refund pays the deposit back to the user who made it
  for:
  - whose
- id: refund-open
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: XSwapper.sol
  line: 336
  has: function refund(uint256 _swapId, address gasFeeReceiver, bytes[] memory signatures) external whenNotPaused {
  says: the swapper's refund has no caller check beyond the pause, so the user or anyone submits the validators' signatures
  for:
  - justification
  - what
- id: req3
  call: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  fn: swapRequests(uint256)(uint32,uint256,address,address,uint256,uint256,uint256,address,uint8)
  args:
  - 3
  is:
  - 43114
  - 3
  - '0x37d6da103946ad22c18e75356f9ea9616b96fc2a'
  - '0x37d6da103946ad22c18e75356f9ea9616b96fc2a'
  - 49864213
  - 900000
  - 700000
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 0
  says: swap 3, 49864213 USDC units of one user, is open
  for:
  - what
  - whose
- id: req4
  call: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  fn: swapRequests(uint256)(uint32,uint256,address,address,uint256,uint256,uint256,address,uint8)
  args:
  - 4
  is:
  - 1818
  - 4
  - '0xb79f96cd3d939fd26c1b583d57f78fb4b503973a'
  - '0xb79f96cd3d939fd26c1b583d57f78fb4b503973a'
  - 49870996
  - 900000
  - 600000
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 0
  says: swap 4, 49870996 USDC units of another user, is open
  for:
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  is: 99735209
  says: the swapper holds 99735209 USDC units, the two open deposits
  for:
  - what
  - whose
- id: other-copy
  call: '0x73ce60416035b8d7019f6399778c14ccf5c9c7a1'
  fn: supervisor()(address)
  is: '0x778c974568e376146dbc64ff12ad55b2d1c4133f'
  says: the other swapper of this code uses another supervisor
  for:
  - notes
- id: no-sigs
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  data: '0x5a0f883052982f0504a06c9538d24d6a946e1c12e874e9144e00d7bd3329ab797e4c3c8300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: ERR_NOT_ENOUGH_SIGNATURES
  says: checkSignatures with no signature reverts ERR_NOT_ENOUGH_SIGNATURES
  for:
  - notes
- id: no-pause
  selector: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: paused()
  absent: true
  says: the contract has no paused() flag
  for:
  - notes
- id: slot-count
  storage: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  slot: '0x2'
  is: 5
  says: validatorsNum is 5
  for:
  - notes
- id: v1
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: validators(address)(bool)
  args:
  - '0xb330c443f7563ba7d609ece7fb4fc24606eaada1'
  is: true
  says: constructor validator 1 is a validator
  for:
  - notes
- id: v2
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: validators(address)(bool)
  args:
  - '0xceb4f098b7251ff7ba6ef7c32db4bce15e399678'
  is: true
  says: constructor validator 2 is a validator
  for:
  - notes
- id: v3
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: validators(address)(bool)
  args:
  - '0x1f2c8721ab5621b5204d397e648eac1c7bda55cb'
  is: true
  says: added validator 3 is a validator
  for:
  - notes
- id: v4
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: validators(address)(bool)
  args:
  - '0xa87bf57b5f4d96769bc20b85dd36b753cd009832'
  is: true
  says: added validator 4 is a validator
  for:
  - notes
- id: v5
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: validators(address)(bool)
  args:
  - '0xd65c52ec461105d2edf8629c9f2b51bbf97edc8a'
  is: true
  says: added validator 5 is a validator
  for:
  - notes
- id: v1-code
  code: '0xb330c443f7563ba7d609ece7fb4fc24606eaada1'
  is: empty
  says: validator 1 has no code
  for:
  - notes
- id: v2-code
  code: '0xceb4f098b7251ff7ba6ef7c32db4bce15e399678'
  is: empty
  says: validator 2 has no code
  for:
  - notes
- id: v3-code
  code: '0x1f2c8721ab5621b5204d397e648eac1c7bda55cb'
  is: empty
  says: validator 3 has no code
  for:
  - notes
- id: v4-code
  code: '0xa87bf57b5f4d96769bc20b85dd36b753cd009832'
  is: empty
  says: validator 4 has no code
  for:
  - notes
- id: v5-code
  code: '0xd65c52ec461105d2edf8629c9f2b51bbf97edc8a'
  is: empty
  says: validator 5 has no code
  for:
  - notes
- id: mgr
  call: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf206625bad3d9112d5609b8d356e6fbd514cd1f69980d4ce2b3e6e68e1789ace'
  - '0x51c289a2c7ae30bc39d60f0d210cc17fa15c8950'
  is: true
  says: 0x51c289a2… holds ROLE_MANAGER and can unpause
  for:
  - notes
- id: mgr-code
  code: '0x51c289a2c7ae30bc39d60f0d210cc17fa15c8950'
  is: delegation
  says: the manager is a live delegated account, not a dead address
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
- who: r-e445fc44, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified supervisor of swapper 0x2ebe0075 (bytecode, so a candidate): checkSignatures needs
    one ECDSA signature from a stored validator (5 validators, threshold 1); no ERC-1271; a zero recovery reverts
    first. Validators can replace one another through setValidator, signed by the threshold. Live here. Claims and
    refunds through the paused swapper are dormant; its manager 0x51c289a2 (a live EIP-7702 account) can unpause,
    and the swapper cannot change its supervisor. It holds 99,735,209 USDC units of two open deposits. LOW -> INFORMATIONAL
    PQ-17; impact funds-locked if the validators migrate unprepared. Reader''s correction after the refuter: answered
    the author''s two questions from the refuter''s checks (all five validators have no code; the manager is live).
    Added checks slot-count, v1-v5, v1-code to v5-code, mgr and mgr-code; mechanism trimmed. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: brief.md confirms live validator checks, zero-recovery rejection and signed key rotation; the funded swapper uses this supervisor and can unpause; no duplicate exists."
  claims: "afe2fd1c7c331d6a4b99779352d6f3e3775150739f0af8106f48ada6df476c3e"
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: zero-recover, rotate-ok/rotate-refused and refund-sig/refund-open settle it: users submit validator signatures and only validators' signatures replace one; XSwapper has no other refund exit"
  claims: "aa2f5a7cf085892e0d307dfa50593644e7c49e13e26d3a0156bf5bdd39590eb1"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 43 checks and the header facts re-ran ok, no other card covers it; a quorum that needs no single key replaces keys (setValidator), so HIGH by R4 (the lead's reading, 2026-12-25)."
  claims: "1aa29de008accb6dde85b9128ab5facb127eec8007895712322bb382d43fd68d"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 43 checks and the header facts re-ran ok at the card's block (ref checks are written records). Only the signers' own signatures replace the set (setValidator); the checks show no owner, admin, upgrade or trusting contract that can change the verification without them. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "4f3b297451b8dbce19a0c82d6b22503388e6849e4480d3839cb7e971f39edad4"
related: []
---

## What happens

This contract keeps five validators and accepts a request one of them signs. A paused swapper holding two users' deposits uses it for refunds anyone submits. A validator with real code stops counting, and replacing one needs validator signatures. Warming does not help; only validators can vouch.

## Evidence

- [checkSignatures](https://etherscan.io/address/0xe445fc44a267dfb02ea116ad43f6788e91df44c8#code) reverts on a zero recovery before it looks up the stored validators.
- [setValidator](https://etherscan.io/address/0xe445fc44a267dfb02ea116ad43f6788e91df44c8#code) adds or removes a validator when one current validator signs, the threshold at this block.
- [refund and claim](https://etherscan.io/address/0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04#code) of the paused swapper call this contract's checkSignatures.

## Reviewer notes

### Mechanism

The code is unverified. The swapper 0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04 names it supervisor, and every step below was simulated at the block. checkSignatures reverts ERR_NOT_ENOUGH_SIGNATURES below the threshold, then recovers each of the first threshold signatures with OpenZeppelin ECDSA, forwarding all gas to the precompile, and reverts ERR_NOT_VALIDATOR unless the signer is a stored validator. A signature that recovers zero reverts 'ECDSA: invalid signature' before that lookup. Under EIP-8151 a validator whose account has real code recovers zero, so its signature reverts that way; there is no ERC-1271 path. setValidator and setThreshold need the current nonce and the threshold of validator signatures. setValidator adds or removes one validator; setThreshold allows at most the validator count. With a test key written into the validator mapping, checkSignatures, setValidator and setThreshold(5) pass and setThreshold(6) reverts ERR_INVALID_THRESHOLD, so five validators are stored. At the block the threshold is 1 and the nonce 3. No pause or owner guards these functions, so the signed path here is live. The swapper's refund and claim call checkSignatures, and refund pays the deposit back to its sender. The swapper holds 99735209 USDC units, open swaps 3 and 4. It is paused and its manager role can unpause it, so refunds and claims are dormant, not closed. All five validators have no code; swapper manager 0x51c289a2 is a live EIP-7702 account that can unpause.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators with real code: the code has no isValidSignature, and a zero recovery reverts before the validator lookup.
- Ruled out: a direct path: owner() reverts, and setValidator signed by a non-validator reverts ERR_NOT_VALIDATOR.
- Ruled out: a fixed gas amount: the precompile call forwards all remaining gas.
- Ruled out: the other swapper of the same code, 0x73ce60416035b8d7019f6399778c14ccf5c9c7a1, names another supervisor, 0x778c974568e376146dbc64ff12ad55b2d1c4133f; this card is about this supervisor alone.
- Ruled out: funds at this address: it holds no ETH.
- Ruled out: a pause on this contract: it has no paused() flag, and checkSignatures with no signature reverts ERR_NOT_ENOUGH_SIGNATURES, the threshold guard.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: #3445: kept with unfixed: third-party: users submit validator signatures, and only validators' signatures replace a validator.
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: a quorum that needs no single key replaces keys (setValidator).
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
