---
id: rc-kyc-e94a93e4-fixed-signer
format: 2
title: Token sale's fixed KYC keys stop buyer claims if one takes real code
status: confirmed
severity: INFORMATIONAL
justification: Buyer claims need one of two KYC keys fixed at deployment; if a key takes real code, its claims revert.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  name: RC_KYC
  code: verified
  code_url: https://etherscan.io/address/0xe94a93e43551513d46197c649bfba9f9d6d73f59#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: 'Keep both KYC signer accounts free of real code: the sale''s signers are fixed at deployment.'
evidence_level: source
checks:
- id: kyc-a
  call: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  fn: isKycSigner(address)(bool)
  args:
  - '0x9787295cdab28b6640bc7e7db52b447b56b1b1f0'
  is: true
  says: the first KYC key is trusted by the sale
  for:
  - notes
- id: kyc-b
  call: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  fn: isKycSigner(address)(bool)
  args:
  - '0x3b3f379e49cd95937121567ee696db6657861fb0'
  is: true
  says: the second KYC key is trusted by the sale
  for:
  - notes
- id: kyc-a-code
  code: '0x9787295cdab28b6640bc7e7db52b447b56b1b1f0'
  is: empty
  says: the first KYC key is a plain account with no code at the block
  for:
  - action
- id: kyc-b-code
  code: '0x3b3f379e49cd95937121567ee696db6657861fb0'
  is: empty
  says: the second KYC key is a plain account with no code at the block
  for:
  - action
- id: kyc-a-nonce
  nonce: '0x9787295cdab28b6640bc7e7db52b447b56b1b1f0'
  is: 0
  says: the first KYC key has sent no transaction, so it is presumed live
  for:
  - notes
- id: kyc-b-nonce
  nonce: '0x3b3f379e49cd95937121567ee696db6657861fb0'
  is: 0
  says: the second KYC key has sent no transaction, so it is presumed live
  for:
  - notes
- id: ecdsa
  source: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  file: RC_KYC.sol
  line: 123
  has: address signer = ecrecover(hash, _v, _r, _s);
  says: the KYC signature is recovered with ecrecover, with no call to the key's account
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-own
  source: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  file: RC_KYC.sol
  line: 110
  has: address signer = ecrecover(hash, _bv, _br, _bs);
  says: buyTokensFor recovers the buyer's own signature with ecrecover
  for:
  - notes
