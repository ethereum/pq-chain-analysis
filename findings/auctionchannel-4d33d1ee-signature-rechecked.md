---
id: auctionchannel-4d33d1ee-signature-rechecked
format: 2
title: Signed auction bids fail to record once a signer takes real code
status: confirmed
severity: MEDIUM
justification: A signed bid fails to record once either signer takes real code; the function dies, nothing is locked,
  no update path.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d33d1eeab8f2e892849e81239b249d63f09d2d9'
  name: AuctionChannel
  code: verified
  code_url: https://etherscan.io/address/0x4d33d1eeab8f2e892849e81239b249d63f09d2d9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Record signed bids now and deploy a channel that asks signers with real code through ERC-1271 before either
  signer moves to real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x4d33d1eeab8f2e892849e81239b249d63f09d2d9'
  file: AuctionChannel.sol
  line: 50
  has: return ecrecover(hash, v, r, s);
  says: recover() returns the ecrecover precompile's result for the hash and signature
  for:
  - evidence-1
  - justification
  - what
- id: bid-sigs
  source: '0x4d33d1eeab8f2e892849e81239b249d63f09d2d9'
  file: AuctionChannel.sol
  lines:
  - 190
  - 191
  has: require(auctioneer == recover(_fingerprint, _signatureAuctioneer)); require(assistant == recover(_fingerprint,
    _signatureAssistant));
  says: updateWinnerBid requires both the auctioneer's and assistant's recovered signatures to match
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signers-set
  source: '0x4d33d1eeab8f2e892849e81239b249d63f09d2d9'
  file: AuctionChannel.sol
  lines:
  - 145
  - 146
  has: auctioneer = _auctioneer; assistant = _assistant;
  says: the constructor stores _auctioneer and _assistant as the two signers
  for:
  - action
  - evidence-2
  - what
- id: fingerprint
  source: '0x4d33d1eeab8f2e892849e81239b249d63f09d2d9'
  file: AuctionChannel.sol
  lines:
  - 178
  - 186
  has: '"auctionBid", _isAskBid, _bidder, _bidValue, _previousBidHash'
  says: the signed bid hash covers the bidder, bid value and previous bid hash
  for:
  - what
- id: record
  source: '0x4d33d1eeab8f2e892849e81239b249d63f09d2d9'
  file: AuctionChannel.sol
  lines:
  - 193
  - 194
  has: winnerBidder = _bidder; winnerBidValue = _bidValue;
  says: a matching bid stores winnerBidder and winnerBidValue and starts the challenge period
  for:
  - what
- id: auctioneer
  call: '0x4d33d1eeab8f2e892849e81239b249d63f09d2d9'
  fn: auctioneer()(address)
  is: '0xf9f59233150830e32b221ddc0867a0e549d8ecd0'
  says: the stored auctioneer is 0xf9f59233150830e32b221ddc0867a0e549d8ecd0 at the block
  for:
  - notes
- id: assistant
  call: '0x4d33d1eeab8f2e892849e81239b249d63f09d2d9'
  fn: assistant()(address)
  is: '0x50eab0373fd3acf72cd85efcf973ee75c5da244c'
  says: the stored assistant is 0x50eab0373fd3acf72cd85efcf973ee75c5da244c at the block
  for:
  - notes
- id: phase
  call: '0x4d33d1eeab8f2e892849e81239b249d63f09d2d9'
  fn: phase()(uint8)
  is: 0
  says: the auction is in its open phase (0) at the block
  for:
  - evidence-3
  - what
- id: winner
  call: '0x4d33d1eeab8f2e892849e81239b249d63f09d2d9'
  fn: winnerBidValue()(uint256)
  is: 0
  says: no bid value has been recorded at the block
  for:
  - evidence-3
  - what
- id: closing
  call: '0x4d33d1eeab8f2e892849e81239b249d63f09d2d9'
  fn: closingBlock()(uint256)
  is: 0
  says: the challenge period has not started at the block
  for:
  - notes
- id: no-proxy
  storage: '0x4d33d1eeab8f2e892849e81239b249d63f09d2d9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-2
  - justification
  - upgradeable
- id: no-upgrade
  selector: '0x4d33d1eeab8f2e892849e81239b249d63f09d2d9'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo(address) selector
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
- id: no-1271
  bytecode: '0x4d33d1eeab8f2e892849e81239b249d63f09d2d9'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - action
  - what
- id: all-gas
  bytecode: '0x4d33d1eeab8f2e892849e81239b249d63f09d2d9'
  has: 6000865af1
  says: the code's only CALL is made with GAS, forwarding all remaining gas to the precompile
  for:
  - what
- id: auctioneer-code
  code: '0xf9f59233150830e32b221ddc0867a0e549d8ecd0'
  is: empty
  says: the auctioneer account has no code at the block
  for:
  - evidence-3
