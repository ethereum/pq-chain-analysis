---
id: presale-9138aeee-rotate-signer-before-migrating
format: 2
title: 'PreSale: replace the signer before its account moves to real code'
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
  address: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a#code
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
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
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
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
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
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: _verifyMessage(encodedMessageHash, v, r, s);
  says: _verifyCode hashes the buyer, the code and the deadline and checks the signer
  lines:
  - 829
  - 830
  for:
  - evidence-1
  - what
- id: vprice
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: _verifyMessage(encodedMessageHash, v, r, s);
  says: _verifyCodeWithPrice checks the signer over the buyer, code, price data and deadline
  line: 856
  for:
  - evidence-1
  - what
- id: valeth
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: _verifyCode(code, deadline, v, r, s);
  says: _validatePurchaseWithETH checks the round, then the signature
  lines:
  - 923
  - 924
  for:
  - evidence-1
  - what
- id: valtoken
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: _verifyCodeWithPrice(
  says: _validatePurchaseWithToken checks the round, then the signature
  lines:
  - 940
  - 941
  for:
  - evidence-1
  - what
- id: p-eth
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: _validatePurchaseWithETH(msg.value, round, deadline, code, v, r, s);
  says: purchaseTokenWithETH validates the signature
  line: 422
  for:
  - evidence-1
  - what
- id: p-token
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: _validatePurchaseWithToken(
  says: purchaseTokenWithToken validates the signature
  line: 507
  for:
  - evidence-1
  - what
- id: p-nfteth
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: _validatePurchaseWithETH(msg.value, round, deadline, code, v, r, s);
  says: purchaseNFTWithETH validates the signature
  line: 599
  for:
  - evidence-1
  - what
- id: p-nfttoken
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: _validatePurchaseWithToken(
  says: purchaseNFTWithToken validates the signature
  line: 693
  for:
  - evidence-1
  - what
- id: record-eth
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: claims[msg.sender][round] += toReturn;
  says: a token purchase with ETH credits the buyer after the signature check
  line: 459
  for:
  - what
- id: record-token
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: claims[msg.sender][round] += toReturn;
  says: a token purchase with a token credits the buyer after the signature check
  line: 555
  for:
  - what
- id: record-nft
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: 'claimNFT[msg.sender][round].push(ClaimNFT({ nftAmounts: nftAmounts, roundPrice: roundPrice }));'
  says: an NFT purchase is recorded in _processPurchaseNFT, which runs after the signature check
  line: 891
  for:
  - what
- id: ecrecover
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile with all gas forwarded
  line: 148
  for:
  - what
- id: ozzero
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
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
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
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
  bytecode: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  call: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  fn: signerWallet()(address)
  is: '0x3359eece2aa7d9b624a75ba964a0f0d8970927e4'
  says: the stored signer is 0x3359…27e4
  for:
  - action
  - evidence-1
  - what
- id: signercode
  code: '0x3359eece2aa7d9b624a75ba964a0f0d8970927e4'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: setter
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: function changeSigner(address newSigner) external checkAddressZero(newSigner) onlyOwner {
  says: only the owner can call changeSigner
  line: 322
  for:
  - action
  - evidence-3
  - justification
- id: setstore
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: signerWallet = newSigner;
  says: changeSigner stores the new signer
  line: 330
  for:
  - action
  - evidence-3
  - justification
- id: owner
  call: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  fn: owner()(address)
  is: '0x38062789f442318383a9bf413cb8a012838f876d'
  says: the owner is 0x3806…876d
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pending
  call: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - action
  - evidence-3
- id: ownercode
  code: '0x38062789f442318383a9bf413cb8a012838f876d'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation, which can still send calls
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownernonce
  nonce: '0x38062789f442318383a9bf413cb8a012838f876d'
  is: 45
  says: the owner has sent 45 transactions
  for:
  - action
  - evidence-3
  - justification
  - what
- id: buy
  call: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  fn: buyEnabled()(bool)
  is: true
  says: buying is enabled
  for:
  - notes
- id: roundcount
  call: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  fn: getRoundCount()(uint32)
  is: 1
  says: one round exists
  for:
  - evidence-2
  - what
- id: round1
  call: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 1
  is:
  - 1758639600
  - 1758641400
  - 35000000000000000
  says: round 1 ran from time 1,758,639,600 to 1,758,641,400
  for:
  - evidence-2
  - what
- id: round2
  call: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 2
  is:
  - 0
  - 0
  - 0
  says: no round 2 exists
  for:
  - evidence-2
  - what
- id: roundinc
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/Rounds.sol
  has: uint32 newRound = ++_roundIndex;
  says: the round count only grows, in createNewRound
  line: 99
  for:
  - what
- id: roundgate
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: _verifyInRound(round);
  says: every purchase must fall inside its round's window
  line: 824
  for:
  - justification
  - what
- id: roundend
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/Rounds.sol
  has: revert RoundEnded();
  says: a purchase at or after a round's end time reverts, as for a round never created
  lines:
  - 216
  - 217
  for:
  - justification
  - what
- id: newround
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/Rounds.sol
  has: function createNewRound(uint256 startTime, uint256 endTime, uint256 price) external onlyOwner {
  says: the owner can open a new round
  line: 97
  for:
  - what
- id: newroundstart
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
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
  says: the as-of block is past round 1's end
  for:
  - what
- id: round1-before
  call: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  fn: rounds(uint32)(uint256,uint256,uint256)
  args:
  - 1
  is:
  - 1758639600
  - 1758641400
  - 35000000000000000
  at: 23426633
  says: round 1 had the same end time at block 23,426,633
  for:
  - evidence-2
  - what
- id: count-before
  call: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  fn: getRoundCount()(uint32)
  is: 1
  at: 23426633
  says: one round existed at block 23,426,633
  for:
  - evidence-2
  - what
- id: ts-before
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1758641399
  at: 23426633
  says: block 23,426,633 is before round 1's end
  for:
  - evidence-2
  - what
- id: ts-at
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1758641411
  at: 23426634
  says: block 23,426,634 is at or after round 1's end
  for:
  - evidence-2
  - what
- id: raised
  call: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  fn: totalRaised()(uint256)
  is: 0
  says: nothing has been raised
  for:
  - evidence-2
  - what
  - whose
- id: purchases
  call: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  fn: totalPurchases()(uint256)
  is: 0
  says: no token or NFT purchase has been counted
  for:
  - evidence-2
  - what
  - whose
- id: count-nft
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: _updateTokenPurchases((totalNFTPrices * NORMALIZATION_FACTOR) / roundPrice);
  says: NFT purchases also add to totalPurchases
  line: 890
  for:
  - what
- id: pay-project
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: payable(projectWallet).sendValue(transferInfo.projectAmount);
  says: ETH payments go on to the project wallet
  line: 1041
  for:
  - whose
- id: pay-platform
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: payable(platformWallet).sendValue(transferInfo.platformAmount);
  says: ETH payments go on to the platform wallet
  line: 1045
  for:
  - whose
- id: pay-claims
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  file: contracts/PreSale.sol
  has: payable(address(claimsContract)).sendValue(transferInfo.equivalence);
  says: part of an ETH payment goes to the claims contract
  line: 1053
  for:
  - whose
- id: pay-token
  source: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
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
  - '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: createdbefore
  code: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  at: 23425791
  is: empty
  says: no code at block 23,425,791
  for:
  - evidence-2
- id: createdat
  code: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  at: 23425792
  is: contract
  says: the contract was created at block 23,425,792
  for:
  - evidence-2
- id: deploy
  tx: '0xc272c4ec7f0ac6d21ed7cbb75a800f84de208a50a539626cac72d97222eafc92'
  ok: true
  says: the creation transaction, at block 23,425,792, succeeded
  for:
  - evidence-2
- id: sister-owner
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: owner()(address)
  is: '0x38062789f442318383a9bf413cb8a012838f876d'
  says: the same account owns PreSale 0xe593…47e3
  for:
  - notes
- id: sister-signer
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: signerWallet()(address)
  is: '0x3359eece2aa7d9b624a75ba964a0f0d8970927e4'
  says: that PreSale uses the same signer
  for:
  - notes
- id: first-owner
  call: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  fn: owner()(address)
  is: '0x38062789f442318383a9bf413cb8a012838f876d'
  says: the same account owns PreSale 0x373a…7b13
  for:
  - notes
- id: first-signer
  call: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  fn: signerWallet()(address)
  is: '0x3359eece2aa7d9b624a75ba964a0f0d8970927e4'
  says: that PreSale uses the same signer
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
- who: r-9138aeee, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PreSale 0x9138 (added in review): every purchase needs an ECDSA signature recovering to the one
    stored signer 0x3359 (no code); no ERC-1271, no unsigned path. Dormant: one round, created at block 23,426,478
    and ended at 23,426,634, nothing sold; holds 0 ETH; the owner (EIP-7702-delegated, 45 txs) can createNewRound
    or changeSigner, and the claims contract still names it. whose = operator, as the other PreSale cards. INFORMATIONAL
    PQ-17, liveness. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm all four purchases require the replaceable ECDSA signer; the ended round is dormant and owner-restartable, matching PQ-17, with no duplicate."
  claims: "e6bcfb8ff3fd42af9d96a2c3828c4de218c5edaf9179332c3edc65a4c4825dbb"
related: []
---

## What happens

This PreSale sells tokens and NFTs only against a code its stored signer signed, checked with ECDSA. Its one round ended at block 23,426,634 with nothing sold; the owner can open a new one. Purchases then revert if the signer's account takes real code; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a#code) reverts unless ECDSA recovers the stored signer; all four purchase functions call it, and the code never asks that account.
- [Created](https://etherscan.io/tx/0xc272c4ec7f0ac6d21ed7cbb75a800f84de208a50a539626cac72d97222eafc92) at block 23,425,792; its one round ended at block 23,426,634 and nothing was raised.
- [changeSigner](https://etherscan.io/address/0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a#code) lets the owner [0x3806…876d](https://etherscan.io/address/0x38062789f442318383a9bf413cb8a012838f876d) replace the signer; that account has an EIP-7702 delegation and has sent 45 transactions.

## Reviewer notes

### Mechanism

purchaseTokenWithETH (line 422), purchaseTokenWithToken (507), purchaseNFTWithETH (599) and purchaseNFTWithToken (693) run _validatePurchaseWithETH or _validatePurchaseWithToken: deadline, blacklist, allowed token, _verifyInRound (line 824), then _verifyCode or _verifyCodeWithPrice, which hash the buyer, code and deadline (plus price data) and call _verifyMessage (lines 861-865). It reverts with InvalidSignature unless OpenZeppelin ECDSA.recover of the eth-signed hash equals signerWallet (0x3359…27e4, no code). Under EIP-8151 a signer with real code recovers to zero; tryRecover reports InvalidSignature (ECDSA.sol 149-150) and recover reverts (172-173), so every purchase reverts. Neither isValidSignature selector is in the code. Buyers are credited only after the check (lines 459, 555, 891). changeSigner (lines 322-331, onlyOwner) stores a new signer; the owner 0x3806…876d holds an EIP-7702 delegation, has nonce 45 and no pending transfer. At the block buyEnabled is true and one round exists: round 1 ran from time 1,758,639,600 to 1,758,641,400 and ended at block 23,426,634; totalRaised and totalPurchases are zero. The owner can open a new round with createNewRound (Rounds.sol 97), starting now or later, so the signed path is dormant, not closed. Payments go straight on to the project, platform, burn and claims addresses (lines 1039-1074); the contract holds no ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code, and _verifyMessage only compares the ECDSA recovery.
- Ruled out: a purchase without the signature: buyers are credited only at lines 459, 555 and 891, after the signature check in all four purchase functions.
- Ruled out: path closed for good: round 1 ended at block 23,426,634, but the owner is a live account (EIP-7702 delegation, nonce 45) and can open a round with createNewRound, so the path is dormant.
- Ruled out: unused implementation: not a proxy or clone template; the constructor sets the owner, signer and wallets (lines 297-306), and a round was created here.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover (ECDSA.sol 148), which forwards all gas; no fixed gas amount.
- Ruled out: the other PreSales of the same owner and signer, 0x373a…7b13 and 0xE593…47e3, are other addresses with their own state and their own cards; nothing about them is claimed here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
