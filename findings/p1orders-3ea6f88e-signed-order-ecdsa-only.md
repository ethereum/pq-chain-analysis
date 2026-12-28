---
id: p1orders-3ea6f88e-signed-order-ecdsa-only
format: 2
title: Retired dYdX perpetual's order filler accepts ECDSA-only maker signatures
status: confirmed
severity: LOW
justification: "Final settlement blocks all trades; only the admin multisig can reopen them, by an upgrade, and users withdraw freely."
category: quantum-exposure
pattern: PQ-1
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x3ea6f88ec8f7b24bb3ad206fa80124210e8e28f3"
  name: "P1Orders"
  project: dydx
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3ea6f88ec8f7b24bb3ad206fa80124210e8e28f3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Remove this contract as a global operator of the perpetual, so that no upgrade can reopen ECDSA-only orders.
evidence_level: source
primitive: ecrecover
checks:
- id: recover
  source: '0x3ea6f88ec8f7b24bb3ad206fa80124210e8e28f3'
  file: P1Orders.sol
  line: 1037
  has: 'tradeData.order.maker == TypedSignature.recover(orderHash, tradeData.signature),'
  says: an open order is filled only if the maker named in it signed its hash
  for:
  - what
  - evidence-1
- id: ecrecover
  source: '0x3ea6f88ec8f7b24bb3ad206fa80124210e8e28f3'
  file: P1Orders.sol
  line: 338
  has: 'return ecrecover('
  says: TypedSignature.recover is ecrecover
  for:
  - what
  - evidence-1
- id: no-1271
  bytecode: '0x3ea6f88ec8f7b24bb3ad206fa80124210e8e28f3'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector, so the signature is ECDSA only
  for:
  - what
  - evidence-1
- id: only-perpetual
  source: '0x3ea6f88ec8f7b24bb3ad206fa80124210e8e28f3'
  file: P1Orders.sol
  line: 892
  has: 'msg.sender == perpetual,'
  says: trade() runs only when the perpetual calls it
  for:
  - what
  - notes
- id: perpetual
  call: '0x3ea6f88ec8f7b24bb3ad206fa80124210e8e28f3'
  fn: _PERPETUAL_V1_()(address)
  is: '0x07abe965500a49370d331ecd613c7ac47dd6e547'
  says: the perpetual this contract serves is the PBTC-USDC PerpetualProxy 07abe965
  for:
  - what
  - notes
- id: project
  ref: https://github.com/dydxprotocol/perpetual/blob/87f22632d94de6f7b479d5166acf52bc64afba60/migrations/deployed.json
  says: dYdX's deployment file lists this order contract and its PBTC-USDC perpetual on network 1
  for:
  - project
- id: operator
  call: '0x07abe965500a49370d331ecd613c7ac47dd6e547'
  fn: getIsGlobalOperator(address)(bool)
  args:
  - '0x3ea6f88ec8f7b24bb3ad206fa80124210e8e28f3'
  is: true
  says: the perpetual still lists this contract as a global operator
  for:
  - action
  - notes
- id: final-settlement
  call: '0x07abe965500a49370d331ecd613c7ac47dd6e547'
  fn: getFinalSettlementEnabled()(bool)
  is: true
  says: the perpetual is in final settlement at the block
  for:
  - what
  - evidence-2
  - justification
- id: implementation
  storage: '0x07abe965500a49370d331ecd613c7ac47dd6e547'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000e883b3efdae637fc599b467478a23199778f2ccf'
  says: the perpetual proxy runs PerpetualV1 0xe883b3ef
  for:
  - evidence-2
  - notes
- id: trade-guard
  source: '0xe883b3efdae637fc599b467478a23199778f2ccf'
  file: PerpetualV1.sol
  line: 2275
  has: 'noFinalSettlement'
  says: the perpetual's trade() carries the noFinalSettlement modifier
  for:
  - what
  - evidence-2
  - justification
- id: guard-body
  source: '0xe883b3efdae637fc599b467478a23199778f2ccf'
  file: PerpetualV1.sol
  line: 1501
  has: '!_FINAL_SETTLEMENT_ENABLED_,'
  says: noFinalSettlement reverts once final settlement is enabled
  for:
  - evidence-2
  - justification
- id: one-way
  source: '0xe883b3efdae637fc599b467478a23199778f2ccf'
  file: PerpetualV1.sol
  line: 1738
  has: '_FINAL_SETTLEMENT_ENABLED_ = true;'
  says: enableFinalSettlement sets the flag; this is the only assignment of it in the source
  for:
  - justification
  - notes
