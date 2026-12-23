---
id: feralfileenglishauction-ce85fa38-rotate-signer-before-migrating
format: 2
title: Feralfile auction signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed bids stop counting if the signer's account takes real code; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xce85fa385a6d6f6c3b709cd7aa2db116d3e1ac6d'
  name: FeralfileEnglishAuction
  code: verified
  code_url: https://etherscan.io/address/0xce85fa385a6d6f6c3b709cd7aa2db116d3e1ac6d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbeb9f810862c40a144925f568b1853d72acc492f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setSigner with a new key before the current signer's account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xce85fa385a6d6f6c3b709cd7aa2db116d3e1ac6d'
  file: FeralfileEnglishAuction.sol
  line: 857
  has: address reqSigner = ECDSA.recover(
  says: the signature is recovered with ECDSA only, no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xce85fa385a6d6f6c3b709cd7aa2db116d3e1ac6d'
  file: FeralfileEnglishAuction.sol
  line: 863
  has: return reqSigner == _signer;
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: signed-bid
  source: '0xce85fa385a6d6f6c3b709cd7aa2db116d3e1ac6d'
  file: FeralfileEnglishAuction.sol
  lines:
  - 1124
  - 1129
  has: _placeBid(auctionID_, bidder_, amount_, true);
  says: placeSignedBid requires a valid signature, then records the bid as one from Feral File
  for:
  - evidence-2
  - what
- id: no-eth
  source: '0xce85fa385a6d6f6c3b709cd7aa2db116d3e1ac6d'
  file: FeralfileEnglishAuction.sol
  line: 1109
  has: ) external {
  says: 'placeSignedBid is not payable: a signed bid carries no ETH'
  for:
  - what
- id: direct-bid
  source: '0xce85fa385a6d6f6c3b709cd7aa2db116d3e1ac6d'
  file: FeralfileEnglishAuction.sol
  lines:
  - 1097
  - 1098
  has: _placeBid(auctionID_, msg.sender, msg.value, false);
  says: placeBid records a bid paid in ETH by its sender, with no signature
  for:
  - what
- id: setsigner
  source: '0xce85fa385a6d6f6c3b709cd7aa2db116d3e1ac6d'
  file: FeralfileEnglishAuction.sol
  lines:
  - 868
  - 870
  has: function setSigner(address signer_) external onlyOwner
  says: the owner replaces the signer with setSigner
  for:
  - action
  - justification
  - what
- id: deployed
  selector: '0xce85fa385a6d6f6c3b709cd7aa2db116d3e1ac6d'
  fn: setSigner(address)
  says: the deployed code has the setSigner function of the verified source
  for:
  - action
- id: signer
  call: '0xce85fa385a6d6f6c3b709cd7aa2db116d3e1ac6d'
  fn: signer()(address)
  is: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  says: the stored signer
  for:
  - action
  - what
- id: owner
  call: '0xce85fa385a6d6f6c3b709cd7aa2db116d3e1ac6d'
  fn: owner()(address)
  is: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  says: the owner is the same account as the signer
  for:
  - action
  - justification
  - what
- id: signer-eoa
  code: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  is: empty
  says: the signer's account has no code now
  for:
  - what
- id: owner-live
  nonce: '0xbeb9f810862c40a144925f568b1853d72acc492f'
  min: 25740
  says: 'the owner account has sent 25,740 transactions: a live key'
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-ce85fa38, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Feral File English auction signed bids check the stored signer (also the owner);
    the owner can setSigner; ETH bids need no signature. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "77cac6dd8f061366f1bd0351473808f5b7fca9aac1667f59cd621c94696a483a"
related: []
---

## What happens

The auction accepts a bid without ETH when the stored signer signs it with ECDSA. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. Bids paid in ETH need no signature. The owner, the signer's own account, can replace the signer.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xce85fa385a6d6f6c3b709cd7aa2db116d3e1ac6d#code) recovers the signer with ECDSA and compares it with the stored signer.
- [placeSignedBid](https://etherscan.io/address/0xce85fa385a6d6f6c3b709cd7aa2db116d3e1ac6d#code) requires that signature before it records the bid.

## Reviewer notes

### Mechanism

placeSignedBid (lines 1101-1130) requires expiryTime_ > block.timestamp, builds a message over chainid, this address, auction id, bidder, amount and expiry, and requires isValidSignature (lines 851-864): OpenZeppelin ECDSA.recover on the eth-signed hash, compared with the stored _signer. It then calls _placeBid with fromFeralFile = true; such bids carry no ETH and are never refunded or forwarded to the vault (lines 1090, 1195). _validateNewBid requires an existing, open, unsettled auction and the minimum increment; there is no pause flag. setSigner (line 868, onlyOwner) replaces _signer with any nonzero address. At the block signer() and owner() are the same account 0xbeb9f810862c40a144925f568b1853d72acc492f, which has no code and nonce 25,740. renounceOwnership is overridden to do nothing (line 948). Since onlyOwner checks msg.sender, the owner can still call setSigner after its own account takes real code, but signed bids fail until it does.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: isValidSignature uses ECDSA.recover only (lines 857-863).
- Ruled out: path closed for good: the owner is a live account (nonce 25,740, no code) that can register new auctions with registerAuctions (line 961, onlyOwner); which auctions are open at the block was not read, since auction ids are only listed in logs.
- Ruled out: a direct path for the same act: placeBid (lines 1097-1098) records a bid paid in ETH by msg.sender, not a bid without ETH for another bidder; no owner function records a bid without a signature.
- Ruled out: a gas or sender-limit issue: ECDSA.recover uses the ecrecover builtin with all gas; the dossier lists no replays or transactions in the last 90 days.
- Ruled out: settleAuction forwards a signature to buyArtworks on another contract; that check belongs to that contract's own card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
