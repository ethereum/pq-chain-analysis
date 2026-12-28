---
id: xswapper-2ebe0075-rotate-signer-before-migrating
format: 2
title: Users' swap refunds lock once every validator's account takes real code
status: candidate
severity: CRITICAL
justification: Users submit validator signatures they cannot make vouch; only validators' own signatures replace a
  validator.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  name: XSwapper
  code: verified
  code_url: https://etherscan.io/address/0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04#code
  copies: 2
  family: d3442d1075be2cdd4f22e6518b1a0209
  upgradeable: 'no'
value:
  usd: 124
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: Replace any validator key with the supervisor's setValidator before moving that validator's account to real
  code.
evidence_level: source
checks:
- id: sup
  call: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  fn: supervisor()(address)
  is: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  says: the swapper's supervisor contract
  for:
  - evidence-1
  - what
- id: paused
  call: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  fn: paused()(bool)
  is: true
  says: the swapper is paused at the block
  for:
  - what
- id: unpause
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: XSwapper.sol
  line: 388
  has: function unpause() external onlyRole(ROLE_MANAGER)
  says: only the manager role can unpause
  for:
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
  says: swap 3, 49.864213 USDC of one user, is still open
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
  says: swap 4, 49.870996 USDC of another user, is still open
  for:
  - what
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  is: 99735209
  says: the swapper holds exactly the two open deposits in USDC
  for:
  - what
  - whose
- id: refund-sig
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: XSwapper.sol
  lines:
  - 336
  - 343
  has: supervisor.checkSignatures(sigIdHash, signatures);
  says: refund needs the supervisor's signature check
  for:
  - evidence-1
  - what
- id: refund-pay
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: XSwapper.sol
  line: 347
  has: _safeTransferAsset(request.sender, request.YPoolToken, request.YPoolTokenAmount - refundGasFee);
  says: a refund pays the deposit back to the user who made it
  for:
  - whose
- id: claim-sig
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: XSwapper.sol
  lines:
  - 316
  - 323
  has: supervisor.checkSignatures(sigIdHash, signatures);
  says: claim needs the supervisor's signature check
  for:
  - evidence-1
  - what
