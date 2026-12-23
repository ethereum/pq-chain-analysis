---
id: auction-1e96524f-fixed-signer
format: 2
title: Auction stops taking and settling bids if its hot wallet takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the hot wallet's account takes real code; its key is fixed in the code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e96524f0ffc6b00806b259e0015d9ba2350b9a1'
  name: Auction
  code: verified
  code_url: https://etherscan.io/address/0x1e96524f0ffc6b00806b259e0015d9ba2350b9a1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf2ec2fe12edfeb03e6241bfc8a8e918b63da4f93'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Settle or cancel open bids, and deploy an auction with a replaceable signer, before the hot wallet's account
  takes real code.
evidence_level: source
checks:
- id: sig
  source: '0x1e96524f0ffc6b00806b259e0015d9ba2350b9a1'
  file: contracts/Auction.sol
  line: 45
  has: address _signer = ecrecover(_hash, _v, _r, _s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x1e96524f0ffc6b00806b259e0015d9ba2350b9a1'
  file: contracts/Auction.sol
  line: 46
  has: return _signer == hotwallet;
  says: the recovered address must equal hotwallet
  for:
  - evidence-1
  - justification
  - what
- id: const
  source: '0x1e96524f0ffc6b00806b259e0015d9ba2350b9a1'
  file: contracts/Auction.sol
  line: 18
  has: address constant hotwallet = address(0xf2eC2fE12EDfeb03e6241bFC8A8E918B63da4F93);
  says: hotwallet is a constant in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: uses
  source: '0x1e96524f0ffc6b00806b259e0015d9ba2350b9a1'
  file: contracts/Auction.sol
  lines:
  - 86
  - 112
  has: require(isSigned(cancel, _bidID, 0, _r, _s, _v), "bad-signature");
  says: cancelBid and claimBid require the hotwallet signature
  for:
  - action
  - evidence-2
  - what
- id: escrow
  source: '0x1e96524f0ffc6b00806b259e0015d9ba2350b9a1'
  file: contracts/Auction.sol
  line: 62
  has: bid.amount = msg.value;
  says: a bid escrows the bidder's ETH
  for:
  - whose
- id: refund
  source: '0x1e96524f0ffc6b00806b259e0015d9ba2350b9a1'
  file: contracts/Auction.sol
  lines:
  - 92
  - 100
  has: '(bool success,) = msg.sender.call{ value : bid.amount}("");'
  says: cancelBid returns the escrowed ETH to the bidder after the signature check
  for:
  - evidence-2
  - what
  - whose
- id: hwcode
  code: '0xf2ec2fe12edfeb03e6241bfc8a8e918b63da4f93'
  is: empty
  says: the hot wallet has no code at the block
  for:
  - justification
  - what
- id: owner
  call: '0x1e96524f0ffc6b00806b259e0015d9ba2350b9a1'
  fn: owner()(address)
  is: '0xf2ec2fe12edfeb03e6241bfc8a8e918b63da4f93'
  says: the owner is the hot wallet itself
  for:
  - action
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1e96524f0ffc6b00806b259e0015d9ba2350b9a1'
  is: 0
  says: the auction holds no ETH at the block
  for:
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
- who: r-1e96524f, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-11, the reader who settled the row (also its author)
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Auction (verified): all four bid functions require ecrecover (all gas) to equal a constant hot
    wallet, which is also owner(); no ERC-1271. Hot wallet has no code and is live. Holds 0 ETH. Migration notice
    PQ-17 INFORMATIONAL, impact liveness, re-rated from HIGH. Refuter agreed with one note: evidence-2 said no function
    but cancelBid sends ETH back, while claimBid also pays escrow behind the same check; I corrected evidence-2
    (backed by the existing ''uses'' check, lines 86-112).'
- who: "reader-11"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: source checks: isSigned compares ecrecover to the constant hot wallet; cancelBid and claimBid both require it (lines 86-112)"
  claims: "001d44afc23dd045609be365825b0a0305d782672eb78d992704ff9a5cfb4c71"
related: []
---

## What happens

Bids, top-ups, cancels and claims each need an ECDSA signature from one hot wallet address fixed in the code. If that account takes real code, every one of them reverts and bidders cannot get their ETH back; an EIP-7702 delegation keeps working. At the block it holds no ETH.

## Evidence

- [isSigned](https://etherscan.io/address/0x1e96524f0ffc6b00806b259e0015d9ba2350b9a1#code) recovers the signature with ecrecover and accepts it only if it equals the constant hot wallet address.
- [cancelBid](https://etherscan.io/address/0x1e96524f0ffc6b00806b259e0015d9ba2350b9a1#code) refunds a bidder only after that signature check; claimBid, the other payout, sits behind the same check.

## Reviewer notes

### Mechanism

isSigned (Auction.sol, lines 36-47) hashes prefix, bid id, amount and msg.sender, recovers the signer with ecrecover and compares it with the constant hotwallet (line 18). makeBid (59), upBid (78), cancelBid (94) and claimBid (112) all require it. cancelBid refunds the bidder (line 99); claimBid pays the caller and the fee to hotwallet (lines 119-123). The only owner function is setFee (lines 126-129); Ownable adds transferOwnership and renounceOwnership. Nothing replaces hotwallet, and the contract is not a proxy. hotwallet is an account without code at the block and is also owner().

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or second path for the signer: isSigned compares only the ecrecover result (lines 44-46), and no function moves ETH without it.
- Ruled out: a fixed gas amount: the Solidity ecrecover builtin forwards all gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a setter or upgrade: hotwallet is a constant (line 18); the only owner function is setFee; the code has no delegatecall per the scaffold.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
