---
id: ztldevilsauctionhouse-56ce7eff-signer-upgrade-only
format: 2
title: Devils auction refuses bids and sales once its signer key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, bidders lose the bid or purchase and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x56ce7effa21c995c5fb2e29fff18cdf6fc2fe8d2'
  name: ZtlDevilsAuctionHouse
  project: zeitls
  code: verified
  code_url: https://etherscan.io/address/0x3f340f7e1f7cac24a1afa8ab369edb2fa10df891#code
  proxy_of: '0x3f340f7e1f7cac24a1afa8ab369edb2fa10df891'
  copies: 1
  upgradeable: 'yes'
  admin: '0x02e4efc7ce5c8edafb3bb30694ff210c6db667bf'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Upgrade the auction house to a new signer key before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3f340f7e1f7cac24a1afa8ab369edb2fa10df891'
  file: contracts/ZtlDevilsAuctionHouse.sol
  line: 374
  has: address recovered = hash.recover(signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: verify
  source: '0x3f340f7e1f7cac24a1afa8ab369edb2fa10df891'
  file: contracts/ZtlDevilsAuctionHouse.sol
  line: 375
  has: return recovered == signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: bidsig
  source: '0x3f340f7e1f7cac24a1afa8ab369edb2fa10df891'
  file: contracts/ZtlDevilsAuctionHouse.sol
  lines:
  - 193
  - 208
  has: require(_verifySignature(hash, signature), "Wrong signature is provided");
  says: bid() reverts unless the signer signed the bidder's address
  for:
  - evidence-1
  - what
- id: purchsig
  source: '0x3f340f7e1f7cac24a1afa8ab369edb2fa10df891'
  file: contracts/ZtlDevilsAuctionHouse.sol
  lines:
  - 248
  - 260
  has: require(_verifySignature(hash, signature), "Wrong signature is provided");
  says: purchase() reverts unless the signer signed the token, price and expiry, then mints the token
  for:
  - evidence-1
  - what
- id: setonce
  source: '0x3f340f7e1f7cac24a1afa8ab369edb2fa10df891'
  file: contracts/ZtlDevilsAuctionHouse.sol
  lines:
  - 101
  - 117
  has: signer = _signer;
  says: the signer is written in initialize(), which runs once
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nosetter
  selector: '0x3f340f7e1f7cac24a1afa8ab369edb2fa10df891'
  fn: setSigner(address)
  absent: true
  says: the implementation has no setSigner function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: initialized
  storage: '0x56ce7effa21c995c5fb2e29fff18cdf6fc2fe8d2'
  slot: '0x0'
  is: 1
  says: the proxy's initializer has run, so initialize() cannot be called again
  for:
  - evidence-2
- id: proxyadmin
  call: '0x02e4efc7ce5c8edafb3bb30694ff210c6db667bf'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x56ce7effa21c995c5fb2e29fff18cdf6fc2fe8d2'
  is: '0x02e4efc7ce5c8edafb3bb30694ff210c6db667bf'
  says: this ProxyAdmin is the proxy's admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminowner
  call: '0x02e4efc7ce5c8edafb3bb30694ff210c6db667bf'
  fn: owner()(address)
  is: '0x7aea2070ec1be39df1f67a58dba6ce097442b082'
  says: the account that can upgrade the proxy through the ProxyAdmin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminlive
  nonce: '0x7aea2070ec1be39df1f67a58dba6ce097442b082'
  min: 1
  says: the ProxyAdmin's owner has sent transactions
  for:
  - action
  - evidence-2
- id: upgradesel
  selector: '0x02e4efc7ce5c8edafb3bb30694ff210c6db667bf'
  fn: upgrade(address,address)
  says: the ProxyAdmin has an upgrade function
  for:
  - action
  - evidence-2
- id: signer
  call: '0x56ce7effa21c995c5fb2e29fff18cdf6fc2fe8d2'
  fn: signer()(address)
  is: '0x810cdfa7d49ec5a6c21de02ecfbba7a1ad64a76d'
  says: the stored signer at the block
  for:
  - evidence-3
- id: signercode
  code: '0x810cdfa7d49ec5a6c21de02ecfbba7a1ad64a76d'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-3
- id: paused
  call: '0x56ce7effa21c995c5fb2e29fff18cdf6fc2fe8d2'
  fn: paused()(bool)
  is: false
  says: the auction house is not paused
  for:
  - evidence-3
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x56ce7effa21c995c5fb2e29fff18cdf6fc2fe8d2'
  is: 0
  says: the auction house holds no ETH at the block
  for:
  - evidence-3
  - whose
- id: refund
  source: '0x3f340f7e1f7cac24a1afa8ab369edb2fa10df891'
  file: contracts/ZtlDevilsAuctionHouse.sol
  lines:
  - 217
  - 225
  has: _safeTransferETHWithFallback(lastBidder, auction.amount);
  says: the ETH it holds during an auction is the bidders' bid, refunded when outbid
  for:
  - whose
- id: minter
  call: '0xf0b8b1f6685a5a2e95e922d0d45d89effa7a0cc6'
  fn: minter()(address)
  is: '0x56ce7effa21c995c5fb2e29fff18cdf6fc2fe8d2'
  says: the Devils token names this proxy its minter
  for:
  - what
- id: team
  source: '0x3f340f7e1f7cac24a1afa8ab369edb2fa10df891'
  file: contracts/ZtlDevilsAuctionHouse.sol
  line: 16
  has: Zeitls Devil's Auction House
  says: the verified source names the Zeitls Devil's Auction House
  for:
  - project
- id: "who-sends"
  source: "0x3f340f7e1f7cac24a1afa8ab369edb2fa10df891"
  file: "contracts/ZtlDevilsAuctionHouse.sol"
  line: 198
  has: "require(!auction.limited || _isInWhitelist(_msgSender()), \"Sender is not whitelisted\");"
  says: "bid acts for its sender: bidders send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "way-out"
  source: "0x3f340f7e1f7cac24a1afa8ab369edb2fa10df891"
  file: "contracts/ZtlDevilsAuctionHouse.sol"
  lines: [240, 242]
  has: "function settleAuction(uint256 tokenId) external {"
  says: "anyone settles an ended auction, without a signature"
  for:
  - what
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
- who: r-56ce7eff, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Zeitls Devil''s Auction House proxy (implementation 0x3f340f7e): bids and fixed-price purchases
    count only when ECDSA recovers the one stored signer 0x810cdfa7…, set once by initialize with no setter, so
    only an upgrade by the ProxyAdmin''s owner 0x7aea2070…, a live account, can replace it. Re-rated from LOW to
    INFORMATIONAL PQ-17 on the same root issue: sales stop only if the signer''s account takes real code; not paused,
    holds 0 ETH. The refuter agreed; it noted the token owner could also point the Devils token at a new minter.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bid and purchase need recover == signer (ZtlDevilsAuctionHouse.sol:374-375); signer is set only in initialize (line 117, slot 0 = 1), so only the live ProxyAdmin owner's upgrade can replace it"
  claims: "2113a0dbf582ac7f8dece4fb658b228e396fe91ad1b11c285e7e3cef0a029bed"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bids and sales are refused, but placed bids settle by settleAuction with no signature (way-out check); holds no ETH now; signer set once, upgrade-only; 20 checks ok."
  claims: "9ec21e74193f1c4b5f42b53620f07d444d7fee977ce75e52aa26981744f2d1cc"
related: []
---

## What happens

The Zeitls Devils auction house, the Devils token's minter, takes bids and fixed-price sales only with a signature from one stored signer key. If that key's account takes real code, bids and sales stop until an upgrade sets a new key. Bidders cannot make it vouch; a 7702 delegation still works.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x3f340f7e1f7cac24a1afa8ab369edb2fa10df891#code) recovers the signature with ECDSA and accepts it only if it equals the stored signer.
- [initialize](https://etherscan.io/address/0x3f340f7e1f7cac24a1afa8ab369edb2fa10df891#code) is the only code that writes the signer, and it has already run, so only an upgrade replaces the key.
- The [auction house](https://etherscan.io/address/0x56ce7effa21c995c5fb2e29fff18cdf6fc2fe8d2) is not paused and holds no ETH; its signer is an account without code.

## Reviewer notes

### Mechanism

The proxy delegates to ZtlDevilsAuctionHouse. bid() hashes the caller's address and purchase() hashes (tokenId, price, expireTime); both turn it into an Ethereum signed message and call _verifySignature, which recovers it with ECDSA (OpenZeppelin ECDSA, the ecrecover builtin with all gas) and requires the result to equal the stored signer, else reverts. bid() then takes the caller's ETH as the high bid and refunds the previous bidder; purchase() mints the token to the caller through the Devils token, whose minter() is this proxy, and sends the payment to the treasury. The signer is written only in initialize() (initializer), whose guard is already set at slot 0 of the proxy; the code has no setter. The proxy's admin is a ProxyAdmin owned by an account without code that has sent transactions, which can call upgrade(). settleAuction() needs no signature, so a bid already placed still settles. Under EIP-8151, once the signer's account has real code every recovery fails the comparison, so new bids and fixed-price purchases revert until an upgrade installs code with a new key. At the block the contract is unpaused, holds no ETH, and its signer is an account with no code and no sent transactions. Amended text: bidders need the key's signature and lose the bid or purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). Their way out needs no signature of it: settleAuction delivers the token, and a higher bid returns the last one.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: _verifySignature only compares the ECDSA result with the stored signer (lines 373-376).
- Ruled out: a setter for the signer: the source writes it only at line 117 in initialize, and the implementation has no setSigner(address) selector.
- Ruled out: an unused implementation: this is the proxy, its initializer has run (slot 0 is 1), and the Devils token names it minter.
- Ruled out: a fixed gas amount for the recovery: the ECDSA library calls the ecrecover builtin with all gas; the only fixed gas is the 30,000 for an ETH refund, unrelated to recovery.
- Ruled out: a later re-check of a held signature: each signature is checked in the same call that acts on it.
- Ruled out: a direct path for the same act: bid and purchase have none; settleAuction needs no signature but only settles bids already placed.
- Ruled out: a closed path: paused() is false at the block and the owner can create auctions; purchase needs only a signature and an unminted token id.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
