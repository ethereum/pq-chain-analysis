---
id: transactionmanager-31efc4ae-signature-rechecked
format: 2
title: Connext NXTP routers go unpaid if a user's account takes real code mid-transfer
status: confirmed
severity: MEDIUM
justification: 'No update path, and only the router''s own liquidity is at stake: the user''s deposit returns after
  expiry.'
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x31efc4aeaa7c39e54a33fdc3c46ee2bd70ae0a09'
  name: TransactionManager
  project: connext
  code: verified
  code_url: https://etherscan.io/address/0x31efc4aeaa7c39e54a33fdc3c46ee2bd70ae0a09#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4d96f2d2143dd74a96d015a70953a5686fa6ed55'
value:
  usd: 4603
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Stop routers serving transfers here, or paying out to users whose accounts could take real code, before
  EIP-8151.
evidence_level: source
checks:
- id: send-sig
  source: '0x31efc4aeaa7c39e54a33fdc3c46ee2bd70ae0a09'
  file: contracts/TransactionManager.sol
  lines:
  - 497
  - 508
  has: ) == args.txData.user, "#F:022"
  says: on the sending chain only the router calls fulfill, and the user's signature must recover to the user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: credit
  source: '0x31efc4aeaa7c39e54a33fdc3c46ee2bd70ae0a09'
  file: contracts/TransactionManager.sol
  line: 511
  has: routerBalances[args.txData.router][args.txData.sendingAssetId] += args.txData.amount;
  says: the user's deposit is credited to the router only after that check
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: recv-sig
  source: '0x31efc4aeaa7c39e54a33fdc3c46ee2bd70ae0a09'
  file: contracts/TransactionManager.sol
  lines:
  - 515
  - 530
  has: _receivingChainFulfill(
  says: on the receiving chain the same user signature releases the router's liquidity to the user
  for:
  - action
  - justification
  - what
- id: cancel-any
  source: '0x31efc4aeaa7c39e54a33fdc3c46ee2bd70ae0a09'
  file: contracts/TransactionManager.sol
  lines:
  - 595
  - 612
  has: payable(args.txData.sendingChainFallback),
  says: after expiry anyone may cancel on the sending chain and the deposit goes back to the user's fallback
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: ecdsa
  source: '0x31efc4aeaa7c39e54a33fdc3c46ee2bd70ae0a09'
  file: contracts/TransactionManager.sol
  lines:
  - 763
  - 769
  has: return ECDSA.recover(
  says: signatures are recovered with ECDSA only
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x31efc4aeaa7c39e54a33fdc3c46ee2bd70ae0a09'
  is: '165896677688982964'
  says: the contract holds about 0.166 ETH
  for:
  - notes
- id: fulfill-expiry
  source: '0x31efc4aeaa7c39e54a33fdc3c46ee2bd70ae0a09'
  file: contracts/TransactionManager.sol
  line: 461
  has: require(args.txData.expiry >= block.timestamp, "#F:020");
  says: fulfill refuses a transaction whose expiry has passed
  for:
  - notes
- id: last-open-prepare
  logs: '0x31efc4aeaa7c39e54a33fdc3c46ee2bd70ae0a09'
  topic: '0x88fbf1dbc326c404155bad4643bd0ddadd23f0636929c66442f0433208b2c905'
  from: 17314962
  to: 17314962
  has: 00000000000000000000000000000000000000000000000000000000646f59ad
  says: the latest prepared transaction still open, at block 17,314,962, expires at timestamp 1,685,019,053 (May 2023)
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
reviews:
- who: r-31efc4ae, the row's refuter
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-11-30
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Connext NXTP TransactionManager: the router pays the user on the receiving chain, then claims the
    user''s deposit here only if the user''s ECDSA fulfill signature still recovers (lines 497-511); a user that
    moves to real code in between voids it, anyone refunds the user after expiry, and there is no update path. PQ-15,
    CRITICAL. Dormant (no calls in the 90 days; last recovery at block 17,120,914); whether transfers are still
    open needs logs, a question on the card, so it stays a candidate. Refuter agreed with no objection.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: "tools/verify_card.py, another model, from --prepare: Source re-read at 26,438,999: sending-chain fulfill credits the router only when ECDSA.recover returns the user; the router paid on the receiving chain first; no proxy or setter. Question answered: 11 open prepared transactions all expired by May 2023 (fulfill line 461 refuses them); the issue appli"
  claims: "5d6f2ca7d214c7bdc695bc36f6790f159fd3a6daecde8dc12afbd92508cbb977"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Corrected to MEDIUM: the router's own liquidity is at stake after it pays the user; the user's deposit returns after expiry, and no update path changes the ECDSA check."
  claims: "0e7ebac8f772061a33f2ba2a5946f94825cefbf5eb78bf9d1f9d059c82c9fa50"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The router sends fulfill and is credited only if ECDSA.recover (plain ecrecover) returns the user (497-511); the user signs, so only its code could vouch; cancel after expiry is checked."
  claims: "9ccc35edd85e1421a5831302163c98c3730cb85059158b9fc8af974d5563d624"
related: []
---

## What happens

Connext's NXTP contract credits the router only on the user's fulfill signature. The router has already paid the user with it on the other chain; if the user's account takes real code first, the claim fails. Only the user's own code could vouch, which the router cannot make it do.

## Evidence

- [fulfill](https://etherscan.io/address/0x31efc4aeaa7c39e54a33fdc3c46ee2bd70ae0a09#code) on the sending chain requires the recovered address to equal the user before crediting the router.
- [cancel](https://etherscan.io/address/0x31efc4aeaa7c39e54a33fdc3c46ee2bd70ae0a09#code) after expiry lets any caller return the deposit to the user's fallback address.

## Reviewer notes

### Mechanism

fulfill (TransactionManager.sol 443-550): on the sending chain (490-511) only the router may call, and recoverFulfillSignature must return txData.user before routerBalances[router] is credited with the user's deposit. On the receiving chain (513-530) the same signed payload, recovered with ECDSA (recoverSignature 763-769, OpenZeppelin ECDSA.recover over an eth-signed hash), releases the router's liquidity to the user. The receiving side runs first, so the router has paid before it presents the signature here. If the user's account takes real code in between, EIP-8151 makes the recovery return no address and the sending-chain fulfill reverts (#F:022). After expiry cancel (595-610) lets anyone send the deposit back to sendingChainFallback. The contract is not a proxy and the owner can only add or remove routers and assets (129-190), so the check cannot change. State: no call in the 90 days before the block; the last recorded recovery was at block 17,120,914. The contract holds 0.166 ETH and tokens; prepare stays open to approved routers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Open transactions: XATU's logs to the block show 11 prepared transactions with no Fulfilled or Cancelled log, prepared from block 13,930,195 to 17,314,962; the latest expires in May 2023, so fulfill refuses all of them at the block (line 461) and only a cancel to the user remains. Nothing the router relied on is still claimable today; the issue applies to transactions prepared from now on, which approved routers can still open.
- Ruled out: an ERC-1271 or code-size path for a user with code: recoverSignature only calls ECDSA.recover (763-769).
- Ruled out: a direct path for the router: the sending-chain fulfill has no branch that skips the signature (490-511).
- Ruled out: an update path: the contract is not a proxy and its owner functions only manage routers, assets and ownership.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-30: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-rated CRITICAL to MEDIUM by another-family reading: step 3 of the protocol-change rubric, only the router's own liquidity is at stake (the user's deposit returns after expiry).
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
