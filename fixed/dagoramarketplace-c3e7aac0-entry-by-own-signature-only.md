---
id: dagoramarketplace-c3e7aac0-entry-by-own-signature-only
format: 2
title: DAgora traders whose accounts take real code lose signed trades
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a signer with real code; the other trader sends and loses the trade, so it calls that wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3'
  name: DAgoraMarketplace
  code: verified
  code_url: https://etherscan.io/address/0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3#code
  copies: 1
  upgradeable: 'no'
  admin: '0x433baf6c9dab45201d53fb99b88392c0bb20db3f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell traders to finish signed trades here before moving their accounts to real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3'
  file: DAgoraMarketplace.sol
  lines:
  - 1175
  - 1178
  has: return ECDSA.recover(ethSignedMessageHash, _signature);
  says: _getSigner recovers the order signer with ECDSA over the signed message
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3'
  file: DAgoraMarketplace.sol
  lines:
  - 1201
  - 1204
  has: return ECDSA.recover(ethSignedMessageHash, _signature) == _signerExpected;
  says: _verifySignature compares the recovered signer with the expected address
  for:
  - notes
- id: ecrecover
  source: '0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3'
  file: DAgoraMarketplace.sol
  lines:
  - 73
  - 74
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls ecrecover and rejects an empty answer
  for:
  - action
  - evidence-3
  - what
- id: revert
  source: '0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3'
  file: DAgoraMarketplace.sol
  line: 74
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: recover reverts with invalid signature when the recovery returns no address
  for:
  - action
  - evidence-3
  - what
- id: buy-seller
  source: '0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3'
  file: DAgoraMarketplace.sol
  lines:
  - 1506
  - 1508
  has: address seller = _getSigner(_metaAddress, _metaUint, _saleByTokenAddresses, _saleByAmounts, _signature);
  says: buy recovers the seller from the signature and passes msg.sender as the buyer
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: sell-buyer
  source: '0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3'
  file: DAgoraMarketplace.sol
  lines:
  - 1534
  - 1537
  has: address buyer = _getSigner(_metaAddress, _metaUint, _buyByTokenAddresses, _buyByAmounts, _signature);
  says: sell recovers the buyer from the signature and passes msg.sender as the seller
  for:
  - evidence-1
  - evidence-2
  - justification
  - what
- id: cancel
  source: '0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3'
  file: DAgoraMarketplace.sol
  lines:
  - 1562
  - 1563
  has: 'require(msg.sender == _getSigner(_metaAddress, _metaUint, _buySaleByTokenAddresses, _buySaleByAmounts, _signature),
    "DAgora Marketplace: Signature not match");'
  says: cancel requires the caller to be the signer and only disables the signature
  for:
  - notes
