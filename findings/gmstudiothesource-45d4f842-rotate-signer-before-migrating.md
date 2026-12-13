---
id: gmstudiothesource-45d4f842-rotate-signer-before-migrating
format: 2
title: The Source sale's early-access signer must rotate before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can replace it first, and the stage is closed
  today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  name: GmStudioTheSource
  code: verified
  code_url: https://etherscan.io/address/0x45d4f842f801e116f206d7ab0e9b0a71297bf56a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xedb7c032fef116163214fcdb6ca481e94794b187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Replace the early-access signer with changeSigners before its account moves to real code, and before reopening
  that stage.
evidence_level: source
checks:
- id: mintsig
  source: '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  file: contracts/collections/TheSource/TheSource.sol
  line: 368
  has: signers.requireValidSignature(message, signature);
  says: an early-access mint requires a signature from the signer set
  for:
  - evidence-1
  - what
- id: recover
  source: '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  file: '@divergencetech/ethier/contracts/crypto/SignatureChecker.sol'
  line: 78
  has: return signers.contains(ECDSA.recover(message, signature));
  says: the signature is recovered with ECDSA and the recovered address must be in the stored set
  for:
  - evidence-1
  - justification
  - what
- id: before
  source: '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  file: contracts/collections/TheSource/TheSource.sol
  lines:
  - 181
  - 389
  has: if (block.timestamp >= auctionConfig.startTimestamp) {
  says: beforeAuctionStarted reverts once the auction start has passed, and mintCurationPanel carries it
  for:
  - evidence-1
  - justification
  - what
- id: before2
  source: '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  file: contracts/collections/TheSource/TheSource.sol
  line: 389
  has: external payable beforeAuctionStarted whenNotClosed nonReentrant {
  says: mintCurationPanel only runs before the auction start
  for:
  - evidence-1
- id: rotate
  source: '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  file: contracts/collections/TheSource/TheSource.sol
  lines:
  - 482
  - 495
  has: ) external onlyOwner {
  says: changeSigners, owner only, removes and adds addresses of the signer set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setcfg
  source: '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  file: contracts/collections/TheSource/TheSource.sol
  lines:
  - 152
  - 157
  has: auctionConfig = config;
  says: setAuctionConfig, owner only, rewrites the auction start and end
  for:
  - action
  - evidence-2
  - what
- id: config
  call: '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  fn: auctionConfig()(uint64,uint64)
  is:
  - 1690815600
  - 1690819200
  says: the auction started on 2023-07-31, which closed the early-access stage
  for:
  - justification
  - what
- id: time
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time is after the auction start
  for:
  - justification
  - what
- id: closed
  call: '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  fn: isClosed()(bool)
  is: false
  says: the sale is not closed by its flag
  for:
  - what
- id: supply
  call: '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  fn: totalSupply()(uint256)
  is: 118
  says: 118 of 300 tokens are minted, so mints remain possible
  for:
  - what
- id: owner
  call: '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  fn: owner()(address)
  is: '0xedb7c032fef116163214fcdb6ca481e94794b187'
  says: the owner that can replace the signer and move the start date
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0xedb7c032fef116163214fcdb6ca481e94794b187'
  min: 258
  says: the owner account has sent at least 258 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signerlen
  storage: '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  slot: '0x17'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the signer set holds one address
  for:
  - what
- id: signer
  storage: '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  slot: '0xc624b66cc0138b8fabc209247f72d758e1cf3343756d543badbf24212bed8c15'
  is: '0x0000000000000000000000005312fa01617678dcf4940c66b3adb5a468bc7cef'
  says: the one signer is 0x5312fa01617678dcf4940c66b3adb5a468bc7cef
  for:
  - what
- id: signercode
  code: '0x5312fa01617678dcf4940c66b3adb5a468bc7cef'
  is: empty
  says: the signer has no code today, so its signatures count
  for:
  - what
- id: ecr
  source: '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is Solidity's ecrecover, with no fixed gas amount
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x45d4f842f801e116f206d7ab0e9b0a71297bf56a'
  is: 0
  says: the address holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-45d4f842, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: GmStudioTheSource: early-access mints pass only on an ECDSA signature from its one stored signer,
    with no ERC-1271 path; the stage closed in 2023 but the owner, a live plain account, can reopen it and can swap
    the signer with changeSigners first. A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL
    (PQ-17). Refuter agreed. Reader''s correction before the refuter: the author marked it confirmed with whose
    empty; it stays a candidate with whose open.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "e0bc50c404e4dd2fd3d612115ca3c22cefd2c041d06a37e2f8257be2dfb4e93e"
related: []
---

## What happens

Early-access mints need a signature from a stored signer key that the owner can replace. That stage ended in July 2023, but the owner can reopen it by moving the start date. If the signer's account takes real code, its signatures stop counting.

## Evidence

- [mintCurationPanel](https://etherscan.io/address/0x45d4f842f801e116f206d7ab0e9b0a71297bf56a#code) runs only before the auction start and accepts only a signature recovered from the stored signer set.
- [changeSigners](https://etherscan.io/address/0x45d4f842f801e116f206d7ab0e9b0a71297bf56a#code) lets the owner, an active account, replace the signer; setAuctionConfig lets it move the start date.

## Reviewer notes

### Mechanism

mintCurationPanel (TheSource.sol 383-400) carries beforeAuctionStarted (line 182: reverts once block.timestamp >= auctionConfig.startTimestamp) and calls _mintSigned, which builds an eth-signed message of (contract, to, numMax, nonce) and calls signers.requireValidSignature (line 368). The ethier SignatureChecker (line 78) returns signers.contains(ECDSA.recover(message, signature)): plain ECDSA, no ERC-1271. The signer set is an EnumerableSet in slot 23 (length 1) whose only member, at keccak(23), is 0x5312fa01617678dcf4940c66b3adb5a468bc7cef, an account with no code and nonce 0 (presumed live). changeSigners (482-495, onlyOwner) removes and adds signers; setAuctionConfig (152-157, onlyOwner) rewrites the start and end. At block 26,438,999 auctionConfig is start 1,690,815,600 (2023-07-31) and end 1,690,819,200, the block time is 1,794,969,479, so the early-access stage is closed; isClosed is false and totalSupply is 118 of 300, so a new start date in the future would reopen it. The owner 0xedb7…b187 has no code and nonce 258.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: SignatureChecker line 78 only recovers with ECDSA.
- Ruled out: path closed for good: the owner is an account with 258 transactions and setAuctionConfig can move the start date into the future, with 182 tokens still unminted.
- Ruled out: a direct path: mintPublic needs no signature and is open at the block at the 0.25 ETH end price, but it requires the auction to have started, so it cannot serve a reopened early-access stage.
- Ruled out: a break with nobody migrating: the recovery is Solidity's ecrecover in OpenZeppelin ECDSA (line 173), which forwards all gas; the dossier lists no replays and no fixed gas amount.
- Ruled out: value: the address holds no ETH at the block; buyers' payments go straight to the payment splitter in _mintSigned (line 371).

### Questions

- Whose money rides on the early-access signer? The contract holds no ETH and early-access payments go straight to the payment splitter; no check here backs whose.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