- id: keys-a
  source: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  file: RC_KYC.sol
  line: 100
  has: isKycSigner[0x9787295cdAb28b6640bc7e7db52b447B56b1b1f0] = true;
  says: the first KYC key is set in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: keys-b
  source: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  file: RC_KYC.sol
  line: 101
  has: isKycSigner[0x3b3f379e49cD95937121567EE696dB6657861FB0] = true;
  says: the second KYC key is set in the constructor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: constructor
  source: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  file: RC_KYC.sol
  lines:
  - 99
  - 102
  has: constructor() internal {
  says: the two keys are written in the constructor, which runs once at deployment
  for:
  - action
  - evidence-1
  - justification
  - what
- id: release
  source: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  file: RC_KYC.sol
  line: 132
  has: return releaseTokensTo(_buyerAddress);
  says: the tokens are released only after the KYC check in buyImplementation
  for:
  - what
- id: buy-sender
  source: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  file: RC_KYC.sol
  line: 117
  has: return buyImplementation(msg.sender, buyerId, maxAmount, v, r, s);
  says: buyTokens takes the KYC signature from the caller, who submits it
  for:
  - what
- id: ended
  call: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  fn: ended()(bool)
  is: true
  says: the sale is ended at the block
  for:
  - evidence-2
  - what
- id: endtime
  call: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  fn: endTime()(uint256)
  is: '1541026800'
  says: the sale's end time is 1,541,026,800, 31 October 2018
  for:
  - evidence-2
  - what
- id: set-time
  source: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  file: RC_KYC.sol
  lines:
  - 181
  - 183
  has: function setTime(uint256 _newStart, uint256 _newEnd) public onlyTokenSaleOwner {
  says: setTime sets a new end time when given one, for the sale's owner
  for:
  - evidence-2
  - what
- id: onlyowner
  source: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  file: RC_KYC.sol
  line: 177
  has: require(msg.sender == tokenSaleContract.owner() );
  says: only the token sale contract's owner can call setTime
  for:
  - evidence-2
  - what
- id: owner
  call: '0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7'
  fn: owner()(address)
  is: '0x644a7ba576a1132765625133d311419b72570053'
  says: the sale contract's owner is 0x644A7ba5
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x644a7ba576a1132765625133d311419b72570053'
  is: empty
  says: the owner is a plain account, not a contract
  for:
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x644a7ba576a1132765625133d311419b72570053'
  min: 1
  says: the owner account has sent transactions, so it is live
  for:
  - notes
- id: tokensale-slot
  storage: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  slot: '0x2'
  is: '0x0000000000000000000000008b850e007736b24f7a81ad776d3e7e0a5c6df4d7'
  says: the sale's token sale contract is 0x8b850e00
  for:
  - notes
- id: tokensale-addrc
  selector: '0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7'
  fn: addRC(address)
  says: the token sale contract has the addRC function of the source
  for:
  - notes
- id: tokensale-rc
  call: '0x8b850e007736b24f7a81ad776d3e7e0a5c6df4d7'
  fn: rc(address)(bool)
  args:
  - '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  is: true
  says: the token sale contract authorises this sale to send tokens
  for:
  - notes
- id: no-1271a
  selector: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the sale has no ERC-1271 function of that form
  for:
  - notes
- id: no-1271b
  selector: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the sale has no ERC-1271 function of that form either
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  is: '0'
  says: the sale holds no ether at the block
  for:
  - notes
- id: claim-path
  source: '0xe94a93e43551513d46197c649bfba9f9d6d73f59'
  file: RC_KYC.sol
  lines:
  - 120
  - 134
  has: require( isKycSigner[signer], "isKycSigner[signer]");
  says: buyImplementation runs the KYC check and reads no start or end time
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e94a93e4, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''The sale ended in 2018, but its owner can reopen it; then a key that takes real code
    stops the claims it signs.'' The claim path has no time check (buyImplementation lines 120-134, giveToken lines
    264-275), so the claims stop whether or not the sale is reopened. The card should say: ''The sale ended in 2018,
    but its owner can reopen it. A key that takes real code stops the claims it signs, reopened or not.'' Severity,
    category, pattern and unfixed are unchanged by this.; Not blocking, for  (the card was edited after this answer)'
- who: reader-202, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: RC_KYC (verified, not a proxy): buyTokens passes the caller''s KYC signature to buyImplementation
    (lines 120-134), which recovers the signer with ecrecover (line 123) and requires isKycSigner[signer] (line
    125); two keys set only in the constructor (lines 99-101); no setter, no upgrade, no ERC-1271. The claim path
    reads no start or end time. The sale ended in 2018 (endTime 1,541,026,800) but the sale owner 0x644a (EOA, live)
    can reopen it with setTime; at the block both keys are EOAs with nonce 0 and the contract holds no ETH. Buyers
    submit signatures and the contract calls nothing on the key, so they cannot make it vouch: unfixed third-party,
    INFORMATIONAL, impact liveness. Refuter objected that what-2 made reopening the trigger; reader reworded it
    to say claims stop reopened or not, added the claim-path check, re-verified and settled kept.'
- who: "reader-202"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: buyTokens checks an ECDSA KYC signature against two keys set only in the constructor, with no setter, upgrade or ERC-1271; the claim path reads no time gate and buyers submit signatures while the contract calls nothing on the key, so unfixed: third-party is right; the ended sale can be reopened by the sale owner."
  claims: "fb1990cf56b4fd3979337f08689f0e2483413a4fe59739e78bbc4feef00dbaf4"
related: []
---

## What happens

Tokens need a KYC signature from one of two keys fixed at deployment. The sale ended in 2018, but its owner can reopen it. A key that takes real code stops the claims it signs, reopened or not. Buyers submit those signatures and lose; the contract never calls the key, so they cannot make it vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0xe94a93e43551513d46197c649bfba9f9d6d73f59#code) recovers each KYC signature with ecrecover and accepts only two keys set in the constructor.
- The sale's [owner](https://etherscan.io/address/0x644a7ba576a1132765625133d311419b72570053) can call setTime to move the end time, which reopens the ended sale.

## Reviewer notes

### Mechanism

buyTokens (line 116) passes the caller's KYC signature to buyImplementation (line 120), which recovers the signer with ecrecover (line 123) and requires isKycSigner[signer] (line 125). The two keys are written only in the constructor (lines 99-101), which runs once at deployment; the contract is not a proxy and is not upgradeable. A passing signature reaches releaseTokensTo (line 132), then giveToken, which sends pending tokens through the token contract (lines 264-275). Both keys are plain accounts with no code at the block, nonce 0. The window is closed: ended() is true because now is after endTime 1,541,026,800 (31 October 2018), so takeEther (lines 230-232) reverts. The sale's owner, a live plain account, can call setTime (lines 181-184, guarded by lines 176-179) to set a new endTime, which reopens the window. A buyer who pays with a signature runs takeEther and giveToken in one call; a plain transfer (fallback, line 224) waits for a signed claim, and the owner can refund it (refundEther, lines 277-281). A key with real code makes ecrecover return nothing, so the claim reverts. Nothing in the source calls the key. The recovery has no fixed gas amount (line 123), so warming the key changes nothing; only the key's own code could vouch, and a buyer's transaction cannot run it first.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the code, so a key with code is not asked another way.
- Ruled out: A setter: no function in the sale writes isKycSigner; the sale's owner functions change the times, the minimum and the refunds only.
- Ruled out: Closed for good: no. The owner's account is live and can call setTime, which reopens the window.
- Ruled out: Own-signature route: buyTokensFor (lines 108-114) also needs the buyer's own signature (line 110). The direct call buyTokens (lines 116-117) takes the same path, so losing the shortcut cuts nothing.
- Ruled out: Value: the contract holds no ether at the block (eth-balance). Its token balances are not read, and the card claims nothing about them.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
