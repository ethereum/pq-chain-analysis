---
id: bubbleclaim-a364afa0-rotate-signer-before-migrating
format: 2
title: 'BubbleClaim: replace the signer before its account takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Claims are closed at the block; if the owner reopens them by upgrade, a signer with real code breaks
  them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa364afa0696ca0f0c75ba068c436346d815a5998'
  name: BubbleClaim
  label: BubbleClaim (proxy)
  code: verified
  code_url: https://etherscan.io/address/0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8#code
  proxy_of: '0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9742702192a5292d3001dad58a58f426c954ea2a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new signer with setSignerWallet before the current signer's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8'
  file: contracts/BubbleClaim.sol
  line: 590
  has: address signer = ECDSA.recover(hash, _v, _r, _s);
  says: _matchAddressSigner recovers the claim signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8'
  file: contracts/BubbleClaim.sol
  line: 591
  has: return signer == signerWallet;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - evidence-1
- id: call-claim
  source: '0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8'
  file: contracts/BubbleClaim.sol
  lines:
  - 237
  - 247
  has: ) revert InvalidSignature();
  says: claim reverts unless the signature matches the signer
  for:
  - what
- id: call-farmer
  source: '0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8'
  file: contracts/BubbleClaim.sol
  lines:
  - 333
  - 343
  has: ) revert InvalidSignature();
  says: farmerClaim reverts unless the signature matches the signer
  for:
  - what
- id: signer
  storage: '0xa364afa0696ca0f0c75ba068c436346d815a5998'
  slot: '0x0'
  is: '0x000000000000000000000000f234d607cbf556713b39751a44959c5bf01a5220'
  says: signerWallet (slot 0) is 0xf234d607cbf556713b39751a44959c5bf01a5220 at the block
  for:
  - what
- id: signer-code
  code: '0xf234d607cbf556713b39751a44959c5bf01a5220'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: rotate
  source: '0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8'
  file: contracts/BubbleClaim.sol
  lines:
  - 469
  - 470
  has: signerWallet = _signerWallet;
  says: setSignerWallet, owner only, replaces the signer
  for:
  - action
  - evidence-3
- id: owner
  call: '0xa364afa0696ca0f0c75ba068c436346d815a5998'
  fn: owner()(address)
  is: '0x9742702192a5292d3001dad58a58f426c954ea2a'
  says: the owner at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-eoa
  code: '0x9742702192a5292d3001dad58a58f426c954ea2a'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-3
  - justification
- id: owner-live
  nonce: '0x9742702192a5292d3001dad58a58f426c954ea2a'
  is: 36
  says: the owner has sent 36 transactions
  for:
  - action
  - evidence-3
- id: win-claim
  source: '0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8'
  file: contracts/BubbleClaim.sol
  lines:
  - 229
  - 231
  has: ) revert ClaimPeriodExceeded();
  says: claim reverts after claimStartDate + VESTING_PERIOD + MAX_CLAIM_PERIOD (730 + 90 days)
  for:
  - evidence-2
  - justification
  - what
- id: win-farmer
  source: '0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8'
  file: contracts/BubbleClaim.sol
  lines:
  - 322
  - 327
  has: ) revert ClaimPeriodExceeded();
  says: farmerClaim reverts after farmerClaimStartDate + 1 day + farmerVestingPeriod + 90 days
  for:
  - what
- id: start
  call: '0xa364afa0696ca0f0c75ba068c436346d815a5998'
  fn: claimStartDate()(uint256)
  is: 1715767200
  says: claims started 2024-05-15, so their window ended 2026-08-13 (1786615200)
  for:
  - evidence-2
  - justification
  - what
- id: fstart
  call: '0xa364afa0696ca0f0c75ba068c436346d815a5998'
  fn: farmerClaimStartDate()(uint256)
  is: 1718877600
  says: farmer claims started 2024-06-20
  for:
  - what
- id: fvest
  call: '0xa364afa0696ca0f0c75ba068c436346d815a5998'
  fn: farmerVestingPeriod()(uint256)
  is: 15552000
  says: farmer vesting is 180 days, so the farmer window ended 2025-03-18 (1742292000)
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's timestamp is past both windows
  for:
  - evidence-2
  - justification
  - what
- id: set-start
  source: '0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8'
  file: contracts/BubbleClaim.sol
  lines:
  - 459
  - 460
  has: revert ClaimHasStarted();
  says: setClaimStartDate refuses to move a start date that has passed
  for:
  - evidence-2
  - what
- id: set-fvest
  source: '0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8'
  file: contracts/BubbleClaim.sol
  lines:
  - 479
  - 481
  has: ) revert ClaimHasStarted();
  says: setFarmerVestingPeriod refuses changes once farmer claims have started
  for:
  - what
