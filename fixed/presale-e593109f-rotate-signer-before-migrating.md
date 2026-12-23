---
id: presale-e593109f-rotate-signer-before-migrating
format: 2
title: PreSale purchases stop if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code while a round is open; the owner can set a new
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0xe593109f04418f780c9d04260c85ee28e5b347e3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x38062789f442318383a9bf413cb8a012838f876d'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new signer with changeSigner before the signer's account 0x3359…27e4 takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage reverts with InvalidSignature unless the ECDSA recovery equals signerWallet
  lines:
  - 862
  - 863
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: revert InvalidSignature();
  says: a code not signed by signerWallet reverts
  lines:
  - 862
  - 864
  for:
  - evidence-1
  - what
- id: vcode
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: _verifyMessage(encodedMessageHash, v, r, s);
  says: _verifyCode hashes the buyer, the code and the deadline and checks the signer
  lines:
  - 829
  - 830
  for:
  - what
- id: vprice
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: _verifyMessage(encodedMessageHash, v, r, s);
  says: _verifyCodeWithPrice checks the signer over the buyer, code, price data and deadline
  line: 856
  for:
  - what
- id: valeth
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: _verifyCode(code, deadline, v, r, s);
  says: _validatePurchaseWithETH checks the round, then the signature
  lines:
  - 923
  - 924
  for:
  - what
