---
id: rewardclaimer-959e33b1-sender-gas-limits
format: 2
title: RewardClaimer deposit withdrawals with tight limits would fail under EIP-8151
status: candidate
severity: LOW
justification: Dormant path a live Safe can reopen; a real withdrawal with 108 gas to spare runs out of gas under
  EIP-8151.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  name: RewardClaimer
  code: verified
  code_url: https://etherscan.io/address/0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe384719e13842c91f6720d832b557ed92e9461b4'
value:
  usd: 24083
  whose: users
  basis: held
activity:
  txs_90d: 980
impact: liveness
action: If STAKER's Safe reopens deposit withdrawals, have the app and wallets that build them re-estimate gas after
  EIP-8151 or pad limits.
evidence_level: executed
checks:
- id: early
  source: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  file: src/RewardClaimer.sol
  line: 177
  has: if (claimedDeposits[allocation.recipient]) return;
  says: a withdrawal with deposits already claimed checks no signature
  for:
  - notes
- id: claim-deposits
  source: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  file: src/RewardClaimer.sol
  line: 185
  has: if (!SignatureChecker.isValidSignatureNowCalldata(SIGNER, digest, signature)) {
  says: the deposit claim in withdraw checks SIGNER's signature
  for:
  - evidence-1
  - what
- id: rescue
  source: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  file: src/RewardClaimer.sol
  line: 192
  has: EscapeHatch(STAKER).rescueAssets(assets);
  says: the deposit claim then needs STAKER to accept rescueAssets from this contract
  for:
  - evidence-1
  - what
  - whose
- id: staker-owner-then
  call: '0x8c96edc82d111e3c5686f5abe738a82d54d0b887'
  fn: owner()(address)
  at: 26445261
  is: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  says: RewardClaimer owned STAKER up to block 26,445,261
  for:
  - what
- id: staker-owner-next
  call: '0x8c96edc82d111e3c5686f5abe738a82d54d0b887'
  fn: owner()(address)
  at: 26445262
  is: '0xe384719e13842c91f6720d832b557ed92e9461b4'
  says: at block 26,445,262 STAKER's owner was SIGNER
  for:
  - evidence-1
  - what
- id: staker-owner-now
  call: '0x8c96edc82d111e3c5686f5abe738a82d54d0b887'
  fn: owner()(address)
  at: 26538999
  is: '0x72b4556b385bbf9fd1671fef0734def11126dd0e'
  says: STAKER is now owned by Safe 0x72b4556b...dd0e
  for:
  - what
- id: no-right
  call: '0x8c96edc82d111e3c5686f5abe738a82d54d0b887'
  fn: hasRightUntil(address,bytes32,bytes32)(uint256)
  args:
  - '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  - '0xffffffffffffffffffffffffffffffff00000000000000000000000000000000'
  - '0xc598636fccf548e3965f4576afe7d756c8dc5e4b6518916ae98acca4926fa6a8'
  at: 26538999
  is: 0
  says: RewardClaimer holds no ASSET_RESCUER right on STAKER
  for:
  - evidence-1
  - what
- id: rescue-reverts
  call: '0x8c96edc82d111e3c5686f5abe738a82d54d0b887'
  data: '0xb7b469aa00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  at: 26538999
  reverts_with: '0x5a1b2790'
  says: rescueAssets called by RewardClaimer reverts with CallerHasNoAccess
  for:
  - evidence-1
  - what
- id: safe-thr
  call: '0x72b4556b385bbf9fd1671fef0734def11126dd0e'
  fn: getThreshold()(uint256)
  at: 26538999
  is: 2
  says: the Safe owning STAKER is live with threshold 2
  for:
  - justification
  - what
- id: tx-w
  tx: '0xa3a23c70fcca95aa7a5872c75d639f505bd2dbdf04b8604cbf8ed711ec4050a8'
  to: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  ok: true
  says: a real withdrawal that claimed deposits, limit 107,733, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-today
  replay: '0xa3a23c70fcca95aa7a5872c75d639f505bd2dbdf04b8604cbf8ed711ec4050a8'
  run: today
  ok: true
  says: the withdrawal succeeds replayed as sent
  for:
  - evidence-2
  - justification
  - what
- id: r-8151
  replay: '0xa3a23c70fcca95aa7a5872c75d639f505bd2dbdf04b8604cbf8ed711ec4050a8'
  run: eip8151
  ok: false
  says: under EIP-8151 that withdrawal runs out of gas at its limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: codefirst
  source: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/SignatureChecker.sol
  line: 49
  has: if (signer.code.length == 0) {
  says: SIGNER's code size is read before the recovery, so its address is warm
  for:
  - evidence-1
  - what
- id: ecr
  source: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA path uses the ecrecover precompile
  for:
  - evidence-1
  - what
- id: rec-gas
  bytecode: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  has: 6082015282805260015afa
  says: 'the recovery is a STATICCALL to address 1 given GAS: no fixed gas amount'
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  fn: SIGNER()(address)
  is: '0xe384719e13842c91f6720d832b557ed92e9461b4'
  says: the claim signer is 0xe384719e...61b4
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0xe384719e13842c91f6720d832b557ed92e9461b4'
  is: empty
  says: the signer has no code, so its signatures go through ecrecover
  for:
  - what
- id: cs-tx
  tx: '0x2fe3baba91cc278e2ab41522b07368241ea408cedd4ecda79f99790a6de318f1'
  to: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  ok: true
  says: a real claimAndStake, limit 116,558, gasUsed 111,348, succeeded
  for:
  - notes
- id: claim-tx
  tx: '0xc296b6312465ec8e6ad51502e097b46bdfec7d48bbf6ed483feb9500e700ef11'
  to: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  ok: true
  says: a real claim, limit 76,584, gasUsed 71,065, succeeded
  for:
  - notes
- id: rtx
  tx: '0x2edb3901ebac16e038618716b26a6ecfede81a62f391c0290a575b2da96ad72e'
  to: '0xdb9b1e94b5b69df7e401ddbede43491141047db3'
  ok: true
  says: a real relayed claim through DelegationManager, limit 184,238, succeeded
  for:
  - notes
- id: rsender
  code: '0xdc0c1a05495c06b33a232ff4b15de813583f8880'
  at: 26472195
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the claim's sender is an EIP-7702 account; its wallet sets the gas limit
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 adds 3,100 gas to a recovery of a cold address, 200 of a warm one
  for:
  - notes
- id: sender-code
  code: '0xbfc633abba99e02a5999f2f990ba6fd2d7083b95'
  is: empty
  says: 'the withdrawal''s sender has no code: its wallet sets its own gas limit'
  for:
  - action
  - evidence-2
  - justification
- id: safe-perm
  call: '0x8c96edc82d111e3c5686f5abe738a82d54d0b887'
  data: '0xcf64d4c2000000000000000000000000959e33b167e66b09cb524e610e7ef7fb0e4e2d81ffffffffffffffffffffffffffffffff00000000000000000000000000000000c598636fccf548e3965f4576afe7d756c8dc5e4b6518916ae98acca4926fa6a8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff'
  from: '0x72b4556b385bbf9fd1671fef0734def11126dd0e'
  at: 26538999
  is: 0x
  says: the Safe can give RewardClaimer the ASSET_RESCUER right back on STAKER
  for:
  - action
  - justification
  - what
- id: safe-own
  call: '0x8c96edc82d111e3c5686f5abe738a82d54d0b887'
  data: '0xf2fde38b000000000000000000000000959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  from: '0x72b4556b385bbf9fd1671fef0734def11126dd0e'
  at: 26538999
  is: 0x
  says: the Safe can transfer STAKER's ownership back to RewardClaimer
  for:
  - action
  - justification
  - what
- id: notice
  source: '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  file: src/RewardClaimer.sol
  line: 17
  has: /// @notice Reward distributor with EIP-712 signatures from an authorized claim signer.
  says: the contract distributes rewards to users
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81'
  is: '13345606618998858673'
  says: the contract holds about 13.35 ETH for rewards
  for:
  - whose
- id: staker-super-then
  call: '0xe53ec727dbdeb9e2d5456c3be40cff031ab40a55'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8c96edc82d111e3c5686f5abe738a82d54d0b887'
  is: '32807721499172317850093746'
  says: STAKER held 32.8M SUPER at the study's block
  for:
  - what
- id: staker-super-now
  call: '0xe53ec727dbdeb9e2d5456c3be40cff031ab40a55'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8c96edc82d111e3c5686f5abe738a82d54d0b887'
  is: '0'
  at: 26538999
  says: STAKER holds no SUPER today
  for:
  - what
- id: sweep
  logs: '0xe53ec727dbdeb9e2d5456c3be40cff031ab40a55'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x0000000000000000000000008c96edc82d111e3c5686f5abe738a82d54d0b887'
  from: 26444583
  to: 26444583
  count: 1
  has: 72b4556b385bbf9fd1671fef0734def11126dd0e
  says: in block 26,444,583 STAKER sent its SUPER to Safe 0x72b4...dd0e
  for:
  - what
- id: resweep
  logs: '0xe53ec727dbdeb9e2d5456c3be40cff031ab40a55'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000072b4556b385bbf9fd1671fef0734def11126dd0e'
  from: 26445442
  to: 26445442
  min: 1
  has: c9f800c5410e44a167b4a0aa4c6a2e68bee17f4c
  says: in block 26,445,442 the Safe sent the SUPER on to 0xc9f800c5...7f4c
  for:
  - what
- id: newholder-super
  call: '0xe53ec727dbdeb9e2d5456c3be40cff031ab40a55'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9f800c5410e44a167b4a0aa4c6a2e68bee17f4c'
  is: '32564595708244263480753623'
  at: 26538999
  says: 0xc9f800c5...7f4c holds 32.56M SUPER today
  for:
  - what
- id: newholder-owner
  call: '0xc9f800c5410e44a167b4a0aa4c6a2e68bee17f4c'
  fn: owner()(address)
  is: '0x72b4556b385bbf9fd1671fef0734def11126dd0e'
  at: 26538999
  says: the Safe owns it
  for:
  - what
- id: newholder-recover
  call: '0xc9f800c5410e44a167b4a0aa4c6a2e68bee17f4c'
  data: '0x1171bda9000000000000000000000000e53ec727dbdeb9e2d5456c3be40cff031ab40a550000000000000000000000008c96edc82d111e3c5686f5abe738a82d54d0b8870000000000000000000000000000000000000000000000000de0b6b3a7640000'
  from: '0x72b4556b385bbf9fd1671fef0734def11126dd0e'
  is: 0x
  at: 26538999
  says: the Safe can send SUPER from it back to STAKER (recoverERC20)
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
- who: r-959e33b1-4, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: the SUPER is not with the Safe today. The Safe sent the 32.8M SUPER it took from STAKER
    on to 0xc9f800c5410e44a167b4a0aa4c6a2e68bee17f4c at block 26,445,442 (tx 0x01454c2f2db7e8471138653a0f960950f11d4eb08e4225602baa01358f98d0ab);
    that contract, owned by the Safe, holds 32.56M SUPER, the Safe 542.7. Say: ''They have reverted since block
    26,445,262; STAKER''s SUPER now sits in 0xc9f8...7f4c, a contract its Safe owner controls and can return it
    from, along with the right.'' Back it with reswee (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: RewardClaimer: a deposit withdrawal checks SIGNER''s signature (SignatureChecker warms SIGNER; +200)
    with no fixed gas; withdrawal 0xa3a23c70, sent to RewardClaimer (108 spare by eth_call bisect), runs out of
    gas in the dossier''s EIP-8151 replay. Dormant: deposit withdrawals have reverted since block 26,445,262; STAKER''s
    SUPER now sits in 0xc9f8...7f4c, which its Safe owner controls and can return (reopen calls succeed at 26,538,999).
    Direct claims leave >= 212 spare; relayed claims are the DelegationManager row (added). LOW PQ-18, liveness,
    users, candidate (no more-gas run). The refuter''s successive objections (closure, relayed claims, reopenable,
    deposits moved twice) were each applied; the reader made the last wording fix with the refuter''s checks and
    resubmitted ACCEPTED.'
related: []
---

## What happens

A deposit withdrawal checks SIGNER's signature with no fixed gas before STAKER returns deposits; one with 108 gas to spare runs out of gas under EIP-8151. They have reverted since block 26,445,262; STAKER's SUPER now sits in 0xc9f8…7f4c, which its Safe owner controls and can return.

## Evidence

- [withdraw](https://etherscan.io/address/0x959e33b167e66b09cb524e610e7ef7fb0e4e2d81#code) checks SIGNER's signature, recovered with ecrecover, before STAKER sends the deposits; STAKER has refused it since block 26,445,262.
- [A real withdrawal](https://etherscan.io/tx/0xa3a23c70fcca95aa7a5872c75d639f505bd2dbdf04b8604cbf8ed711ec4050a8) succeeds replayed today and runs out of gas replayed under EIP-8151 at its sender's limit of 107,733.

## Reviewer notes

### Mechanism

withdraw (RewardClaimer.sol, lines 121-143) calls _claimDeposits (lines 176-194): unless deposits were claimed or the allocation is empty, it requires SignatureChecker.isValidSignatureNowCalldata(SIGNER, ...) (line 185), which reads SIGNER's code size first (warming it) and recovers with ecrecover given GAS, so EIP-8151 adds 200; then STAKER 0x8c96edc8...b887 rescueAssets sends the deposits to the user (line 192). Withdrawal 0xa3a23c70 (block 26,353,589), sent by 0xbfc633ab...3b95 to this contract, limit 107,733, gasUsed 102,627 after refunds; reader's bisect with eth_call at block 26,353,588: 107,625 passes, 108 spare. Not re-runnable. The eip8151 replay runs out of gas. Dormancy: RewardClaimer owned STAKER up to block 26,445,261; at 26,445,262 SIGNER did, from 26,445,265 Safe 0x72b4556b...dd0e (2 of 5); RewardClaimer has no ASSET_RESCUER right and rescueAssets from it reverts with CallerHasNoAccess. From the Safe at block 26,538,999, setPermit(RewardClaimer, UNIVERSAL, ASSET_RESCUER, max) and transferOwnership(RewardClaimer) on STAKER both succeed, reopening the path. Claims sent directly leave at least 212 spare by the reader's bisects (claimAndStake 0x2fe3baba 116,346 of 116,558; claim 0xc296b631 76,063 of 76,584).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a closed path: STAKER's live Safe owner can restore RewardClaimer's rescuer right or ownership with one call each, so the withdrawal path is dormant, not closed for good.
- Ruled out: direct claim and claimAndStake transactions: the tightest found leave 212 and 521 gas, above the 200 added.
- Ruled out: relayed claims (0x2edb3901, 16 spare): sent by an EIP-7702 account to DelegationManager 0xdb9b1e94...7db3, which carries them in its own row.
- Ruled out: claims through the 4337 EntryPoint: sent to the EntryPoint, not here; the refuter measured about 4,700 gas of room.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL to address 1 given GAS (bytes 60015afa).
- Ruled out: a signer migration notice: SignatureChecker asks a SIGNER with code through ERC-1271 with the full signature.
- Ruled out: the bundled steps of 0xa3a23c70: STAKER's rescueAssets checks this contract's permit, not a signature.

### Questions

- Replay 0xa3a23c70fcca95aa7a5872c75d639f505bd2dbdf04b8604cbf8ed711ec4050a8 with run eip8151_more_gas: the dossier has only its today and eip8151 runs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
