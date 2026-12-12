---
id: presale-373a9a68-rotate-signer-before-migrating
format: 2
title: 'PreSale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Purchases break whenever a round is open while the signer has real code; the owner can replace the
  signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  name: PreSale
  code: verified
  code_url: https://etherscan.io/address/0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13#code
  copies: 1
  upgradeable: 'no'
  admin: '0x38062789f442318383a9bf413cb8a012838f876d'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before account 0x3359…27e4 moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  file: contracts/PreSale.sol
  lines:
  - 574
  - 575
  has: if (signerWallet != ECDSA.recover(MessageHashUtils.toEthSignedMessageHash(encodedMessageHash), v, r, s))
    {
  says: _verifyMessage reverts with InvalidSignature unless the ECDSA recovery equals signerWallet
  for:
  - evidence-1
  - justification
  - what
- id: ethpath
  source: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  file: contracts/PreSale.sol
  line: 607
  has: _verifyCode(code, deadline, v, r, s);
  says: an ETH purchase verifies the signer's code
  for:
  - what
- id: tokenpath
  source: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  file: contracts/PreSale.sol
  line: 623
  has: _verifyCodeWithPrice(code, deadline, referenceTokenPrice, token, normalizationFactor, v, r, s);
  says: a token purchase verifies the signer's code and price data
  for:
  - what
- id: claimeth
  source: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  file: contracts/PreSale.sol
  lines:
  - 351
  - 388
  has: _validatePurchaseWithETH(msg.value, round, deadline, code, v, r, s);
  says: purchaseTokenWithETH validates the signature before it records the buyer's claim
  for:
  - what
- id: claimtoken
  source: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  file: contracts/PreSale.sol
  lines:
  - 435
  - 482
  has: _validatePurchaseWithToken(
  says: purchaseTokenWithToken validates the signature before it records the buyer's claim
  for:
  - what
- id: ecrecover
  source: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile
  for:
  - what
- id: ozzero
  source: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 149
  - 150
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery is reported as InvalidSignature
  for:
  - justification
  - what
- id: ozthrow
  source: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 172
  - 173
  has: revert ECDSAInvalidSignature();
  says: recover reverts with ECDSAInvalidSignature() for that error
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271legacy
  bytecode: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  call: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  fn: signerWallet()(address)
  is: '0x3359eece2aa7d9b624a75ba964a0f0d8970927e4'
  says: the stored signer is 0x3359eece2aa7d9b624a75ba964a0f0d8970927e4
  for:
  - action
  - evidence-1
  - what
- id: signercode
  code: '0x3359eece2aa7d9b624a75ba964a0f0d8970927e4'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - what
- id: setter
  source: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  file: contracts/PreSale.sol
  lines:
  - 263
  - 271
  has: signerWallet = newSigner;
  says: changeSigner writes a new signer
  for:
  - action
  - justification
- id: setterowner
  source: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  file: contracts/PreSale.sol
  line: 263
  has: function changeSigner(address newSigner) external checkAddressZero(newSigner) onlyOwner {
  says: only the owner can call changeSigner
  for:
  - action
  - justification
- id: owner
  call: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  fn: owner()(address)
  is: '0x38062789f442318383a9bf413cb8a012838f876d'
  says: the owner is 0x38062789f442318383a9bf413cb8a012838f876d
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownercode
  code: '0x38062789f442318383a9bf413cb8a012838f876d'
  is: delegation
  says: the owner is a key-controlled account with an EIP-7702 delegation
  for:
  - notes
- id: ownernonce
  nonce: '0x38062789f442318383a9bf413cb8a012838f876d'
  is: 45
  says: the owner has sent 45 transactions
  for:
  - action
  - justification
  - what
- id: roundcount
  call: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  fn: getRoundCount()(uint32)
  is: 0
  says: no round has been created
  for:
  - evidence-2
  - justification
  - what
- id: roundinc
  source: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  file: contracts/Rounds.sol
  line: 99
  has: uint32 newRound = ++_roundIndex;
  says: the round count only grows, in createNewRound
  for:
  - what
- id: roundgate
  source: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  file: contracts/PreSale.sol
  line: 545
  has: _verifyInRound(round);
  says: every purchase checks its round before the signature
  for:
  - evidence-2
  - justification
  - what
- id: roundend
  source: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  file: contracts/Rounds.sol
  lines:
  - 216
  - 217
  has: revert RoundEnded();
  says: a purchase reverts when the round's end time has passed, as for a round never created
  for:
  - evidence-2
  - justification
  - what
- id: newround
  source: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  file: contracts/Rounds.sol
  line: 97
  has: function createNewRound(uint256 startTime, uint256 endTime, uint256 price) external onlyOwner {
  says: the owner can open a round with createNewRound
  for:
  - evidence-2
  - what
- id: buy
  call: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  fn: buyEnabled()(bool)
  is: true
  says: buying is enabled
  for:
  - notes
- id: ethfeed
  call: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  fn: tokenData(address)(address,uint8,uint256)
  args:
  - '0xEeeeeEeeeEeEeeEeEeEeeEEEeeeeEeeeeeeeEEeE'
  is:
  - '0x0000000000000000000000000000000000000000'
  - 0
  - 0
  says: no ETH price feed is set
  for:
  - notes
- id: createdbefore
  code: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  at: 23376231
  is: empty
  says: no code at block 23,376,231
  for:
  - evidence-2
  - what
- id: createdat
  code: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  at: 23376232
  is: contract
  bytes: 17029
  says: the contract was created at block 23,376,232
  for:
  - evidence-2
  - what
- id: purchases
  call: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  fn: totalPurchases()(uint256)
  is: 0
  says: no token has been bought
  for:
  - whose
- id: raised
  call: '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  fn: totalRaised()(uint256)
  is: 0
  says: nothing has been raised
  for:
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: laterowner
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: owner()(address)
  is: '0x38062789f442318383a9bf413cb8a012838f876d'
  says: the same account owns PreSale 0xe593109f04418f780c9d04260c85ee28e5b347e3
  for:
  - evidence-3
  - what
- id: latersigner
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: signerWallet()(address)
  is: '0x3359eece2aa7d9b624a75ba964a0f0d8970927e4'
  says: that PreSale uses the same signer
  for:
  - evidence-3
- id: laterrounds
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: getRoundCount()(uint32)
  is: 7
  says: that PreSale has created seven rounds
  for:
  - evidence-3
  - what
- id: laterraised
  call: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  fn: totalRaised()(uint256)
  is: 131680224399
  says: that PreSale's totalRaised is 131,680,224,399
  for:
  - notes
- id: laterbefore
  code: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  at: 23426964
  is: empty
  says: no code at block 23,426,964
  for:
  - evidence-3
  - what
- id: laterat
  code: '0xe593109f04418f780c9d04260c85ee28e5b347e3'
  at: 23426965
  is: contract
  says: that PreSale was created at block 23,426,965
  for:
  - evidence-3
  - what
- id: otherowner
  call: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  fn: owner()(address)
  is: '0x38062789f442318383a9bf413cb8a012838f876d'
  says: the same account owns PreSale 0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a
  for:
  - notes
- id: othersigner
  call: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  fn: signerWallet()(address)
  is: '0x3359eece2aa7d9b624a75ba964a0f0d8970927e4'
  says: that PreSale uses the same signer
  for:
  - notes
- id: otherrounds
  call: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  fn: getRoundCount()(uint32)
  is: 1
  says: that PreSale has created one round
  for:
  - notes
- id: otherraised
  call: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  fn: totalRaised()(uint256)
  is: 0
  says: that PreSale has raised nothing
  for:
  - notes
- id: otherbefore
  code: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  at: 23425791
  is: empty
  says: no code at block 23,425,791
  for:
  - notes
- id: otherat
  code: '0x9138aeeef31dd3f1c7c0d6080206f40b15a3c12a'
  at: 23425792
  is: contract
  says: that PreSale was created at block 23,425,792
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
- who: r-373a9a68, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''its owner, who runs a later PreSale'' is false. 0xE593''s last round (7) ended at timestamp
    1,766,070,000, before the pinned 1,794,969,479, and nothing was raised there after block 24,500,000. Say the
    owner moved on to a later PreSale (seven rounds, money raised) that has also ended, and is still active (nonce
    39 to 45).; justification: breaks whenever a round is open while the signer has code, not only if the signer
    migrates after a round opens. (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PreSale (first deployment): a purchase goes through only when ECDSA recovers the stored signer
    0x3359 (no code). Dormant: never opened a round since block 23,376,232; the owner (7702-delegated, nonce 45)
    can open one and changeSigner. The same owner and signer later ran PreSales 0xe593 and 0x9138 (now added rows).
    LOW -> INFORMATIONAL PQ-17, liveness. The refuter objected that ''who runs a later PreSale'' was stale (those
    sales ended) and that the justification was too narrow; I reworded both (''who later ran another PreSale'';
    ''purchases break whenever a round is open while the signer has real code'') and resubmitted.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned checks establish ECDSA-only purchases, a dormant round count of zero, and a live owner able to open rounds and replace the signer; no duplicate is filed."
  claims: "04675a9f64982a63ebba8ed0befa48383b8735fbe8b68d501c2498666dc88403"
related: []
---

## What happens

This PreSale sells only against a code its stored signer signed, checked by ECDSA. It has never opened a round since its creation at block 23,376,232; its owner, who later ran another PreSale, can open one. Then purchases revert if the signer takes real code; an EIP-7702 delegation still works.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x373a9a68da8d6158ca6ca9a1fbf9af7b989e7b13#code) reverts unless ECDSA recovers the stored signer; the code never asks that account.
- [Created](https://etherscan.io/tx/0xac01063594af77f52562d791484ebdbd3f99ba242499e23848b0a31955631558) at block 23,376,232; its round count is still zero, so every purchase reverts until the owner opens a round.
- Its owner also owns [PreSale 0xE593…47e3](https://etherscan.io/address/0xe593109f04418f780c9d04260c85ee28e5b347e3), created at block 23,426,965, with seven rounds and the same signer.

## Reviewer notes

### Mechanism

purchaseTokenWithETH (line 351) and purchaseTokenWithToken (line 435) run _validatePurchase and then _verifyMessage (line 574), which recovers the signer of the eth-signed hash of buyer, code and deadline (plus price data for tokens) with OpenZeppelin ECDSA and reverts with InvalidSignature unless it equals signerWallet (0x3359…27e4, no code). Under EIP-8151 a signer with real code recovers to zero; tryRecover turns zero into InvalidSignature (ECDSA.sol 149-150) and recover reverts with ECDSAInvalidSignature() (line 173), so every purchase reverts. Neither isValidSignature selector is in the code. changeSigner (lines 263-271, onlyOwner) writes a new signer. At the block buyEnabled is true but getRoundCount() is 0: _validatePurchase calls _verifyInRound (line 545), which reverts with RoundEnded when block.timestamp >= endTime (Rounds.sol 216-217); _roundIndex grows only in createNewRound (Rounds.sol 99), so no round has existed since creation at block 23,376,232. The owner 0x3806…876D (an account with an EIP-7702 delegation, nonce 45) can open one with createNewRound (Rounds.sol 97); ETH purchases also need setTokenPriceFeed, as tokenData(ETH) is unset. totalPurchases and totalRaised are 0 and it holds no ETH. The same owner owns PreSale 0xE593…47e3 (created at block 23,426,965, seven rounds, totalRaised 131,680,224,399, same signer) and PreSale 0x9138…C12a (created at block 23,425,792, one round, totalRaised 0, same signer).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the runtime code, and _verifyMessage only compares the ECDSA recovery.
- Ruled out: a purchase without the signature: claims are recorded only at lines 388 and 482, after the signature check at lines 351 and 435.
- Ruled out: path closed for good: no round exists, but the owner is an account that has sent transactions and can open one with createNewRound, so the path is dormant.
- Ruled out: unused implementation: not a proxy or clone template; the constructor sets the owner, signer and wallets (lines 239-247) and nothing initializes it later.
- Ruled out: breaks by itself: the recovery goes through Solidity's ecrecover (ECDSA.sol 148), which forwards all gas; no fixed gas amount.
- Ruled out: the later PreSales 0xE593…47e3 and 0x9138…C12a are other addresses with their own state; nothing about them is claimed beyond their owner, signer, creation block and rounds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