- id: valtoken
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: _verifyCodeWithPrice(
  says: _validatePurchaseWithToken checks the round, then the signature
  lines:
  - 940
  - 941
  for:
  - what
- id: p-eth
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: _validatePurchaseWithETH(msg.value, round, deadline, code, v, r, s);
  says: purchaseTokenWithETH validates the signature
  line: 422
  for:
  - evidence-1
  - what
- id: p-token
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: _validatePurchaseWithToken(
  says: purchaseTokenWithToken validates the signature
  line: 507
  for:
  - evidence-1
  - what
- id: p-nfteth
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: _validatePurchaseWithETH(msg.value, round, deadline, code, v, r, s);
  says: purchaseNFTWithETH validates the signature
  line: 599
  for:
  - evidence-1
  - what
- id: p-nfttoken
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: _validatePurchaseWithToken(
  says: purchaseNFTWithToken validates the signature
  line: 693
  for:
  - evidence-1
  - what
- id: record
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: claims[msg.sender][round] += toReturn;
  says: a token purchase with ETH credits the buyer only after the signature check
  line: 459
  for:
  - notes
- id: ecrecover
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile with all gas forwarded
  line: 148
  for:
  - what
- id: ozzero
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as InvalidSignature
  lines:
  - 149
  - 150
  for:
  - justification
  - what
- id: ozthrow
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() for that error
  lines:
  - 172
  - 173
  for:
  - justification
  - what
- id: no1271
  bytecode: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: signerWallet()(address)
  is: '0x3359eece2aa7d9b624a75ba964a0f0d8970927e4'
  says: the stored signer is 0x3359…27e4
  for:
  - action
  - what
- id: signercode
  code: '0x3359eece2aa7d9b624a75ba964a0f0d8970927e4'
  is: empty
  says: the signer's account has no code at the block
  for:
  - action
  - what
- id: setter
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: function changeSigner(address newSigner) external checkAddressZero(newSigner) onlyOwner {
  says: only the owner can call changeSigner
  line: 322
  for:
  - action
  - evidence-2
  - justification
- id: setstore
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: signerWallet = newSigner;
  says: changeSigner stores the new signer
  line: 330
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: owner()(address)
  is: '0x38062789f442318383a9bf413cb8a012838f876d'
  says: the owner is 0x3806…876d
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pending
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: ownercode
  code: '0x38062789f442318383a9bf413cb8a012838f876d'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, which can still send calls
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x38062789f442318383a9bf413cb8a012838f876d'
  is: 45
  says: the owner has sent 45 transactions
  for:
  - action
  - evidence-2
  - justification
  - what
- id: buy
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: buyEnabled()(bool)
  is: true
  says: buying is enabled
  for:
  - notes
- id: roundcount
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: getRoundCount()(uint32)
  is: 7
  says: seven rounds exist
  for:
  - evidence-3
  - what
- id: roundinc
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/Rounds.sol
  has: uint32 newRound = ++_roundIndex;
  says: the round count only grows, in createNewRound
  line: 99
  for:
  - what
- id: roundgate
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: _verifyInRound(round);
  says: every purchase must fall inside its round's window
  line: 824
  for:
  - justification
  - what
- id: roundend
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/Rounds.sol
  has: revert RoundEnded();
  says: a purchase at or after a round's end time reverts, as for a round never created
  lines:
  - 216
  - 217
  for:
  - evidence-3
  - justification
  - what
- id: newround
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/Rounds.sol
  has: function createNewRound(uint256 startTime, uint256 endTime, uint256 price) external onlyOwner {
  says: the owner can open a new round
  line: 97
  for:
  - what
- id: newroundstart
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/Rounds.sol
  has: if (startTime < block.timestamp) {
  says: a new round may start at the current time or later
  lines:
  - 223
  - 225
  for:
  - what
- id: ts-now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the as-of block is past every round's end
  for:
  - evidence-3
  - what
- id: round7-before
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 7
  is:
  - 1765533600
  - 1766070000
  - 50000000000000000
  at: 24040240
  says: round 7 had the same end time at block 24,040,240
  for:
  - evidence-3
- id: count-before
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: getRoundCount()(uint32)
  is: 7
  at: 24040240
  says: seven rounds existed at block 24,040,240
  for:
  - evidence-3
- id: ts-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1766069999
  at: 24040240
  says: block 24,040,240 is before round 7's end
  for:
  - evidence-3
- id: ts-at
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1766070011
  at: 24040241
  says: block 24,040,241 is at or after round 7's end
  for:
  - evidence-3
- id: pay-project
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: payable(projectWallet).sendValue(transferInfo.projectAmount);
  says: ETH payments go on to the project wallet
  line: 1041
  for:
  - whose
- id: pay-platform
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: payable(platformWallet).sendValue(transferInfo.platformAmount);
  says: ETH payments go on to the platform wallet
  line: 1045
  for:
  - whose
- id: pay-claims
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: payable(address(claimsContract)).sendValue(transferInfo.equivalence);
  says: part of an ETH payment goes to the claims contract
  line: 1053
  for:
  - whose
- id: pay-token
  source: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  file: contracts/PreSale.sol
  has: token.safeTransferFrom(msg.sender, projectWallet, transferInfo.projectAmount);
  says: token payments go from the buyer straight to the project wallet
  line: 1060
  for:
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  is: 1
  says: the contract holds 1 wei of ETH
  for:
  - whose
- id: raised
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: totalRaised()(uint256)
  is: 131680224399
  says: totalRaised is 131,680,224,399
  for:
  - notes
- id: createdbefore
  code: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  at: 23426964
  is: empty
  says: no code at block 23,426,964
  for:
  - notes
- id: createdat
  code: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  at: 23426965
  is: contract
  says: the contract was created at block 23,426,965
  for:
  - notes
- id: sister-owner
  call: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  fn: owner()(address)
  is: '0x38062789f442318383a9bf413cb8a012838f876d'
  says: the same account owns PreSale 0x373a…7b13
  for:
  - notes
- id: sister-signer
  call: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  fn: signerWallet()(address)
  is: '0x3359eece2aa7d9b624a75ba964a0f0d8970927e4'
  says: that PreSale uses the same signer
  for:
  - notes
- id: round1
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 1
  is:
  - 1759233000
  - 1759449600
  - 35000000000000000
  says: round 1 ends at time 1,759,449,600
  for:
  - evidence-3
  - what
- id: round2
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 2
  is:
  - 1759482000
  - 1760464800
  - 50000000000000000
  says: round 2 ends at time 1,760,464,800
  for:
  - evidence-3
  - what
- id: round3
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 3
  is:
  - 1760529600
  - 1761480000
  - 50000000000000000
  says: round 3 ends at time 1,761,480,000
  for:
  - evidence-3
  - what
- id: round4
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 4
  is:
  - 1762493520
  - 1763125200
  - 50000000000000000
  says: round 4 ends at time 1,763,125,200
  for:
  - evidence-3
  - what
- id: round5
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 5
  is:
  - 1763128800
  - 1764252000
  - 50000000000000000
  says: round 5 ends at time 1,764,252,000
  for:
  - evidence-3
  - what
- id: round6
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 6
  is:
  - 1764266400
  - 1765461600
  - 50000000000000000
  says: round 6 ends at time 1,765,461,600
  for:
  - evidence-3
  - what
- id: round7
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 7
  is:
  - 1765533600
  - 1766070000
  - 50000000000000000
  says: round 7 ends at time 1,766,070,000
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e593109f, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PreSale 0xe593 (added in review): all four purchase functions check an ECDSA signature against
    the one stored signer 0x3359 (no code); no unsigned path (PQ-17) and nothing rechecked later (not PQ-15); no
    ERC-1271. Dormant: seven rounds, the last ended at block 24,040,241 (reads at N-1 and N); the owner (EIP-7702-delegated,
    45 txs) can open a new round or changeSigner. whose = operator (payments forwarded), as the other PreSale cards.
    INFORMATIONAL, liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish signer-only purchases, owner-controlled signer rotation, and seven ended rounds that the owner can reopen; no duplicate is listed."
  claims: "d93b5a5b02df042c4c220e2e4b06dede0392dad93ebd2ff7df7b23f2fa4bfaf8"
related: []
---

## What happens

This presale sells tokens and NFTs only against a code its one stored signer signed, checked with ECDSA. If that signer's account takes real code, every purchase reverts; an EIP-7702 delegation keeps working. All seven rounds have ended; the owner can open a new one.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0xe593109f04418f780c9d04260c85ee28e5b347e3#code) reverts unless ECDSA recovers the stored signer; all four purchase functions call it, and the code never asks that account.
- [changeSigner](https://etherscan.io/address/0xe593109f04418f780c9d04260c85ee28e5b347e3#code) lets the owner [0x3806…876d](https://etherscan.io/address/0x38062789f442318383a9bf413cb8a012838f876d) replace the signer; that account has an EIP-7702 delegation and has sent 45 transactions.
- The seventh and last [round](https://etherscan.io/address/0xe593109f04418f780c9d04260c85ee28e5b347e3#code) ended at block 24,040,241; a purchase at or after a round's end reverts.

## Reviewer notes

### Mechanism

purchaseTokenWithETH, purchaseTokenWithToken, purchaseNFTWithETH and purchaseNFTWithToken each run _validatePurchaseWithETH or _validatePurchaseWithToken, which check the deadline, the blacklist, the token's access and the round window, then hash the caller, a code and the deadline (plus price data for tokens) and call _verifyMessage. It recovers the signer of the eth-signed hash with OpenZeppelin ECDSA.recover and reverts with InvalidSignature unless the result equals signerWallet, 0x3359…27e4, an account without code. Under EIP-8151, once the signer's account takes real code ecrecover returns zero; tryRecover reports that as InvalidSignature and recover reverts with ECDSAInvalidSignature(), so every purchase reverts. No isValidSignature selector is in the code. changeSigner (onlyOwner) stores a new signer; the owner 0x3806…876d has an EIP-7702 delegation and nonce 45, and no ownership transfer is pending. At the block buyEnabled is true and seven rounds exist; round 7, the last, ended at time 1,766,070,000 (block 24,040,241), and the block's time is 1,794,969,479, so every purchase reverts with RoundEnded before the signature check. The owner can open a new round with createNewRound starting now or later, so the path is dormant, not closed. Payments go straight to the project, platform and burn wallets and the claims contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code, and _verifyMessage only compares the ECDSA recovery (lines 862-864).
- Ruled out: a purchase without the signature: all four purchase functions validate the signature before they credit the buyer; the signer has no function that approves a purchase by a direct call.
- Ruled out: path closed for good: every round has ended, but the owner is a live account (EIP-7702 delegation, 45 transactions) that can open one with createNewRound, so the path is dormant.
- Ruled out: an unused implementation: not a proxy or clone; the constructor sets the owner, signer and wallets, and seven rounds ran here (totalRaised 131,680,224,399).
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover (ECDSA.sol line 148), which forwards all gas; no fixed gas amount.
- Ruled out: a re-checked voucher: a buyer pays only when the signed code is used, and the owner can void every unused code with changeSigner without migrating.
- Ruled out: PreSale 0x373a…7b13 has the same owner and signer but its own state and its own card; nothing about it is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