- id: assistant-code
  code: '0x50eab0373fd3acf72cd85efcf973ee75c5da244c'
  is: empty
  says: the assistant account has no code at the block
  for:
  - evidence-3
- id: auctioneer-nonce
  nonce: '0xf9f59233150830e32b221ddc0867a0e549d8ecd0'
  is: 0
  says: the auctioneer account has sent no transaction at the block
  for:
  - notes
- id: assistant-nonce
  nonce: '0x50eab0373fd3acf72cd85efcf973ee75c5da244c'
  is: 0
  says: the assistant account has sent no transaction at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4d33d1ee, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-170, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: 'kept: AuctionChannel 0x4d33d1ee: updateWinnerBid recovers the auctioneer''s and assistant''s ECDSA signatures,
    fixed in the constructor; a bidder holding the signed bid cannot record it once either signer takes real code.
    No update path; the function dies, nothing is locked, MEDIUM liveness. Channel open with no bid recorded; signers
    are codeless EOAs. Refuter agreed.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show updateWinnerBid requires ECDSA from the constructor-set auctioneer and assistant; real code stops bids, nothing locked, MEDIUM liveness fits."
  claims: "1829009065152b41f283dec8e1071100c19a5538964bdc6a9d9ea7ff11cf9cbd"
related: []
---

## What happens

The open channel has no bid recorded; bids need ECDSA signatures from the auctioneer and assistant, set in the constructor. If either signer's account takes real code, the bid cannot be recorded and the bidder loses the signed result. Warming changes only gas; only the signer's own code can vouch.

## Evidence

- The [verified source](https://etherscan.io/address/0x4d33d1eeab8f2e892849e81239b249d63f09d2d9#code) recovers each bid signature with ECDSA and requires the auctioneer's and assistant's addresses (lines 190-191).
- The constructor sets both signers (lines 145-146); the [contract](https://etherscan.io/address/0x4d33d1eeab8f2e892849e81239b249d63f09d2d9#code) is not a proxy and has no upgrade function.
- At block 26,438,999 the [channel](https://etherscan.io/address/0x4d33d1eeab8f2e892849e81239b249d63f09d2d9#code) is open (phase 0) with no bid recorded (winnerBidValue 0), and both signers have no code.

## Reviewer notes

### Mechanism

updateWinnerBid (AuctionChannel.sol lines 160-199) hashes "auctionBid", _isAskBid, _bidder, _bidValue and _previousBidHash (178-186), prefixes the Ethereum signed message (188), and requires auctioneer == recover(hash, _signatureAuctioneer) (190) and assistant == recover(hash, _signatureAssistant) (191). recover (16-52) splits a 65-byte signature and calls ecrecover(hash, v, r, s) (50), returning address(0) when the precompile returns nothing. The constructor sets auctioneer and assistant once (145-146) after checking their signatures over the opening fingerprint (142-143); the source has no other assignment to either, the contract is not a proxy, and the dispatcher holds only this source's selectors. On a match, lines 193-198 store winnerBidder and winnerBidValue and start the challenge period; tryClose (204-208) closes only from PHASE_CHALLENGE after closingBlock. Under EIP-8151 ecrecover returns nothing once the recovered account has real code, so either signer taking real code makes both requires fail and the bidder holding the signed bid loses the record.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no 1626ba7e or 20c13b0b selector in the runtime code; recover only calls ecrecover (line 50).
- Ruled out: Fixed gas: the code's only CALL is made with GAS at 0x5c7 (bytes 6000865af1), forwarding all remaining gas; nothing breaks on activation day.
- Ruled out: Setter or upgrade: EIP-1967 implementation slot empty, upgradeTo(address) absent, and auctioneer/assistant assigned only in the constructor (145-146); the dispatcher has only the source's public selectors, with no setter.
- Ruled out: Direct path: updateWinnerBid is the only function writing winnerBidder or winnerBidValue (193-194), after both require checks; no unsigned path records a bid.
- Ruled out: Signer state: auctioneer 0xf9f5...ecd0 and assistant 0x50ea...244c have no code and nonce 0 at the block; a key that never sent a transaction is presumed live.
- Ruled out: State: phase 0 (PHASE_OPEN), closingBlock 0, winnerBidValue 0 at the block; tryClose acts only in PHASE_CHALLENGE after closingBlock, so the signed path is open.
- Ruled out: Taken back without migrating: no function cancels a signed bid or expires it in PHASE_OPEN; the signers can only supersede it by signing a higher bid.
- Ruled out: Vouch and warming: the sender is the bidder, not the signer; warming changes only the price, and the vouch needs the signer's own code to run first, which the bidder cannot make happen.
- Ruled out: Use: sole deployment (copies 1), not a proxy or implementation; the census table shows two recoveries at its creation block 5,862,546 and none after, so updateWinnerBid was never called.
- Ruled out: A 7702 delegation at a signer still recovers, so only real code breaks the check.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
