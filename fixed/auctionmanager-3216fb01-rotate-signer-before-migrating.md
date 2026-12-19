---
id: auctionmanager-3216fb01-rotate-signer-before-migrating
format: 2
title: Highlight auction bids stop if the executor key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the executor's account takes real code; the owner multisig can add a new executor first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3216fb0105f64cc375e2f431d1a6d00a1a955559'
  name: AuctionManager
  project: highlight
  code: verified
  code_url: https://etherscan.io/address/0x3623b747558fd041f0ba5452fc360028de4c3797#code
  proxy_of: '0x3623b747558fd041f0ba5452fc360028de4c3797'
  copies: 2
  family: cac50c25f5ec441e6eb86bd1e4bd296d
  upgradeable: 'yes'
  admin: '0xe637e568e1e12a45528aa4069fe200e4276c8ae5'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new executor with addPlatformExecutor and remove the old one before the executor key's account moves
  to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3623b747558fd041f0ba5452fc360028de4c3797'
  file: contracts/auction/AuctionManager.sol
  line: 652
  has: return _hashTypedDataV4(keccak256(_claimABIEncoded(claim))).recover(signature);
  says: the claim signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: executor-check
  source: '0x3623b747558fd041f0ba5452fc360028de4c3797'
  file: contracts/auction/AuctionManager.sol
  line: 671
  has: require(_isPlatformExecutor(signer), "Claim signer not executor");
  says: the recovered signer must be a platform executor
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x3623b747558fd041f0ba5452fc360028de4c3797'
  file: contracts/auction/AuctionManager.sol
  lines:
  - 173
  - 176
  has: function addPlatformExecutor(address _executor) external onlyOwner {
  says: the owner adds an executor
  for:
  - action
  - justification
- id: deprecate
  source: '0x3623b747558fd041f0ba5452fc360028de4c3797'
  file: contracts/auction/AuctionManager.sol
  lines:
  - 183
  - 185
  has: function deprecatePlatformExecutor(address _executor) external onlyOwner {
  says: the owner removes an executor
  for:
  - action
- id: team
  source: '0x3623b747558fd041f0ba5452fc360028de4c3797'
  file: contracts/auction/AuctionManager.sol
  line: 29
  has: '@author highlight.xyz'
  says: the verified source names Highlight as its author
  for:
  - project
  - what
- id: executors
  call: '0x3216fb0105f64cc375e2f431d1a6d00a1a955559'
  fn: platformExecutors()(address[])
  args: []
  is:
  - '0x308c9392223c1e283de54558e99344437ff623d2'
  says: one executor is set
  for:
  - evidence-2
  - what
- id: executor-code
  code: '0x308c9392223c1e283de54558e99344437ff623d2'
  is: empty
  says: the executor account has no code
  for:
  - evidence-2
  - what
- id: owner
  call: '0x3216fb0105f64cc375e2f431d1a6d00a1a955559'
  fn: owner()(address)
  args: []
  is: '0xe637e568e1e12a45528aA4069FE200E4276c8Ae5'
  says: the owner is this address
  for:
  - action
  - evidence-2
  - justification
- id: safe
  call: '0xe637e568e1e12a45528aa4069fe200e4276c8ae5'
  fn: getThreshold()(uint256)
  args: []
  is: '2'
  says: the owner is a multisig with threshold 2
  for:
  - action
  - evidence-2
  - justification
- id: safe-owners
  call: '0xe637e568e1e12a45528aa4069fe200e4276c8ae5'
  fn: getOwners()(address[])
  args: []
  is:
  - '0x259025fd2c6db9816dfb3258853aaadd9e3f0821'
  - '0x8cbcbd492eea3de7bdf223cfbee8d417f5e73b50'
  says: the multisig has two owners
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3216fb01, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-51, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as the author wrote it, re-rated from the old LOW to INFORMATIONAL. Highlight''s AuctionManager
    0x3216fb01 accepts a bid only with a claim whose ECDSA signer (line 652) is a platform executor (line 671),
    with no ERC-1271 and no fixed gas; the one executor 0x308c..23d2 has no code, and the owner, a 2-of-2 Safe with
    live owners, can add and deprecate executors: PQ-17 migration notice. The claim is checked in the same call
    that uses it, so PQ-15 does not apply. whose is empty. The refuter agreed with no objections. No corrections
    by the reader.'
- who: "reader-51"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bid needs an ECDSA claim whose signer is in _platformExecutors (AuctionManager.sol:652,671); owner Safe 2-of-2 can add/deprecate executors (173-185); node: one codeless executor"
  claims: "662f3db8593e06a048cb4234b6922a7b7e039162ed2f02d8aaeeacbfa4dccb7f"
related: []
---

## What happens

Highlight's AuctionManager accepts a bid only with a claim signed by a platform executor, recovered with ECDSA. At the block the one executor is an account with no code. If that account moves to real code, new bids fail; an EIP-7702 delegation keeps working.

## Evidence

- [_claimSigner and _validateUnwrappedClaim](https://etherscan.io/address/0x3623b747558fd041f0ba5452fc360028de4c3797#code) recover the claim signer with ECDSA and require it to be a platform executor.
- [platformExecutors()](https://etherscan.io/address/0x3216fb0105f64cc375e2f431d1a6d00a1a955559#readProxyContract) returns one executor, an account with no code; the owner is a two-of-two multisig.

## Reviewer notes

### Mechanism

bid (AuctionManager.sol) calls _processGatedMintClaim, then _verifyClaimAndUpdateData, which recovers the signer of the EIP-712 claim with OpenZeppelin ECDSA.recover (line 652) and in _validateUnwrappedClaim requires msg.sender to be the claimer and the signer to be in _platformExecutors (lines 670-671). No other path places a bid. The executor set is stored and changed by the owner through addPlatformExecutor and deprecatePlatformExecutor (lines 173-186). At block 26,438,999 platformExecutors() returns only 0x308c9392223c1e283de54558e99344437ff623d2, an account with no code, and owner() is 0xe637e568e1e12a45528aa4069fe200e4276c8ae5, a Safe with threshold 2 that also authorises upgrades (line 531). Under EIP-8151, if the executor account takes real code, its recovery returns nothing and every new bid reverts with 'Claim signer not executor'; the owner can add another key before that.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an executor with code: _validateUnwrappedClaim only checks set membership of the recovered address (lines 663-697).
- Ruled out: a direct bid without an executor signature: bid always runs _verifyClaimAndUpdateData; fulfillAuction and cancelAuctionOnChain need no signature, so auctions with a highest bid can still settle.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover uses Solidity's ecrecover, which forwards all gas; nothing breaks with nobody migrating.
- Ruled out: a signature checked later on chain: the claim is checked in the same call that places the bid, so this is a notice, not a rated issue.
- Ruled out: dormancy: the dossier lists no calls to this address in the 90 days to the block and recoveries last at block 21,395,805; not checked here, so the card states no activity. The other copy of this code is a separate row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