- id: endbid-admin
  source: '0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3'
  file: DAgoraMarketplace.sol
  line: 1647
  has: external onlyAdmin isUnuseSignature(_signature) {
  says: endBid is callable only by an admin
  for:
  - notes
- id: endbid-verify
  source: '0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3'
  file: DAgoraMarketplace.sol
  line: 1660
  has: 'require(_verifySignature(messageHash, _signature, _buyer), "DAgora Marketplace: Invalid Signature");'
  says: endBid checks the buyer's signature in the admin's call
  for:
  - notes
- id: no1271
  selector: '0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  selector: '0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the runtime code has no legacy isValidSignature selector
  for:
  - action
  - evidence-1
  - justification
  - what
- id: code
  code: '0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3'
  is: contract
  bytes: 18993
  says: the address runs its verified code directly, with no proxy
  for:
  - notes
- id: census
  ref: https://github.com/ethereum/pq-chain-analysis/blob/8da0773310db79551c2bd403a39951dbd2ebf3bb/studies/ecrecover-caller-census/results/tail.csv
  says: the census records 6 recoveries on this code, the last at block 22,315,068
  for:
  - notes
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c3e7aac0, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-186, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DAgoraMarketplace 0xc3e7aac0: buy (DAgoraMarketplace.sol 1486-1511) recovers the seller with _getSigner
    (1506) and calls _buyToken with the recovered seller and msg.sender as buyer (1508); sell (1520-1540) recovers
    the buyer (1534) and calls _buyToken with msg.sender as seller and the recovered buyer (1537). _getSigner (1175-1179)
    calls ECDSA.recover (1178), which calls ecrecover (73) and reverts on address(0) (74); no ERC-1271 selector
    is in the runtime code. PQ-21 entry-by-own-signature-only, migration notice, INFORMATIONAL, liveness: the other
    party sends the call and the code never calls the signer''s account before the check, so a signer whose account
    takes real code cannot vouch; unfixed: no-vouch (lead ruling #4197). cancel (1563) needs the signer as caller
    and only disables the signature; endBid (1647, 1660) is onlyAdmin and checks the buyer''s signature. listingForAuction
    escrows the NFT for an admin-ended auction, a different act. Refuter r-c3e7aac0 agreed with no objection; draft
    written by the reader session (subagent quota unavailable).'
- who: "reader-186"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: buy recovers the seller (1506) and sell recovers the buyer (1534) with ECDSA (1178, 73-74), no ERC-1271 selector, the counterparty sends and the signer is never called before the check, so unfixed: no-vouch fits #4197; cancel only disables the signature."
  claims: "f2b621c1d0519f815911826b95642083208170853cb9753d18ced0d3cae7e40f"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the other trader sends the call and loses the trade when the signer's signature fails, so it calls the signer's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The other trader sends the call and loses the trade if the signer's signature fails, so by the sender ruling it can call that wallet first: covered."
  claims: "47652ffec9f54ab18328f90eabd816031b49d48a88ee6a560d0fbce8d95a8747"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy-seller shows each side recovers the other's signature and the sender loses the trade when it fails, so it calls that wallet first: covered"
  claims: "47652ffec9f54ab18328f90eabd816031b49d48a88ee6a560d0fbce8d95a8747"
related: []
---

## What happens

DAgora settles a signed order on ECDSA: buy recovers the seller and sell recovers the buyer. The other trader sends the call and loses the trade if that signature fails, so it can call the signer's wallet first, which vouches.

## Evidence

- [DAgoraMarketplace.sol](https://etherscan.io/address/0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3#code) recovers the seller in buy and the buyer in sell with ECDSA, with no ERC-1271 path.
- [DAgoraMarketplace.sol](https://etherscan.io/address/0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3#code) moves the NFT and payment between the recovered signer and the caller, so the counterparty sends the trade.
- [ECDSA.sol](https://etherscan.io/address/0xc3e7aac0b4ecdc1fd904529f614bb54b41a4cbe3#code) reverts when the recovery returns no address, so a signer with real code can trade only if its wallet vouched first.

## Reviewer notes

### Mechanism

buy (DAgoraMarketplace.sol 1486-1511) recovers the seller with _getSigner (1506) and calls _buyToken with the recovered seller and msg.sender as buyer (1508); sell (1520-1540) recovers the buyer (1534) and calls _buyToken with msg.sender as seller and the recovered buyer (1537). _getSigner (1175-1179) hashes the order and calls ECDSA.recover (1178), which calls ecrecover (73) and reverts when it returns address(0) (74); _verifySignature (1201-1205) compares the recovered signer with the expected address. Neither ERC-1271 selector is in the runtime code. cancel (1562-1567) requires msg.sender to be the signer and only disables the signature; endBid (1647-1681) is onlyAdmin and checks the buyer's signature (1660). The other trader sends the call and loses the trade when the signer's signature fails, so it can call the signer's wallet first, whose code vouches. The signer keeps its assets in its own wallet until the trade. The owner (0x433b...) can set fees and withdraw, not place orders. The census records 6 recoveries on this code, the last at block 22,315,068.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with real code: the runtime code has neither isValidSignature selector and _getSigner recovers with ECDSA only.
- Ruled out: a direct call for the signed trade: buy and sell are the only paths that move the signer's assets by signed order; listingForAuction escrows the seller's NFT for an admin-ended auction (a different act), and cancel only disables the signature.
- Ruled out: the signer can cancel: cancel requires msg.sender == the signer (1563) and only disables the signature, so it does not replace the trade.
- Ruled out: the signer is called first: before _getSigner, buy and sell check only the time, the argument shape and the payment token; the signer's account is never called.
- Ruled out: a fixed or tight gas amount: ECDSA.recover calls ecrecover with all remaining gas.
- Ruled out: a closed path: the contract is not a proxy and has no pause; the census records 6 recoveries, the last at block 22,315,068.
- Ruled out: another copy of the code: the dossier lists no copies and no dependents.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5007: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
