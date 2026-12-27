---
id: bridge-f15e150a-rotate-signer-before-migrating
format: 2
title: Bridge validator keys must be rotated before any account takes real code
status: confirmed
severity: CRITICAL
justification: If two hot keys take real code, users' withdrawals stop; only the validators' own cold keys can replace them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0xf15e150a8d4685b6466b2d07b644635ccfca8b11#code
  copies: 2
  family: 7764ca3b594e94169917d5a81bf41bde
  upgradeable: 'no'
  admin: '0x4809463301dea62bebf2afa086227eb95e386f22'
value:
  usd: 6
  whose: users
  basis: held
activity:
  txs_90d: 2521
impact: funds-locked
unfixed: third-party
action: Replace a validator's keys by updateValidatorSet, signed by two cold keys and sent via the owner contract,
  before they take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  line: 890
  has: address signer = ECDSA.recover(digest, signatures[i]);
  says: each signature is recovered with ECDSA, then looked up in the validator index
  for:
  - evidence-1
  - justification
  - what
- id: hotcold
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  lines:
  - 908
  - 910
  has: '? (signer == validator.hAddress) : (signer == validator.cAddress);'
  says: the recovered address must be the validator's hot key or its cold key, as the caller asks
  for:
  - what
- id: quorum
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  line: 917
  has: if (3 * cw >= 2 * tw) {
  says: the signers' weight must reach two thirds of the total weight
  for:
  - evidence-1
  - what
- id: req-hot
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  line: 727
  has: _checkForQuorum(digest, request.signatures, true);
  says: a withdrawal request needs a quorum of hot-key signatures
  for:
  - evidence-2
  - what
- id: zero
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: ECDSA.sol
  lines:
  - 181
  - 183
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is turned into an InvalidSignature error
  for:
  - evidence-1
  - what
- id: zero-revert
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: ECDSA.sol
  lines:
  - 205
  - 206
  has: revert ECDSAInvalidSignature();
  says: recover reverts on that error, so the whole call fails
  for:
  - evidence-1
  - justification
  - what
- id: uvs
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  lines:
  - 220
  - 223
  has: function updateValidatorSet( bytes calldata signedData, bytes[] calldata signatures ) external whenNotPaused
    onlyOwner {
  says: updateValidatorSet is callable by the owner only, and not while paused
  for:
  - action
  - justification
- id: uvs-cold
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  line: 255
  has: _checkForQuorum(digest, signatures, false);
  says: a new validator set needs a quorum of cold-key signatures
  for:
  - action
  - justification
  - what
- id: uvs-set
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  lines:
  - 283
  - 288
  has: _validators.push(newValidators[i]);
  says: the signed set replaces the stored validators and their keys
  for:
  - action
- id: set
  call: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  data: '0xcf331250'
  is: '0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000030000000000000000000000000fddd1c6e36a35a62f01c7fbfc4d7c301706c007000000000000000000000000b3584ee7efcce382dce26b1e61f3e685b07c6e2600000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000a9e3e51ffa2ba1e9a1d43418660974afbed3b2eb0000000000000000000000003ebfd41a3a0f4ae5669574e76bbf33b79ac9474d00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000001fd9a94bd2a5e778698488428e1432bad7f8be6000000000000000000000000d64f10531c16f36802abace31f28c0917f17a20300000000000000000000000000000000000000000000000000000000000f4240'
  says: three validators, each with a hot and a cold key and weight 1,000,000
  for:
  - what
- id: len
  call: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  fn: validatorLength()(uint256)
  is: '3'
  says: the set has three validators
  for:
  - what
- id: tw
  call: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  fn: totalValidatorWeight()(uint256)
  is: '3000000'
  says: the total weight is 3,000,000, so two validators make a quorum
  for:
  - evidence-1
  - what
- id: paused
  call: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused
  for:
  - evidence-3
- id: deposit
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  line: 807
  has: IERC20(token).safeTransferFrom(owner_, address(this), amount);
  says: deposits move the user's tokens into the bridge
  for:
  - what
  - whose
- id: finalize
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: Bridge.sol
  lines:
  - 781
  - 784
  has: IERC20(pWithdrawal.token).safeTransfer( pWithdrawal.receiver, pWithdrawal.amount );
  says: a finalized withdrawal pays the receiver from the bridge's tokens
  for:
  - what
  - whose
- id: paxg
  call: '0x45804880de22913dafe09f4980848ece6ecbaf78'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  is: '700000000000000'
  says: the bridge holds 0.0007 PAXG of deposits
  for:
  - what
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  is: '5847'
  says: the bridge holds 0.005847 USDT
  for:
  - notes
- id: owner
  call: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  fn: owner()(address)
  is: '0x4809463301dea62bebf2afa086227eb95e386f22'
  says: the owner is the admin contract 0x48094633...6f22
  for:
  - action
  - justification
- id: owner-code
  code: '0x4809463301dea62bebf2afa086227eb95e386f22'
  is: contract
  says: the owner is a contract
  for:
  - notes
- id: owner-bridge
  call: '0x4809463301dea62bebf2afa086227eb95e386f22'
  fn: bridge()(address)
  is: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  says: the owner contract administers this bridge
  for:
  - notes
- id: owner-uvs
  selector: '0x4809463301dea62bebf2afa086227eb95e386f22'
  fn: updateValidatorSet(bytes,bytes[])
  says: the owner contract has an updateValidatorSet function
  for:
  - action
- id: uvs-role
  call: '0x4809463301dea62bebf2afa086227eb95e386f22'
  fn: updateValidatorSet(bytes,bytes[])()
  args:
  - 0x
  - []
  from: '0xaca6280bb93f4e80176895be425e7e832fa687d8'
  reverts_with: '0xe2517d3f000000000000000000000000aca6280bb93f4e80176895be425e7e832fa687d887421e189bd94dc1673f0d5255fa9f0cb8ff65bb74e34e0a80b07e9f0b4e34d5'
  says: its updateValidatorSet asks for the validator-manager role
  for:
  - action
- id: admin
  call: '0x4809463301dea62bebf2afa086227eb95e386f22'
  fn: defaultAdmin()(address)
  is: '0xaca6280bb93f4e80176895be425e7e832fa687d8'
  says: the owner contract's default admin is 0xaca6280b...87d8
  for:
  - notes
- id: role-admin
  call: '0x4809463301dea62bebf2afa086227eb95e386f22'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x87421e189bd94dc1673f0d5255fa9f0cb8ff65bb74e34e0a80b07e9f0b4e34d5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers the validator-manager role
  for:
  - notes
- id: grant
  call: '0x4809463301dea62bebf2afa086227eb95e386f22'
  data: '0x2f2ff15d87421e189bd94dc1673f0d5255fa9f0cb8ff65bb74e34e0a80b07e9f0b4e34d5000000000000000000000000aca6280bb93f4e80176895be425e7e832fa687d8'
  from: '0xaca6280bb93f4e80176895be425e7e832fa687d8'
  is: 0x
  says: the default admin can grant the validator-manager role
  for:
  - action
- id: admin-code
  code: '0xaca6280bb93f4e80176895be425e7e832fa687d8'
  is: empty
  says: the default admin is a key without code
  for:
  - notes
- id: admin-nonce
  nonce: '0xaca6280bb93f4e80176895be425e7e832fa687d8'
  is: 12
  says: the default admin has nonce 12, a live key
  for:
  - action
- id: tx-req
  tx: '0x8fe990b622b7ae6fc449d1ce01085d7ccde7196e76d5f5659d9ea1e8d6df0b4c'
  to: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  ok: true
  says: a real signed withdrawal request to this bridge succeeded
  for:
  - evidence-2
- id: tx-last
  tx: '0x321113e75d9b9b21a6c6486539ed7a98071a3d914b4c2e5da3ee3be21cdfb12e'
  to: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  ok: true
  says: a batch of finalized withdrawals succeeded
  for:
  - evidence-3
- id: relayer
  call: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  fn: isRelayer(address)(bool)
  args:
  - '0xee331ab03cecfc741410c4d332cdb20e9cdf2b45'
  is: 'true'
  says: the sender of both transactions is an authorized relayer
  for:
  - evidence-2
  - evidence-3
- id: code-h1
  code: '0x0fddd1c6e36a35a62f01c7fbfc4d7c301706c007'
  is: empty
  says: validator key 0x0fddd1c6 has no code
  for:
  - evidence-2
  - what
- id: code-c1
  code: '0xb3584ee7efcce382dce26b1e61f3e685b07c6e26'
  is: empty
  says: validator key 0xb3584ee7 has no code
  for:
  - evidence-2
  - what
- id: code-h2
  code: '0xa9e3e51ffa2ba1e9a1d43418660974afbed3b2eb'
  is: empty
  says: validator key 0xa9e3e51f has no code
  for:
  - evidence-2
  - what
- id: code-c2
  code: '0x3ebfd41a3a0f4ae5669574e76bbf33b79ac9474d'
  is: empty
  says: validator key 0x3ebfd41a has no code
  for:
  - evidence-2
  - what
- id: code-h3
  code: '0x01fd9a94bd2a5e778698488428e1432bad7f8be6'
  is: empty
  says: validator key 0x01fd9a94 has no code
  for:
  - evidence-2
  - what
- id: code-c3
  code: '0xd64f10531c16f36802abace31f28c0917f17a203'
  is: empty
  says: validator key 0xd64f1053 has no code
  for:
  - evidence-2
  - what
- id: setter
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: src/Bridge.sol
  lines:
  - 220
  - 255
  has: _checkForQuorum(digest, signatures, false);
  says: updateValidatorSet needs a cold-key quorum of the current validators besides the owner
  for:
  - notes
- id: open-submit
  source: '0xf15e150a8d4685b6466b2d07b644635ccfca8b11'
  file: src/Bridge.sol
  lines:
  - 694
  - 696
  has: ) public whenNotPaused {
  says: requestWithdraw has no caller check
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f15e150a, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: one migrated key stops nothing. Two of three validators make the quorum, and _checkForQuorum
    returns as soon as it is reached (Bridge.sol 917-918), so a migrated key''s signature reverts the call only
    when it is checked before two valid ones. Fix: ''A key whose account takes real code stops counting, and a call
    that reaches its signature before two valid ones reverts; signed requests go through without it. Withdrawals
    stop only if two hot keys take code, set changes if two cold keys do; an (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Bridge: withdrawals need ECDSA of two of three validators'' hot keys, set changes two cold keys
    plus the owner contract (OZ recover reverts on an empty recovery, so a migrated key''s signature must be left
    out or come after two valid ones); the live default admin can grant the manager role. LOW -> INFORMATIONAL PQ-17,
    liveness, whose users. Refuter''s what-2 and justification fixes (two keys needed to break) applied by the reader;
    resubmitted ACCEPTED.'
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requestWithdraw is open (Bridge.sol:694-696), keys change only by owner plus cold quorum (220-255), and deposits leave only on quorum-signed paths (563-787)"
  claims: "5f2dbc498974b0f6fba15b1a3e8bfb7ccc8113e63085c8bdb10edb4aae3790f3"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 39 checks and the header facts re-ran ok, no other card covers it; a quorum that needs no single key replaces keys (updateValidatorSet), so HIGH by R4 (the lead's reading, 2026-12-25)."
  claims: "0474332c4379d9dda4b50a277e1a89cc78e22347a05053f20652242c28410de8"
- who: "skylenet:T-01a2ad80-33b5-737f-96df-24a706b43c64, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 39 checks and header facts re-ran ok: ECDSA-only two-of-three validator quorum, updateValidatorSet via the owner contract with cold keys, deposits held; no other card covers it."
  claims: "0474332c4379d9dda4b50a277e1a89cc78e22347a05053f20652242c28410de8"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 39 checks and the header facts re-ran ok at the card's block (ref checks are written records). Only the signers' own signatures replace the set (updateValidatorSet, which also needs a cold-key quorum behind the owner's call); the checks show no owner, admin, upgrade or trusting contract that can change the verification without them. By the owner's answer of 2026-12-25 the signers' own vote is no update by a live admin or owner, so the CRITICAL row applies: no update path, and people who did nothing lose funds or have them locked for good."
  claims: "611cfb2d12c1a56b45397dca4cefd62eae3a1cc3bf4e79288e7ea013b971d9fe"
related: []
---

## What happens

The bridge holds users' deposits; withdrawals need hot-key ECDSA signatures of two of three validators, and anyone sends them. A key account with real code cannot vouch there, as its code does not run in that call. Only a cold-key quorum replaces keys, so two hot keys with code stop withdrawals.

## Evidence

- [_checkForQuorum](https://etherscan.io/address/0xf15e150a8d4685b6466b2d07b644635ccfca8b11#code) recovers each signature with ECDSA, reverts on an empty recovery and needs two thirds of the weight.
- [A signed withdrawal request](https://etherscan.io/tx/0x8fe990b622b7ae6fc449d1ce01085d7ccde7196e76d5f5659d9ea1e8d6df0b4c) succeeded; none of the six validator keys has code.
- [A call](https://etherscan.io/tx/0x321113e75d9b9b21a6c6486539ed7a98071a3d914b4c2e5da3ee3be21cdfb12e) finalized withdrawals; the bridge is not paused.

## Reviewer notes

### Mechanism

requestWithdraw (Bridge.sol 694-748) builds an EIP-712 digest and calls _checkForQuorum with isHot true (line 727); finalizeWithdraw (755-787) later pays the receiver from the bridge's tokens after a 15-minute dispute period, relayer only. _checkForQuorum (864-930) recovers each 65-byte signature with OpenZeppelin ECDSA.recover (line 890), looks the address up in _validatorIndex, requires it to be the validator's hot or cold key as asked (908-910), and returns once 3*cw >= 2*tw (917). ECDSA.recover reverts with ECDSAInvalidSignature when ecrecover returns zero (ECDSA.sol 181-183, 205-206), so under EIP-8151 a signature from a key whose account has real code does not just fail to count: it reverts the whole call unless the relayer leaves it out or places it after the quorum is reached. At the block there are three validators of weight 1,000,000 each (total 3,000,000), so two of three suffice; none of the six keys has code. updateValidatorSet (220-304) is onlyOwner and needs a cold-key quorum (255); it replaces the set (283-292). The owner is the admin contract 0x4809...6f22 (bridge() is this bridge); its updateValidatorSet reverts for an account without VALIDATOR_MANAGER_ROLE, whose role admin is DEFAULT_ADMIN_ROLE, held by 0xaca6...87d8 (no code, nonce 12), which can grant it. swap (563-625), updateDisputer, removeCollateral and emergencyUnpause use the same quorum check. Amended text: requestWithdraw takes any caller (open-submit); the key's code never runs there to vouch, and only updateValidatorSet with a cold-key quorum (setter) replaces the set.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a key with code: _checkForQuorum calls only ECDSA.recover (line 890) and has no other branch.
- Ruled out: a lock when one validator migrates: two of three validators still reach the quorum, if the relayer leaves the migrated key's signature out.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas amount.
- Ruled out: a dead owner: the owner contract's default admin 0xaca6...87d8 has nonce 12 and can grant the validator-manager role (simulated grantRole from it returns success).
- Ruled out: deposit permits: depositWithPermit calls the token's permit inside try/catch and ignores a failure; that is the token's own check, not this bridge's.
- Ruled out: the old LOW rating: a validator must move its own account to real code before anything breaks, so this is a migration notice.
- Ruled out: the other address with this code is not described here; this address's own state was read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: rewritten from re-run checks.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
- 2026-12-25: INFORMATIONAL to HIGH (R4, the lead's reading).
- 2026-12-26: HIGH to CRITICAL by the owner's answer on R4.
