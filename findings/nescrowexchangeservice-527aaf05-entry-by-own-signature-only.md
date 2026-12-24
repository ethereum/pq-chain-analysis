---
id: nescrowexchangeservice-527aaf05-entry-by-own-signature-only
format: 2
title: Traders whose accounts take real code can no longer trade on Nescrow Exchange
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the owner or admin sends and earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  name: NescrowExchangeService
  project: nescrow
  code: verified
  code_url: https://etherscan.io/address/0x527aaf059860ed348fe3f2ac1e016f5090f8ee84#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell traders to finish signed trades and withdraw deposits before their accounts take real code.
evidence_level: source
checks:
- id: admin-gate
  source: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  file: NescrowExchangeService.sol
  line: 46
  has: require(msg.sender == owner || admins[msg.sender]);
  says: onlyAdmin lets in only the owner and the admins the owner sets
  for:
  - evidence-1
  - evidence-3
  - what
  - justification

- id: trade-gate
  source: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  file: NescrowExchangeService.sol
  lines:
  - 266
  - 271
  has: ) external onlyAdmin {
  says: trade can be sent only by the owner or an admin
  for:
  - evidence-1
  - what
  - justification

- id: pay-gate
  source: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  file: NescrowExchangeService.sol
  lines:
  - 315
  - 320
  has: ) external onlyAdmin {
  says: exchangeAndPay can be sent only by the owner or an admin
  for:
  - what
  - justification

- id: tips-gate
  source: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  file: NescrowExchangeService.sol
  lines:
  - 355
  - 360
  has: ) external onlyAdmin {
  says: tradeWithTips can be sent only by the owner or an admin
  for:
  - what
  - justification

- id: maker
  source: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  file: NescrowExchangeService.sol
  line: 280
  has: require(ecrecover(keccak256(abi.encodePacked("\x19\x01", DOMAIN_SEPARATOR, orderHash)), uint8(values[0]),
    rs[0], rs[1]) == addresses[0]);
  says: trade needs the maker's signature to recover to the maker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker
  source: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  file: NescrowExchangeService.sol
  line: 287
  has: require(ecrecover(keccak256(abi.encodePacked("\x19\x01", DOMAIN_SEPARATOR, orderHash2)), uint8(values[1]),
    rs[2], rs[3]) == addresses[1]);
  says: trade needs the taker's signature to recover to the taker named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay-maker
  source: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  file: NescrowExchangeService.sol
  line: 329
  has: require(ecrecover(keccak256(abi.encodePacked("\x19\x01", DOMAIN_SEPARATOR, orderHash)), uint8(values[0]),
    rs[0], rs[1]) == addresses[0]);
  says: exchangeAndPay needs the exchanger's signature
  for:
  - what
- id: pay-user
  source: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  file: NescrowExchangeService.sol
  line: 336
  has: require(ecrecover(keccak256(abi.encodePacked("\x19\x01", DOMAIN_SEPARATOR, orderHash2)), uint8(values[1]),
    rs[2], rs[3]) == addresses[1]);
  says: exchangeAndPay needs the paying user's signature
  for:
  - what
- id: tips-maker
  source: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  file: NescrowExchangeService.sol
  line: 371
  has: require(ecrecover(keccak256(abi.encodePacked("\x19\x01", DOMAIN_SEPARATOR, orderHash)), uint8(values[0]),
    rs[0], rs[1]) == addresses[0]);
  says: tradeWithTips needs the maker's signature
  for:
  - what
- id: tips-taker
  source: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  file: NescrowExchangeService.sol
  line: 380
  has: require(ecrecover(keccak256(abi.encodePacked("\x19\x01", DOMAIN_SEPARATOR, orderHash2)), uint8(values[1]),
    rs[2], rs[3]) == addresses[1]);
  says: tradeWithTips needs the taker's signature
  for:
  - what
- id: deposit
  source: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  file: NescrowExchangeService.sol
  line: 96
  has: increaseBalance(msg.sender, address(0), amount);
  says: a deposit is credited to the user who sends it
  for:
  - whose
- id: lock
  source: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  file: NescrowExchangeService.sol
  lines:
  - 242
  - 246
  has: tradesLocked[user] = block.number + 20000;
  says: a user opens its own withdrawal window by a direct call
  for:
  - evidence-2
  - justification
- id: withdraw
  source: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  file: NescrowExchangeService.sol
  lines:
  - 162
  - 169
  has: require(reduceBalance(msg.sender, token, amount));
  says: withdraw pays the caller from its own balance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - whose
- id: withdraw-window
  source: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  file: NescrowExchangeService.sol
  line: 165
  has: require(tradesLocked[msg.sender] > block.number);
  says: withdraw needs the caller's own trades lock to be running
  for:
  - evidence-2
- id: name
  source: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  file: NescrowExchangeService.sol
  line: 71
  has: 'name: "Nescrow Exchange",'
  says: the contract's signing domain names Nescrow Exchange
  for:
  - project
- id: no-1271
  bytecode: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  has: '0x1626ba7e'
  absent: true
  says: the final ERC-1271 selector is nowhere in the code
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  has: '0x20c13b0b'
  absent: true
  says: the legacy ERC-1271 selector is nowhere in the code
  for:
  - what
- id: owner
  call: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  fn: getOwner()(address)
  is: '0xbd25c99a13bb0c64f76ee03a43a4063937a7878b'
  says: the owner at the block
  for:
  - what
- id: owner-eoa
  code: '0xbd25c99a13bb0c64f76ee03a43a4063937a7878b'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: owner-idle-then
  nonce: '0xbd25c99a13bb0c64f76ee03a43a4063937a7878b'
  is: 15
  at: 8200000
  says: the owner had sent 15 transactions by block 8,200,000 (July 2019)
  for:
  - what
- id: owner-idle-now
  nonce: '0xbd25c99a13bb0c64f76ee03a43a4063937a7878b'
  is: 15
  says: the owner has still sent 15 transactions at the block
  for:
  - what
- id: admin-on
  call: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  fn: admins(address)(bool)
  args:
  - '0x101d49ccbe5ea26dea30f491568dad8326f98a42'
  is: true
  says: this account is an admin at the block
  for:
  - evidence-3
  - what
- id: admin-eoa
  code: '0x101d49ccbe5ea26dea30f491568dad8326f98a42'
  is: empty
  says: that admin's account has no code
  for:
  - evidence-3
- id: r-admin-then
  nonce: '0x101d49ccbe5ea26dea30f491568dad8326f98a42'
  is: 63
  at: 9500000
  says: the named admin had sent 63 transactions by block 9,500,000 (17 February 2020)
  for:
  - evidence-3
  - what
- id: r-admin-now
  nonce: '0x101d49ccbe5ea26dea30f491568dad8326f98a42'
  is: 63
  says: 'the named admin has still sent 63 at the block: nothing since February 2020'
  for:
  - evidence-3
  - what
- id: fee-maker
  call: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  fn: makerFeeRate()(uint256)
  is: 0
  says: the maker fee rate is 0 at the block
  for:
  - what
  - justification

- id: fee-taker
  call: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  fn: takerFeeRate()(uint256)
  is: 0
  says: the taker fee rate is 0 at the block
  for:
  - what
  - justification

- id: fee-addr
  call: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  fn: feeAddress()(address)
  is: '0x42d8d9600445cdfcc327b02bdd916178b4c31ed5'
  says: feeAddress is 0x42d8..., not the owner or admin
  for:
  - what
  - justification

- id: fee-line
  source: '0x527aaf059860ed348fe3f2ac1e016f5090f8ee84'
  file: NescrowExchangeService.sol
  line: 302
  has: increaseBalance(feeAddress, addresses[3], safeDiv(amounts[9], makerFeeRate));
  says: a trade fee goes to feeAddress, not the admin who sends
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
- who: r-527aaf05, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3 / evidence-3: the card gives only the owner''s silence, then names an admin as the reason
    trading is not closed, without saying that this admin also has sent nothing since 17 February 2020 (nonce 63
    at block 9,500,000 and at the block). A reader takes the signed path as live. It should say the path looks dormant:
    neither the owner nor the named admin has sent a transaction since February 2020, though either key could still
    send a trade; whether other admins exist is not known (setAdmin emi (the card was edited after this answer)'
- who: reader-184, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NescrowExchangeService: only the owner or an admin sends a trade, which recovers both traders'' signatures;
    deposits leave by direct calls. PQ-21 INFORMATIONAL, liveness, unfixed no-vouch (lead''s 2026-12-21 interim).
    Correction by the reader on the refuter''s objection: the card says trading looks dormant, since neither the
    owner nor the named admin has sent a transaction for years, and either can still send one.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. NescrowExchangeService: only the owner or an admin sends a trade, which recovers both traders' signatures; deposits leave by direct calls. PQ-21 INFORM"
  claims: "14b6828b6395c3091c553496c864878e030eb05278bcc6a2721353db00dc38cb"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the owner or admin sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "0dcc8fb8b5a2db840ca97e2e1563124982b453db651208812b05c551903a31be"
related: []
---

## What happens

Trades between deposited balances are sent by the owner or an admin and need both traders' ECDSA signatures. Both fee rates are 0 at the block and any fee goes to feeAddress, not the sender, so the sender earns nothing and a trader cannot vouch.

## Evidence

- [trade](https://etherscan.io/address/0x527aaf059860ed348fe3f2ac1e016f5090f8ee84#code) accepts only the owner or an admin as sender and needs ecrecover to return the named maker and taker.
- [withdraw](https://etherscan.io/address/0x527aaf059860ed348fe3f2ac1e016f5090f8ee84#code) pays callers their own deposit with no signature, once they call tradesLock.
- [This account](https://etherscan.io/address/0x101d49ccbe5ea26dea30f491568dad8326f98a42) is still an admin at the block, so trading is not closed, though it has long sent nothing.

## Reviewer notes

### Mechanism

trade (lines 266-313), exchangeAndPay (315-353) and tradeWithTips (355-418) are onlyAdmin (line 46: the owner or an address in admins). Each recovers two EIP-712 order signatures with the built-in ecrecover and requires them to equal the two traders named in the call (280, 287, 329, 336, 371, 380), then moves their deposited balances. No function places or fills an order by the trader's own call. Under EIP-8151 a trader with real code recovers nothing and the call reverts. The owner or an admin sends the call and earns nothing (both fee rates are 0 at the block and fees go to feeAddress, not the sender (checks fee-maker, fee-taker, fee-addr, fee-line)); under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. transferTips, transfer and withdrawByAdmin (120-160) are also admin-sent and need the user's signature. The user's direct exit is tradesLock (242) then withdraw (162), open for 20,000 blocks per lock. ETH leaves by send with 2,300 gas (line 192), so an account whose receive code needs more cannot take ETH there; the holder sends that call itself. State: the trading functions have no pause; the owner's count is 15 at block 8,200,000 and at the block, and the admin 0x101d49cc, still enabled, has the same count, 63, at block 9,500,000 and at the block. Other admins cannot be ruled out: setAdmin emits no event. Trading looks dormant but can resume.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code.
- Ruled out: a direct way to trade: every trading function needs both signatures and an admin sender.
- Ruled out: locked deposits: the holder withdraws by its own calls (lines 162-169, 242-246), with no signature.
- Ruled out: a signature relied on earlier and checked later: both order signatures are checked in the call that settles the trade, and either trader can stop its orders with tradesLock.
- Ruled out: a path closed for good: an enabled admin remains, and there is no pause or end date on trading. Other admins were not listed, because that needs event or transaction history.
- Ruled out: a fixed gas amount: the built-in ecrecover forwards the remaining gas; the dossier lists no replay.
- Ruled out: the amount held: the tool reads 0 ETH and less than 1 dollar of priced tokens; unpriced tokens were not listed, so the card does not say that it holds nothing.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