- id: recover
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: Supervisor.sol
  line: 54
  has: address recovered = sigIdHash.recover(signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-2
  - justification
  - what
- id: member
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: Supervisor.sol
  line: 55
  has: require(validators[recovered], "ERR_NOT_VALIDATOR");
  says: the recovered address must be a stored validator
  for:
  - evidence-2
  - justification
  - what
- id: rotate
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: Supervisor.sol
  lines:
  - 86
  - 105
  has: validators[_validator] = false;
  says: setValidator adds or removes a validator when the current validators sign
  for:
  - action
  - justification
- id: sel-check
  selector: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: checkSignatures(bytes32,bytes[])
  says: the supervisor at the block has checkSignatures
  for:
  - evidence-2
  - what
- id: sel-setval
  selector: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: setValidator(address,bool,uint256,bytes[])
  says: the supervisor at the block has setValidator
  for:
  - action
- id: threshold
  call: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  fn: threshold()(uint256)
  is: 1
  says: one validator signature suffices at the block
  for:
  - notes
  - what
- id: vnum-decl
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: Supervisor.sol
  line: 24
  has: uint256 private validatorsNum;
  says: the supervisor's third storage variable (slot 2, after chainId and the validators mapping) counts validators
  for:
  - what
- id: vnum
  storage: '0xe445fc44a267dfb02ea116ad43f6788e91df44c8'
  slot: '0x2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000005'
  says: the supervisor has five validators at the block
  for:
  - what
- id: refund-open
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: XSwapper.sol
  line: 336
  has: function refund(uint256 _swapId, address gasFeeReceiver, bytes[] memory signatures) external whenNotPaused {
  says: refund has no caller check beyond the pause
  for:
  - justification
  - what
- id: claim-open
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: XSwapper.sol
  line: 316
  has: function claim(uint256 _swapId, bytes[] memory signatures) external whenNotPaused {
  says: claim has no caller check beyond the pause
  for:
  - what
- id: rotate-sigs
  source: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  file: Supervisor.sol
  line: 94
  has: checkSignatures(sigIdHash, signatures);
  says: setValidator needs the current validators' signatures, with no caller check
  for:
  - justification
  - what
- id: manager
  call: '0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf206625bad3d9112d5609b8d356e6fbd514cd1f69980d4ce2b3e6e68e1789ace'
  - '0x51c289a2c7ae30bc39d60f0d210cc17fa15c8950'
  is: 'true'
  says: 0x51c289a2, the deployer's named manager, holds ROLE_MANAGER at the block
  for:
  - notes
- id: manager-live
  nonce: '0x51c289a2c7ae30bc39d60f0d210cc17fa15c8950'
  min: 869
  says: the manager key has sent 869 transactions
  for:
  - notes
- id: manager-code
  code: '0x51c289a2c7ae30bc39d60f0d210cc17fa15c8950'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the manager is a key with an EIP-7702 delegation, so it can still send
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2ebe0075, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-36, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: XSwapper refunds and claims swaps only on a validator''s ECDSA signature checked by its supervisor
    0xe445fc44, where validators can be replaced; paused, but the manager (a live key) can unpause: INFORMATIONAL
    under PQ-17 (was LOW), funds-locked. A candidate. Refuter agreed; no reader corrections.'
- who: "reader-36"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refund/claim call supervisor.checkSignatures (XSwapper.sol 316-351), which ECDSA-recovers stored validators (Supervisor.sol 50-59); setValidator (86-105) rotates; node reads match"
  claims: "d6b80447f040c98d1c0a8eab06a7e4d4aa6ec1d5a3e8ed240419ebb6b70cf2aa"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: refund and claim need a stored validator's ECDSA signature (Supervisor.sol 50-59), and threshold 1 with slot 2 = 5 validators shows a lock only once all five migrate; users cannot make them vouch"
  claims: "c80c22186bf31011a8c446d6ebc3eda62d63c835d0489c28642dd8ac36cc7567"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 24 checks and the header facts re-ran ok, no other card covers it; a quorum that needs no single key replaces keys (its supervisor's setValidator), so HIGH by R4 (the lead's reading, 2026-12-25)."
  claims: "ec47ef1e6b8d4aace7abfb2eeebd904629cc5539978688b7ad4143f0d4aa1c9d"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 24 checks and the header facts re-ran ok at the card's block (ref checks are written records). Only the signers' own signatures replace the set (the supervisor's setValidator, and the swapper sets its supervisor only in its constructor); the checks show no owner, admin, upgrade or trusting contract that can change the verification without them. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "3c85eb6d59895c8db8bd109220f2ec630829ec8de7aa5fc48a8c8819d8136ce1"
related: []
---

## What happens

This paused swapper holds two users' open swaps. A refund or claim, which anyone may send, needs a validator signature its supervisor checks with ECDSA. One of five validators' signatures suffices. If every validator's account takes real code, only their own code can vouch, not the user who sends.

## Evidence

- [refund and claim](https://etherscan.io/address/0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04#code) call the supervisor's checkSignatures before they release a swap.
- [checkSignatures](https://etherscan.io/address/0x2ebe00750bf83fc33c9a3e7cbd7cdd5af9fb9c04#code) recovers each signature with ECDSA and requires a stored validator.

## Reviewer notes

### Mechanism

refund (XSwapper.sol 336-351) and claim (316-334), like batchClaim and lockCloseSwap, hash the request and call supervisor.checkSignatures, which reverts unless the first threshold signatures recover, by ECDSA, to stored validators in ascending order (Supervisor.sol 50-59). refund then pays the deposit back to request.sender (347); claim moves it to the YPool vault. The supervisor at 0xe445fc44a267dfb02ea116ad43f6788e91df44c8 has threshold 1 and carries the selectors of checkSignatures, setValidator and setThreshold. setValidator (86-105) adds or removes a validator when the current threshold of validators signs. The swapper holds 99.735209 USDC, exactly the two open requests 3 and 4 of two users. It is paused; unpause needs ROLE_MANAGER (388), held at the block by 0x51c289a2 (the constructor's owner, manager, staff and worker), a key with an EIP-7702 delegation and nonce 869. refund and claim have no caller check (336, 316). Under the amended EIP-8151 a user who sends a refund loses if the check fails; warming the validator (3,000 gas, not 5,900) does not make it pass, and only the validator's own code can vouch.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: no recovery in this address's own code: the scanner is right that it calls no precompile, but every release goes through the supervisor's ECDSA check.
- Ruled out: an ERC-1271 path for validators with real code: checkSignatures has none (Supervisor.sol 50-59).
- Ruled out: a release without signatures: closeSwap (worker role) pays out of the vault for swaps from other chains and does not touch the held deposits; no owner rescue function exists in XSwapper.sol.
- Ruled out: the supervisor contract has its own row; the other copy of this code (0x73ce60416035b8d7019f6399778c14ccf5c9c7a1) is its own address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-21: sorted for the amended EIP-8151 (#3439): unfixed third-party. The manager question answered: 0x51c289a2 holds ROLE_MANAGER at the block and is a live key.
- 2026-12-25: INFORMATIONAL to HIGH by R4 (the lead's reading, 2026-12-25), not CRITICAL: a quorum that needs no single key replaces keys (its supervisor's setValidator).
- 2026-12-26: HIGH to CRITICAL by the owner's answer of 2026-12-25: the signers' own key change is no update by a live admin or owner (R4).