- id: withdraw
  source: '0xe883b3efdae637fc599b467478a23199778f2ccf'
  file: PerpetualV1.sol
  line: 1525
  has: 'function withdrawFinalSettlement()'
  says: in final settlement each account withdraws its value by its own call, with no signature
  for: [what, justification, notes]
- id: setter
  source: '0xe883b3efdae637fc599b467478a23199778f2ccf'
  file: PerpetualV1.sol
  line: 1636
  has: 'onlyAdmin'
  says: setGlobalOperator (from line 1631) is limited to the proxy admin
  for:
  - action
- id: admin
  storage: '0x07abe965500a49370d331ecd613c7ac47dd6e547'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000ba2906b18b069b40c6d2cafd392e76ad479b1b53'
  says: the perpetual's admin, which can upgrade it and set operators, is the multisig 0xba2906b1
  for:
  - justification
  - action
  - notes
- id: admin-required
  call: '0xba2906b18b069b40c6d2cafd392e76ad479b1b53'
  fn: required()(uint256)
  is: 2
  says: the admin multisig needs two owner confirmations
  for:
  - notes
- id: holdings
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x07abe965500a49370d331ecd613c7ac47dd6e547'
  is: 117982298017
  says: the perpetual holds 117,982.298017 USDC
  for:
  - notes
- id: trade-refused
  call: "0x07abe965500a49370d331ecd613c7ac47dd6e547"
  fn: trade(address[],(uint256,uint256,address,bytes)[])()
  args: [[], []]
  from: "0x1111111111111111111111111111111111111111"
  reverts_with: "Not permitted during final settlement"
  says: "a trade is refused at the block"
  for: [what, evidence-2, justification]
sources:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: An open order counts by ecrecover alone, but the perpetual is in final settlement: trade() reverts at the block and only an upgrade reopens it. LOW. Every check re-ran."
  claims: "cba499331b31f3955b23c450335e61fa483d7bf923aa877de04307bc322d9ee5"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Final settlement refuses every trade, only the 2-signature admin can upgrade the perpetual, and users withdraw by their own call."
  claims: "011d157b14333e62c74c84ec25de8416e1b51862baad5b8d069afe7e04696613"
related:
- p1orders-ac14b70a-signed-order-ecdsa-only
- p1inverseorders-1d3cccee-signed-order-ecdsa-only
---

## What happens

This contract fills orders on dYdX's old BTC perpetual that a maker signed with ECDSA only; a forged maker signature would trade that maker's margin away. The perpetual is in final settlement, so every trade reverts and users withdraw without a signature: the path is dormant.

## Evidence

- The [order filler](https://etherscan.io/address/0x3ea6f88ec8f7b24bb3ad206fa80124210e8e28f3#code) accepts an open order only if `TypedSignature.recover` (ecrecover) returns its maker (line 1037); no ERC-1271.
- The [perpetual](https://etherscan.io/address/0xe883b3efdae637fc599b467478a23199778f2ccf#code)'s trade() reverts in final settlement (lines 1501, 2275), which is enabled at 0x07abe965.

## Reviewer notes

### Mechanism

PerpetualV1.trade (line 2270) requires the trader to be a global operator (2293), then calls this contract's trade(), which accepts only the perpetual as caller (line 892), checks the taker's permission, and for an open order requires the order's maker to equal the ecrecover of its hash (line 1037; TypedSignature, line 338). A maker can instead approve an order on chain (approveOrder, line 959). Expiry, fill amount, cancellation and the limit price against the oracle are the other guards. A forged order would move the maker's margin to the forger's account.

The PBTC-USDC perpetual 07abe965 has final settlement enabled, so trade() reverts; the source sets the flag only to true. Users withdraw with withdrawFinalSettlement, which takes no signature. The path is dormant: only an upgrade by the proxy admin, the 2-confirmation multisig 0xba2906b1, could reopen it.

Rating: (1) at the block nothing can be taken through the check; reopened, one maker's margin per forged key; (2) the admin can drop this contract as an operator with one setting; (3) LOW.

### Checks

- Block 26,650,000: code 9,078 bytes, not a proxy; this contract holds nothing; the perpetual holds 117,982.298017 USDC for final-settlement withdrawals.
- The admin multisig is a PartiallyDelayedMultiSig (Sourcify) with three owners (getOwners); all three perpetuals share it and the implementation.
- Withdrawals in final settlement use the stored final price, not the oracle.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-17: filed for #3368; proposed LOW (dormant; one known operator).
- 2026-12-27: second reading: every check re-ran, a refused trade added, and the settlement flag read again at block 26,718,316, still set; confirmed.
- 2026-12-28: LOW kept under the closed-path ruling (#5908): final settlement refuses trades, only the proxy admin's multisig can upgrade the perpetual, and users withdraw by their own call. Reason line reworded.
