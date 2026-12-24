---
id: gaintdex-0d5eae17-entry-by-own-signature-only
format: 2
title: GaintDex makers lose order fills if their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for makers with real code; the taker sends and loses the fill, so it calls the maker''s wallet first.'
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d5eae179709e92b3bff65731158e8291c49eafb'
  name: GaintDex
  code: verified
  code_url: https://etherscan.io/address/0x0d5eae179709e92b3bff65731158e8291c49eafb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xea4207892fd379dc4545e60c1eae381630bee344'
value:
  usd: 56
  whose: mixed
  basis: held
activity: {}
impact: liveness
action: Tell makers to have their orders filled or withdraw their balances before their account takes real code;
  a taker sends trade.
evidence_level: source
checks:
- id: rec
  source: '0x0d5eae179709e92b3bff65731158e8291c49eafb'
  file: GaintDex.sol
  line: 114
  has: require((ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash),v,r,s) == user) &&
  says: trade recovers the signer with ecrecover and requires it to equal the named user
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec-ck
  source: '0x0d5eae179709e92b3bff65731158e8291c49eafb'
  file: GaintDex.sol
  lines:
  - 111
  - 119
  has: function trade(
  says: trade is public and takes the maker's signed order from a caller
  for:
  - what
- id: withdraw
  source: '0x0d5eae179709e92b3bff65731158e8291c49eafb'
  file: GaintDex.sol
  lines:
  - 84
  - 88
  has: require(msg.sender.call.value(amount)());
  says: withdraw pays the caller's own stored ETH balance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0x0d5eae179709e92b3bff65731158e8291c49eafb'
  file: GaintDex.sol
  line: 80
  has: tokens[0][msg.sender] = safeAdd(tokens[0][msg.sender], msg.value);
  says: deposit credits the sender's own balance
  for:
  - evidence-3
  - what
  - whose
- id: trade-bal
  source: '0x0d5eae179709e92b3bff65731158e8291c49eafb'
  file: GaintDex.sol
  line: 128
  has: tokens[tokenGive][user] = safeSub(tokens[tokenGive][user], safeMul(amountGive, amount) / amountGet);
  says: tradeBalances spends the maker's stored balance
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0d5eae179709e92b3bff65731158e8291c49eafb'
  is: '31247965186079534'
  says: the contract holds 0.031 ETH at the block
  for:
  - evidence-3
- id: admin-only
  source: '0x0d5eae179709e92b3bff65731158e8291c49eafb'
  file: GaintDex.sol
  lines:
  - 59
  - 77
  has: require(msg.sender == admin);
  says: the admin setters only change admin, feeAccount, feeMake and feeTake
  for:
  - notes
- id: fee-account
  call: '0x0d5eae179709e92b3bff65731158e8291c49eafb'
  fn: feeAccount()(address)
  args: []
  is: '0xea4207892fd379dc4545e60c1eae381630bee344'
  says: feeAccount is also the admin address
  for:
  - whose
- id: fee-balance
  call: '0x0d5eae179709e92b3bff65731158e8291c49eafb'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0xea4207892fd379dc4545e60c1eae381630bee344'
  is: '337959275879482'
  says: the fee account holds 0.000338 ETH of the contract's balance
  for:
  - whose
- id: "amended"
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
- who: r-0d5eae17, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the fee account (also the admin) 0xea4207892fd379dc4545e60c1eae381630bee344 is credited
    337,959,275,879,482 wei = 0.000338 ETH, 1.08% of the 0.031248 ETH held (~$0.61 of $56), and tradeBalances credits
    fees to it (line 127); the holdings are mixed, not users'' alone, so the card should say mixed or state the
    fee account''s share.; action: a maker cannot fill its own order; trade fills it from msg.sender, the taker
    (lines 111-119, 125-129), so say ''have their orders filled'' or ''finish tradin (the card was edited after
    this answer)'
- who: reader-181, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GaintDex exchange with per-user balances: deposit credits msg.sender, withdraw and withdrawToken
    release msg.sender''s own balance directly. trade recovers the maker from the signature with ecrecover and requires
    it to equal the named user; the taker sends trade and tradeBalances moves the maker''s tokenGive balance to
    the taker. PQ-21 INFORMATIONAL migration notice, unfixed: no-vouch: the taker sends, so a maker whose account
    takes real code cannot vouch and its signed orders stop filling. Contract holds 56 USD (0.031248 ETH) at the
    block: mixed, users'' balances plus 0.000338 ETH credited to feeAccount (also admin) from fees. Corrections
    after refuter r-0d5eae17: whose changed from users to mixed with fee-account and fee-balance checks; action
    reworded to have orders filled or withdraw balances; ruled_out adds that an EIP-7702 delegation still recovers;
    and after the lead''s ruling (#3673) unfixed changed from third-party to no-vouch, as the signer loses and only
    the taker sends trade. Draft written by the reader session.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: trade requires ecrecover == user; withdraw releases the caller's own balance directly; the taker sends trade, so a maker with real code cannot vouch (unfixed no-vouch)."
  claims: "ba397000fefbddc60d61b398c0eb36ee69f055c10c23ef7f7879048bf906d227"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the taker sends trade and loses the fill when the maker's signature fails, so it calls the maker's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. Anyone may take an order; the taker sends trade and loses the fill if the maker's signature fails, so it can call the maker's wallet first: covered."
  claims: "65e5377dfc5835603bd2712585cafb50a5d3c383102082535bcf8fa106587556"
related: []
---

## What happens

Makers sign orders that a taker fills through trade, which requires the recovered address to equal the named user. The taker sends it and loses the fill if that check fails, so it can call the maker's wallet first, which vouches. withdraw releases a maker's balance by its own call.

## Evidence

- [trade](https://etherscan.io/address/0x0d5eae179709e92b3bff65731158e8291c49eafb#code) recovers the signer with ecrecover and requires it to equal the order's user.
- [withdraw](https://etherscan.io/address/0x0d5eae179709e92b3bff65731158e8291c49eafb#code) pays the caller its own stored balance without a signature.
- [deposit](https://etherscan.io/address/0x0d5eae179709e92b3bff65731158e8291c49eafb#code) credits the sender's own balance; the contract holds 0.03 ETH at the block.

## Reviewer notes

### Mechanism

GaintDex keeps each user's balance in tokens[token][user]: deposit and depositToken credit msg.sender, and withdraw and withdrawToken pay msg.sender its own stored balance without a signature. trade builds the order hash from the arguments and requires ecrecover(eth-signed hash) == user, the maker named in the call; tradeBalances then moves the maker's tokenGive balance to msg.sender and the taker's tokenGet balance to the maker. The taker sends trade and loses the fill when the maker's signature fails, so it can call the maker's wallet first, whose code vouches. The contract holds 0.031 ETH at the block: users' balances plus 0.000338 ETH credited to feeAccount (also admin) from fees; the admin setters change only the admin, fee account and fee rates.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: trade calls ecrecover directly and has no contract-signature check.
- Ruled out: A direct path to fill an order without the maker's signature: trade needs the signature, and no other function fills orders.
- Ruled out: Maker funds locked: withdraw and withdrawToken release msg.sender's own balance without a signature.
- Ruled out: Admin sweep: the admin functions only change admin, feeAccount, feeMake and feeTake; none moves user balances.
- Ruled out: An EIP-7702 delegation still recovers under EIP-8151; only an account with real code stops the signature.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5000: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/: the taker sends trade and loses the fill when the maker's signature fails, so it calls the maker's wallet first.
