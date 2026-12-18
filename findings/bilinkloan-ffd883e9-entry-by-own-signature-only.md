---
id: bilinkloan-ffd883e9-entry-by-own-signature-only
format: 2
title: Makers whose accounts take real code can no longer post orders here
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a maker moves its own account to real code; nothing it already holds is affected.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffd883e94f7a3700aaf81a411bd164ad27acc656'
  name: BiLinkLoan
  code: verified
  code_url: https://etherscan.io/address/0xffd883e94f7a3700aaf81a411bd164ad27acc656#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe4e3627034a97b75d899ee7525d446bf2d42ad66'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell makers that once an account takes real code it can no longer post orders here; taking counterparty
  orders and repaying keep working.
evidence_level: source
checks:
- id: order
  source: '0xffd883e94f7a3700aaf81a411bd164ad27acc656'
  file: BiLinkLoan.sol
  line: 309
  has: bytes32 _hash= keccak256(abi.encodePacked(this, _arr1[0], _arr1[1], _arr2[1], _arr2[2], _arr2[3]));
  says: a maker signs an order over this contract, the token pair, the interest, the term and the expiry
  for:
  - what
- id: recovered
  source: '0xffd883e94f7a3700aaf81a411bd164ad27acc656'
  file: BiLinkLoan.sol
  line: 311
  has: 'require(ecrecover(_hash, _vMaker, _arr3[0], _arr3[1]) == (_borrowOrLend? _arr1[3] : _arr1[2]));'
  says: the trade counts only when ecrecover returns the counterparty named in the call, the order's maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: taker-calls
  source: '0xffd883e94f7a3700aaf81a411bd164ad27acc656'
  file: BiLinkLoan.sol
  lines:
  - 259
  - 265
  has: require(msg.sender==
  says: the caller must be the party on the other side of the loan; the maker's side enters by its signature
  for:
  - action
  - evidence-2
  - what
- id: fills-from-ledger
  source: '0xffd883e94f7a3700aaf81a411bd164ad27acc656'
  file: BiLinkLoan.sol
  lines:
  - 281
  - 283
  has: IBalance(contractBalance).modifyBalance(
  says: the trade moves both parties' balances in a linked balance contract
  for:
  - justification
- id: repay-direct
  source: '0xffd883e94f7a3700aaf81a411bd164ad27acc656'
  file: BiLinkLoan.sol
  line: 437
  has: require(msg.sender == _borrower);
  says: repayment takes no signature; the borrower calls the function itself
  for:
  - evidence-2
  - justification
- id: no-1271
  selector: '0xffd883e94f7a3700aaf81a411bd164ad27acc656'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-magic
  bytecode: '0xffd883e94f7a3700aaf81a411bd164ad27acc656'
  has: '0x1626ba7e'
  absent: true
  says: the ERC-1271 magic value appears nowhere in the code
  for:
  - notes
- id: code-in-place
  code: '0xffd883e94f7a3700aaf81a411bd164ad27acc656'
  is: contract
  bytes: 19064
  says: the address runs its own 19,064-byte code at the block; not a proxy or a delegation
  for:
  - notes
- id: legacy-off
  call: '0xffd883e94f7a3700aaf81a411bd164ad27acc656'
  fn: isLegacy()(bool)
  is: false
  says: the one switch that stops new trades is off at the block
  for:
  - what
- id: owner-set
  call: '0xffd883e94f7a3700aaf81a411bd164ad27acc656'
  fn: owner()(address)
  is: '0xe4e3627034a97b75d899ee7525d446bf2d42ad66'
  says: the account that can still set pledge ratios is the owner at the block
  for:
  - notes
- id: owner-live
  nonce: '0xe4e3627034a97b75d899ee7525d446bf2d42ad66'
  min: 1
  says: the owner account has sent transactions; it can still act
  for:
  - what
- id: ratio-guard
  source: '0xffd883e94f7a3700aaf81a411bd164ad27acc656'
  file: BiLinkLoan.sol
  line: 257
  has: tokenPledgeRatio[_arr1[0]][_arr1[1]]> 0
  says: a trade also needs the owner's pledge ratio for its token pair to be above zero
  for:
  - notes
- id: legacy-setter
  source: '0xffd883e94f7a3700aaf81a411bd164ad27acc656'
  file: BiLinkLoan.sol
  lines:
  - 233
  - 237
  has: isLegacy= true;
  says: the closure switch can only be set true; nothing sets it back
  for:
  - notes
- id: fills-counted
  source: '0xffd883e94f7a3700aaf81a411bd164ad27acc656'
  file: BiLinkLoan.sol
  lines:
  - 317
  - 319
  has: account2Order2TradeAmount[_arr1[3]][_hash]
  says: fills of one signed order are counted against the signer's total
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0xffd883e9, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''can neither lend nor borrow'' is false - the taker side of trade needs no signature
    (259-265 with 311), so an account with real code can still lend (_borrowOrLend=false, caller is the lender)
    and borrow (true, caller is the borrower) by taking an order the counterparty signed; only posting its own order
    stops.; title: ''can no longer lend or borrow here'' overstates the same way; it should say makers can no longer
    post orders, while taking the other side of a signed order and repaying stay (the card was edited after this
    answer)'
- who: reader-123, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A BiLinkLoan order book: the author moved the row off its PQ-19 template placement to PQ-21 (entry-by-own-signature-only,
    like AirSwap''s settled precedent) at INFORMATIONAL, and the refuter''s objection that the effect was overstated
    is resolved by the correction: only posting one''s own order stops for a maker whose account takes real code
    (the recovery returns nothing and the zero-check reverts the match), while taking a counterparty''s order needs
    no signature from the taker on either side, and repaying is direct. The card also now states the contract''s
    idle state at the block (the study''s read holds no transaction in the 90 days, nothing held) with its live
    owner able to reopen activity. The one-way isLegacy switch is off and the owner is a live EOA, so the path is
    open; a trade additionally needs the owner-set pledge ratio for its pair. Kept as refute-before-edit.json. Author
    and refuter agree after the correction.'
- who: "reader-123"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim settled: trade's only signature check (line 311 ecrecover) must return the maker, with no ERC-1271 and no direct order path; flag off and live owner keep the path open."
  claims: "64d035dc0fa9fbc3f98cc74638612fceb024be4924cfe13ec9fb33b830bc2646"
related: []
---

## What happens

A loan opens when one party signs and the other fills it; filling needs no signature from the filler. A maker whose account takes real code can no longer post an order; an EIP-7702 delegation still works. The contract is idle while its live owner can reopen it.

## Evidence

- [trade](https://etherscan.io/address/0xffd883e94f7a3700aaf81a411bd164ad27acc656#code) accepts an order only when ecrecover returns the counterparty named in it; the code has no ERC-1271 path.
- The same [contract](https://etherscan.io/address/0xffd883e94f7a3700aaf81a411bd164ad27acc656#code) requires the caller to be the other party, and a borrower repays by calling directly.

## Reviewer notes

### Mechanism

trade (lines 255-293) requires the legacy flag off and the owner's pledge ratio for the token pair above zero (line 257), then verifyInput (lines 297-333): it hashes the order over this contract, the pledge token, the borrow token, the interest, the term and the expiry (line 309), and requires ecrecover(hash, v, r, s) to return the maker, the party on the other side of the caller (line 311). trade then requires msg.sender to be that other party (lines 259-265), counts the fill against the signer's signed total (lines 315-329) and moves both parties' balances in the linked balance contract (lines 281-283). userRepay takes only the borrower's own call (line 437); forceRepay is owner-only (line 447); the legacy flag has a setter to true and none back (lines 233-237). At block 26,438,999 the flag is off, the linked balance, loan-logic and market-data contracts are set, and the owner is an externally owned account with a transaction count of 195. Under EIP-8151 a maker whose account holds real code recovers nothing, so line 311 fails and any trade on that maker's orders reverts; a caller with code works, since it only sends the call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct way for a maker to lend or borrow: besides the owner's setters and forceRepay (line 447), the external functions are trade and userRepay only; trade requires the caller to be the counterparty (lines 259-265) and userRepay only repays (line 437).
- Ruled out: an ERC-1271 path for a signer with code: the source has no isValidSignature and the code holds neither ERC-1271 selector (checks no-1271, no-1271-magic).
- Ruled out: the trade path closed for good: the legacy flag is false at the block, its only setter turns it on and none turns it back off (lines 233-237); the owner can still set pledge ratios (line 221).
- Ruled out: a signature another party holds and this contract re-checks after relying on it: the recovery sits inside trade, the same call that opens the loan, and a failed recovery only reverts that call.
- Ruled out: a fixed gas amount on the recovery: line 311 calls the built-in ecrecover with no gas operand, so no constant below the new recovery price is folded into the call.
- Ruled out: other code than what runs here: the address runs its own 19,064-byte code (check code-in-place); the scaffold read no delegation, no proxy slots and no delegatecall.
- Ruled out: the recovery living in a called contract: verifyInput recovers inside this contract (line 311); the linked balance and loan-logic contracts only record the loan.
- Ruled out: inactivity as a disproof: no event from this address in the 2,000 blocks before the pinned one; the header's 90-day figure rests on the study's earlier read, which the node's capped log windows cannot re-run here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