- id: upgrade
  source: '0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8'
  file: contracts/BubbleClaim.sol
  line: 187
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the implementation
  for:
  - evidence-3
  - what
- id: upgrade-sel
  selector: '0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8'
  fn: upgradeToAndCall(address,bytes)
  says: the implementation has upgradeToAndCall
  for:
  - evidence-3
- id: paused
  call: '0xa364afa0696ca0f0c75ba068c436346d815a5998'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - notes
- id: bubble
  call: '0xe9689028ede16c2fdfe3d11855d28f8e3fc452a3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa364afa0696ca0f0c75ba068c436346d815a5998'
  is: 29667280921267119517141782
  says: the proxy holds about 29.67 million BUBBLE
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa364afa0696ca0f0c75ba068c436346d815a5998'
  is: 0
  says: the proxy holds no ETH
  for:
  - notes
- id: sweep
  source: '0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8'
  file: contracts/BubbleClaim.sol
  lines:
  - 513
  - 514
  has: _withdraw(treasuryAddress, bubble.balanceOf(address(this)));
  says: the owner can send the whole BUBBLE balance to the treasury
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
- who: r-a364afa0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-110, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 migration notice, INFORMATIONAL (was LOW); BubbleClaim proxy, both claim windows ended,
    path dormant: the live owner can reopen it by upgrade and can rotate the signer with setSignerWallet; refuter
    agrees'
- who: "reader-110"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: Every claim holds: _matchAddressSigner (BubbleClaim.sol:590-591) accepts only signerWallet and has no ERC-1271 path. Both windows are past at the block. The owner can upgrade, so the card rightly calls the path dormant."
  claims: "0902fb4011145488526d0a6ba27c9ee8d0e6bc3530edd2ace095554fa484d409"
related: []
---

## What happens

BubbleClaim pays vested BUBBLE to claimants who present an ECDSA signature from a stored signer. Both claim windows closed by August 2026 and no setter can move them; an owner upgrade could reopen them. Then a signer whose account takes real code breaks claims; an EIP-7702 delegation keeps working.

## Evidence

- [_matchAddressSigner](https://etherscan.io/address/0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8#code) recovers the claim signature with ECDSA and accepts only the stored signer.
- [claim](https://etherscan.io/address/0x4ecba64a0a30b677e5ce5aa61f48d6b614412fd8#code) reverts after its window, which ended on 2026-08-13; setClaimStartDate refuses changes once claims have started.
- The [owner](https://etherscan.io/address/0x9742702192a5292d3001dad58a58f426c954ea2a), an account without code, can replace the signer and upgrade the contract.

## Reviewer notes

### Mechanism

The proxy delegates to BubbleClaim (EIP-1967 slot). claim (lines 217-299) and farmerClaim (lines 307-354) both call _matchAddressSigner, which builds an EIP-712 hash over the claimant, amount, timestamp and a per-sender nonce, recovers it with OpenZeppelin ECDSA (line 590, the ecrecover precompile with all gas) and compares it with signerWallet (line 591, storage slot 0, 0xf234d607cbf556713b39751a44959c5bf01a5220, an account with no code). There is no ERC-1271 path. claim reverts when block.timestamp > claimStartDate + 730 days + 90 days (lines 229-231): claimStartDate is 1715767200, so the window ended at 1786615200 (2026-08-13), before the block's 1794969479. farmerClaim reverts after farmerClaimStartDate + 1 day + farmerVestingPeriod + 90 days (lines 322-327): 1718877600 + 86400 + 15552000 + 7776000 = 1742292000 (2025-03-18). setClaimStartDate (lines 448-465) and setFarmerVestingPeriod (lines 476-485) revert once a start date has passed, and the periods are constants, so no setter reopens either window; only a UUPS upgrade by the owner (_authorizeUpgrade onlyOwner, line 187) can. The owner can replace the signer with setSignerWallet (lines 469-472).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path-closed: both windows are past and no setter moves them, but the owner, an account without code that has sent 36 transactions, can upgrade the implementation, so the path is dormant, not closed for good.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the implementation's code, and _matchAddressSigner has no such branch.
- Ruled out: a direct path for claimants: withdrawAllToken (lines 513-515) sends the whole BUBBLE balance to the fixed treasury address, not to claimants; the stake option of claim and farmerClaim passes the same signature check first.
- Ruled out: a rated issue: no gas amount is fixed in the code (OpenZeppelin ECDSA calls the precompile with all gas), and no other party holds a signature the contract checks later.
- Ruled out: what it holds: about 29.67 million BUBBLE (unpriced, so value is 0) and no ETH at the block; the owner can move the BUBBLE to the treasury.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
