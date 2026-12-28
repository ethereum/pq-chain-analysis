---
id: auction-48aad28c-fixed-signer
format: 2
title: 'Bidders'' ETH locks if the auction''s fixed signer takes real code'
status: confirmed
severity: CRITICAL
justification: 'If the fixed key takes real code, no bid can be cancelled or claimed; bidders can''t make it vouch, nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48aad28c33a1bd93c2efb0c902d0b5be7d4e9d7b'
  name: Auction
  code: verified
  code_url: https://etherscan.io/address/0x48aad28c33a1bd93c2efb0c902d0b5be7d4e9d7b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1b933949ff99a9ce9f0fe43a3c5bf6a56c9ea705'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
unfixed: third-party
action: 'Cancel or settle every open bid before the hot wallet''s account takes real code, and move to an auction whose signer can be replaced.'
evidence_level: source
checks:
- id: const
  source: '0x48aad28c33a1bd93c2efb0c902d0b5be7d4e9d7b'
  file: contracts/Auction.sol
  line: 18
  has: address constant hotwallet = address(0x1B933949Ff99A9ce9f0Fe43a3C5Bf6a56c9eA705);
  says: the trusted signer is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x48aad28c33a1bd93c2efb0c902d0b5be7d4e9d7b'
  file: contracts/Auction.sol
  lines:
  - 46
  - 47
  has: return _signer == hotwallet;
  says: a signature counts only when ecrecover returns the hot wallet
  for:
  - evidence-1
  - justification
  - what
- id: bid-deposit
  source: '0x48aad28c33a1bd93c2efb0c902d0b5be7d4e9d7b'
  file: contracts/Auction.sol
  lines:
  - 60
  - 63
  has: bid.amount = msg.value;
  says: makeBid needs the signature and escrows the bidder's ETH
  for:
  - what
  - whose
- id: cancel-pay
  source: '0x48aad28c33a1bd93c2efb0c902d0b5be7d4e9d7b'
  file: contracts/Auction.sol
  lines:
  - 96
  - 101
  has: '(bool success,) = msg.sender.call{ value : bid.amount}("");'
  says: cancelBid needs the signature to return the escrowed ETH
  for:
  - action
  - what
  - whose
- id: claim-pay
  source: '0x48aad28c33a1bd93c2efb0c902d0b5be7d4e9d7b'
  file: contracts/Auction.sol
  lines:
  - 114
  - 121
  has: require(isSigned(claim, _bidID, 0, _r, _s, _v), "bad-signature");
  says: claimBid needs the signature to pay out a bid
  for:
  - what
- id: hot-nocode
  code: '0x1b933949ff99a9ce9f0fe43a3c5bf6a56c9ea705'
  is: empty
  says: the hot wallet has no code at the block
  for:
  - justification
  - what
- id: hot-nonce
  nonce: '0x1b933949ff99a9ce9f0fe43a3c5bf6a56c9ea705'
  is: 4
  says: the hot wallet has sent transactions
  for:
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x48aad28c33a1bd93c2efb0c902d0b5be7d4e9d7b'
  is: '0'
  says: the auction holds no ETH at the block
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-48aad28c, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Auction (verified): bids, top-ups, cancels and claims need a signature that ecrecover (all gas)
    matches to a hot wallet constant in the code; owner''s only function is setFee; no ERC-1271. Hot wallet has
    no code and is live. Holds 0 ETH. Breaks only if the hot wallet''s holder moves to real code: migration notice
    PQ-17 INFORMATIONAL, impact liveness, re-rated from HIGH. Refuter agrees; no corrections.'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: source checks: every escrow path requires ecrecover == constant hot wallet; no setter, no 1271; hot wallet has no code"
  claims: "bacab24471fadad084eb5133486638dc1b9b7a1b1bfac0e4f2f88fbfe6049403"
- who: "skylenet:T-01a2bd96-b4b4-77f2-bdcd-5038629a1be2, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isSigned requires the constant hot wallet, which has no code and nonce 4; the contract holds 0 ETH and only setFee is owner-callable."
  claims: "45b3911bac7a3ca37ca9b23df27c2c2a04d41556733b8b562bb66b50fd614ab4"
related: []
---

## What happens

This auction takes ETH bids and lets it out by cancel or claim, each only with an ECDSA signature of one key fixed in the code. If that key's account takes real code, every bid placed by then stays locked, and bidders can't make it vouch. It held no ETH at the block; anyone can still be given a bid.

## Evidence

- [isSigned](https://etherscan.io/address/0x48aad28c33a1bd93c2efb0c902d0b5be7d4e9d7b#code) recovers the signer with ecrecover and accepts it only if it equals the constant hotwallet address.

## Reviewer notes

### Mechanism

hotwallet is a compile-time constant (Auction.sol line 18). isSigned (lines 37-48) hashes prefix, bid id, amount and msg.sender, recovers with ecrecover and returns true only if the result equals hotwallet. makeBid (line 60) and upBid (line 79) need it to take ETH; cancelBid (line 96) and claimBid (line 114) need it to pay ETH out to msg.sender. No function changes hotwallet; the only owner function is setFee (lines 128-131), and the contract is not a proxy. The hot wallet has no code and nonce 4 at the block, and the contract holds 0 ETH, so no reserved bid holds funds today. The signed hash names msg.sender: a bidder brings the signature and gets the ETH. They can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md, PQ-17). Rated CRITICAL: others' funds would lock for good, and no update path exists. auction-58520766 is the same design. What it holds today doesn't set the rating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: isSigned has none (lines 37-48).
- Ruled out: a rescue or owner path to move ETH out: the only onlyOwner function is setFee (lines 128-131).
- Ruled out: locked funds today: the contract's ETH balance is 0 at the block, so impact is liveness, not funds-locked.
- Ruled out: a closed path: the hot wallet has no code and has sent transactions (nonce 4), so it is presumed live and can still sign bids.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ and re-rated from INFORMATIONAL to CRITICAL: someone other than the signer loses and can't make it vouch (#6011).
