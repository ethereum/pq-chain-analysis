---
id: exchange-a36972e3-signed-shortcut-lost
format: 2
title: Exchange wallets lose signed withdrawals and trading if accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a wallet moves to real code; it can still exit, but its ETH leaves only by a 2,300-gas
  send.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 9
impact: funds-locked
action: Have wallets call exitWallet and withdrawExit for each asset, ETH (asset 0x0) included, before their accounts
  take real code.
evidence_level: source
checks:
- id: recover
  source: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  file: Signatures.sol
  lines:
  - 15
  - 22
  has: ECDSA.recover(ECDSA.toEthSignedMessageHash(hash), signature) == signer;
  says: a signature counts only if ECDSA recovers the named wallet
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  source: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  file: ECDSA.sol
  line: 64
  has: address signer = ecrecover(hash, v, r, s);
  says: recover calls ecrecover directly, with no code check
  for:
  - evidence-1
  - what
- id: wsig
  source: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  file: Exchange.sol
  lines:
  - 1029
  - 1035
  has: withdrawal.walletAddress
  says: a withdrawal must be signed by the wallet it pays
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the Exchange's code
  for:
  - what
- id: wexit-pays
  source: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  file: Exchange.sol
  lines:
  - 647
  - 651
  has: ICustodian(_custodian).withdraw(
  says: withdrawExit has the Custodian pay the caller
  for:
  - action
  - justification
  - what
- id: eth-asset
  source: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  file: AssetRegistry.sol
  lines:
  - 97
  - 98
  has: return getEthAsset();
  says: asset address 0 is ETH, so withdrawExit(0x0) pays ETH
  for:
  - action
  - justification
  - what
- id: send-src
  source: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  file: AssetTransfers.sol
  lines:
  - 51
  - 55
  has: walletOrContract.send(quantityInAssetUnits)
  says: the family's payout library pays ETH by send (2,300 gas)
  for:
  - action
  - justification
  - what
- id: cust-send
  bytecode: '0xe5c405c5578d84c5231d3a9a29ef4374423fa0c2'
  has: 6108fc029083906000818181858888f1
  says: 'the Custodian''s payout CALL uses gas 2300*iszero(value): a send stipend'
  for:
  - action
  - justification
  - what
- id: cust-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe5c405c5578d84c5231d3a9a29ef4374423fa0c2'
  is: '300702292690000000000'
  says: the Custodian holds 300.7 ETH of wallets' balances
  for:
  - what
- id: no-direct-trade
  source: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  file: Exchange.sol
  lines:
  - 693
  - 697
  has: public override onlyDispatcher
  says: executeTrade, the only trade function, is dispatcher-only
  for:
  - what
- id: inval
  source: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  file: Exchange.sol
  line: 502
  has: function invalidateOrderNonce(uint128 nonce) external
  says: a wallet can void its signed orders by a direct call
  for:
  - notes
- id: admin-live
  nonce: '0x8af97264482b59c7aa11010907710dee6d8d8c6c'
  min: 1720
  says: 'the admin has sent transactions recently: a live key'
  for:
  - evidence-3
- id: osig
  source: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  file: Exchange.sol
  lines:
  - 992
  - 997
  has: order.walletAddress
  says: an order must be signed by the wallet that placed it
  for:
  - evidence-1
  - what
- id: only-disp
  source: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  file: Exchange.sol
  lines:
  - 1139
  - 1141
  has: require(msg.sender == _dispatcherWallet, 'Caller is not dispatcher');
  says: withdraw and executeTrade accept only the dispatcher as caller
  for:
  - what
- id: exit-src
  source: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  file: Exchange.sol
  lines:
  - 616
  - 622
  has: _walletExits[msg.sender] = WalletExit(
  says: exitWallet lets the calling wallet flag itself as exited
  for:
  - action
  - justification
  - what
- id: wexit-src
  source: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  file: Exchange.sol
  lines:
  - 633
  - 651
  has: ICustodian(_custodian).withdraw(
  says: withdrawExit pays an exited wallet's balance of an asset to the caller
  for:
  - evidence-2
- id: set-disp
  source: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  file: Exchange.sol
  lines:
  - 1118
  - 1125
  has: function setDispatcher(address newDispatcherWallet) external onlyAdmin {
  says: the admin can set a new dispatcher
  for:
  - evidence-3
- id: period
  storage: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  slot: '0xa'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the chain propagation period is 0: an exit is final at once'
  for:
  - action
  - what
- id: disp
  storage: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  slot: '0xb'
  is: '0x0000000000000000000000005ca1e490ec572e23a63bf5a6946f09ad677b439b'
  says: the dispatcher is 0x5ca1e490
  for:
  - evidence-3
- id: admin
  storage: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  slot: '0x0'
  is: '0x0000000000000000000000008af97264482b59c7aa11010907710dee6d8d8c6c'
  says: the admin is 0x8af97264
  for:
  - evidence-3
- id: admin-n-old
  nonce: '0x8af97264482b59c7aa11010907710dee6d8d8c6c'
  is: 1351
  at: 20000000
  says: the admin's count at block 20,000,000
  for:
  - evidence-3
- id: admin-n-now
  nonce: '0x8af97264482b59c7aa11010907710dee6d8d8c6c'
  is: 1720
  says: 'the admin has sent transactions since: a live key'
  for:
  - evidence-3
- id: disp-n-before
  nonce: '0x5ca1e490ec572e23a63bf5a6946f09ad677b439b'
  is: 36473
  at: 14001309
  says: the dispatcher's count before block 14,001,310
  for:
  - evidence-3
- id: disp-n-last
  nonce: '0x5ca1e490ec572e23a63bf5a6946f09ad677b439b'
  is: 36474
  at: 14001310
  says: its last transaction is in block 14,001,310 (2022-01-14)
  for:
  - evidence-3
- id: disp-n-now
  nonce: '0x5ca1e490ec572e23a63bf5a6946f09ad677b439b'
  is: 36474
  says: the dispatcher has sent nothing since
  for:
  - evidence-3
- id: custodian
  call: '0xe5c405c5578d84c5231d3a9a29ef4374423fa0c2'
  fn: loadExchange()(address)
  is: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  says: the Custodian still pays out for this Exchange
  for:
  - action
  - what
- id: exit-tx
  tx: '0x9f6af36f13455180e812c4f1ceceb15b86d9bbb79d71a51499356d0a9669c867'
  to: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  ok: true
  says: a wallet's withdrawExit call succeeded in block 26,332,689 (2026-11-03)
  for:
  - evidence-2
- id: exit-log
  logs: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  topic: '0x02e03f232c88c87047c5a9cfbad1213b842503fee6a002ec2eec9f5a64725bf4'
  from: 26332689
  to: 26332689
  count: 1
  says: WalletExitWithdrawn was logged in block 26,332,689
  for:
  - evidence-2
- id: last-wd-tx
  tx: '0x63250d8d8c7b3933c025e914e5472975d7465bab2e419cdf3bcb7511795bbb7d'
  to: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  ok: true
  says: a dispatcher withdrawal succeeded in block 13,710,800 (2021-11-29)
  for:
  - evidence-3
- id: last-wd-log
  logs: '0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2'
  topic: '0x6960a1f64ecf9da0d1d1bcbfa3dd27f8c1c60de69b13faa28127dafa36c111e4'
  from: 13710800
  to: 13710800
  count: 1
  says: Withdrawn was logged in block 13,710,800
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a36972e3-b, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: IDEX-style Exchange: signed withdrawals and orders recover the wallet''s ECDSA signature only;
    wallets can still exitWallet + withdrawExit directly (0-block wait), but the Custodian (300.7 ETH of users''
    balances) pays ETH by a 2,300-gas send and orders have no direct path; dispatcher idle since 2022, admin live.
    LOW -> INFORMATIONAL PQ-19, funds-locked. Redone with the refuter''s impact, wording and action fixes; the same
    refuter agreed.'
- who: "skylenet:T-01a28f1f-6d4d-70b1-a528-dfd5c5b54c1b, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the wallet sends exitWallet and withdrawExit itself (no signature), so its code runs first and warms it for the Custodian's 2,300-gas send; the dispatcher's signed withdrawal is vouched by the wallet when the dispatcher calls it first."
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the wallet sends exitWallet and withdrawExit itself (no signature), so its code runs first and warms it for the Custodian's 2,300-gas send"
  claims: "62ac2da5d0bc88e5662a50f950456b793eebff3639207551964f615b7439ac32"
related: []
---

## What happens

The Custodian holds users' balances; withdrawals and trades recover the wallet with ECDSA. A wallet with real code can no longer trade here; it can still call exitWallet and withdrawExit, but the Custodian pays ETH by a 2,300-gas send that code may refuse; an EIP-7702 delegation keeps working.

## Evidence

- [isSignatureValid](https://etherscan.io/address/0xa36972e347e538e6c7afb9f44fb10dda7bba9ba2#code) recovers with ECDSA and compares with the wallet named in the withdrawal or order; no account is asked.
- A wallet withdrew with [withdrawExit](https://etherscan.io/tx/0x9f6af36f13455180e812c4f1ceceb15b86d9bbb79d71a51499356d0a9669c867) on 2026-11-03, with no signature.
- The last signed withdrawal found ran on [2021-11-29](https://etherscan.io/tx/0x63250d8d8c7b3933c025e914e5472975d7465bab2e419cdf3bcb7511795bbb7d); the dispatcher is silent since 2022-01-14 and the admin can set a new one.

## Reviewer notes

### Mechanism

withdraw (Exchange.sol 545-607) and executeTrade (693-737) accept only the dispatcher (line 1140). withdraw checks the wallet's signature (1022-1039) and executeTrade both orders' (982-1004), each by Signatures.isSignatureValid (line 21): ECDSA.recover (ecrecover, ECDSA.sol 64) must equal the wallet named in the struct; no code check, no ERC-1271. exitWallet (616-625) lets a wallet flag itself exited; with the propagation period 0 (slot 10) it is final at once, and withdrawExit (633-661) pays the wallet's balance of an asset through the Custodian 0xe5c405c5578d84c5231d3a9a29ef4374423fa0c2 (300.7 ETH of users' balances; loadExchange() is this address). ETH (asset 0x0) is paid by send with the 2,300-gas stipend (AssetTransfers.sol 51-55; the Custodian's 2300*iszero(value) CALL) on both withdraw and withdrawExit, and no signature-free route moves a wallet's balance. A wallet used withdrawExit on 2026-11-03. The dispatcher 0x5ca1e490ec572e23a63bf5a6946f09ad677b439b sent its last transaction in block 14,001,310 (2022-01-14); the last Withdrawn found is block 13,710,800. The live admin 0x8af97264482b59c7aa11010907710dee6d8d8c6c can set a new dispatcher (1118-1128), so the signed paths are dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for wallets with code: isSignatureValid asks no account (Signatures.sol line 21).
- Ruled out: a path closed for good: the dispatcher is silent since 2022-01-14, but the admin is live (nonce 1,351 at block 20,000,000, 1,720 at the block) and setDispatcher can install a new one.
- Ruled out: a break with nobody migrating: the recovery gets no fixed gas (OpenZeppelin ECDSA.recover), and no replay is listed.
- Ruled out: trading: orders need the wallet's own signature and executeTrade is dispatcher-only, so a migrated wallet can no longer trade here; there is no direct trade path. The order path may need its own entry-by-own-signature row; this card covers the shared check.
- Ruled out: a signed order relied on later: a wallet can void its orders by invalidateOrderNonce or exitWallet without migrating (period 0), so this stays a notice.
- Ruled out: the money: users' balances sit in the Custodian 0xe5c405c5 (300.7 ETH), not at this address; what this address holds (dust ETH and 1INCH, about 2 USD) is left with whose unset.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.
