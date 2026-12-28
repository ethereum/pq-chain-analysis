---
id: p1inverseorders-1d3cccee-signed-order-ecdsa-only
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
  address: "0x1d3ccceee6d9f9c3b79ed5fadd98e32b5d48b22e"
  name: "P1InverseOrders"
  project: dydx
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1d3ccceee6d9f9c3b79ed5fadd98e32b5d48b22e#code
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
  source: '0x1d3ccceee6d9f9c3b79ed5fadd98e32b5d48b22e'
  file: P1InverseOrders.sol
  line: 1124
  has: 'tradeData.order.maker == TypedSignature.recover(orderHash, tradeData.signature),'
  says: an open order is filled only if the maker named in it signed its hash
  for:
  - what
  - evidence-1
- id: ecrecover
  source: '0x1d3ccceee6d9f9c3b79ed5fadd98e32b5d48b22e'
  file: P1InverseOrders.sol
  line: 366
  has: 'return ecrecover('
  says: TypedSignature.recover is ecrecover
  for:
  - what
  - evidence-1
- id: no-1271
  bytecode: '0x1d3ccceee6d9f9c3b79ed5fadd98e32b5d48b22e'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector, so the signature is ECDSA only
  for:
  - what
  - evidence-1
- id: only-perpetual
  source: '0x1d3ccceee6d9f9c3b79ed5fadd98e32b5d48b22e'
  file: P1InverseOrders.sol
  line: 971
  has: 'msg.sender == perpetual,'
  says: trade() runs only when the perpetual calls it
  for:
  - what
  - notes
- id: perpetual
  call: '0x1d3ccceee6d9f9c3b79ed5fadd98e32b5d48b22e'
  fn: _PERPETUAL_V1_()(address)
  is: '0x09403fd14510f8196f7879ef514827cd76960b5d'
  says: the perpetual this contract serves is the WETH-PUSD PerpetualProxy 09403fd1
  for:
  - what
  - notes
- id: project
  ref: https://github.com/dydxprotocol/perpetual/blob/87f22632d94de6f7b479d5166acf52bc64afba60/migrations/deployed.json
  says: dYdX's deployment file lists this order contract and its WETH-PUSD perpetual on network 1
  for:
  - project
- id: operator
  call: '0x09403fd14510f8196f7879ef514827cd76960b5d'
  fn: getIsGlobalOperator(address)(bool)
  args:
  - '0x1d3ccceee6d9f9c3b79ed5fadd98e32b5d48b22e'
  is: true
  says: the perpetual still lists this contract as a global operator
  for:
  - action
  - notes
- id: final-settlement
  call: '0x09403fd14510f8196f7879ef514827cd76960b5d'
  fn: getFinalSettlementEnabled()(bool)
  is: true
  says: the perpetual is in final settlement at the block
  for:
  - what
  - evidence-2
  - justification
- id: implementation
  storage: '0x09403fd14510f8196f7879ef514827cd76960b5d'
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
  storage: '0x09403fd14510f8196f7879ef514827cd76960b5d'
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
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x09403fd14510f8196f7879ef514827cd76960b5d'
  is: 159667193032952139305
  says: the perpetual holds 159.667193032952139305 WETH
  for:
  - notes
- id: trade-refused
  call: "0x09403fd14510f8196f7879ef514827cd76960b5d"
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
  claims: "41440e1dfd4b9f61efde64e8b2f73481c0d4f61db3a202c1e4fdda257ea8291a"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Final settlement refuses every trade, only the 2-signature admin can upgrade the perpetual, and users withdraw by their own call."
  claims: "4acdbc213a1fde4b70b9eb8125b3d9b5483fad8deaad24c01ffd6a7fdd8c5410"
related:
- p1orders-3ea6f88e-signed-order-ecdsa-only
- p1orders-ac14b70a-signed-order-ecdsa-only
---

## What happens

This contract fills orders on dYdX's old ETH perpetual that a maker signed with ECDSA only; a forged maker signature would trade that maker's margin away. The perpetual is in final settlement, so every trade reverts and users withdraw without a signature: the path is dormant.

## Evidence

- The [order filler](https://etherscan.io/address/0x1d3ccceee6d9f9c3b79ed5fadd98e32b5d48b22e#code) accepts an open order only if `TypedSignature.recover` (ecrecover) returns its maker (line 1124); no ERC-1271.
- The [perpetual](https://etherscan.io/address/0xe883b3efdae637fc599b467478a23199778f2ccf#code)'s trade() reverts in final settlement (lines 1501, 2275), which is enabled at 0x09403fd1.

## Reviewer notes

### Mechanism

PerpetualV1.trade (line 2270) requires the trader to be a global operator (2293), then calls this contract's trade(), which accepts only the perpetual as caller (line 971), checks the taker's permission, and for an open order requires the order's maker to equal the ecrecover of its hash (line 1124; TypedSignature, line 366). A maker can instead approve an order on chain (approveOrder, line 1046). Expiry, fill amount, cancellation and the limit price against the oracle are the other guards. A forged order would move the maker's margin to the forger's account.

The WETH-PUSD perpetual 09403fd1 has final settlement enabled, so trade() reverts; the source sets the flag only to true. Users withdraw with withdrawFinalSettlement, which takes no signature. The path is dormant: only an upgrade by the proxy admin, the 2-confirmation multisig 0xba2906b1, could reopen it.

Rating: (1) at the block nothing can be taken through the check; reopened, one maker's margin per forged key; (2) the admin can drop this contract as an operator with one setting; (3) LOW.

### Checks

- Block 26,650,000: code 9,109 bytes, not a proxy; this contract holds nothing; the perpetual holds 159.667193032952139305 WETH for final-settlement withdrawals.
- The admin multisig is a PartiallyDelayedMultiSig (Sourcify) with three owners (getOwners); all three perpetuals share it and the implementation.
- Withdrawals in final settlement use the stored final price, not the oracle.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-17: filed for #3368; proposed LOW (dormant; one known operator).
- 2026-12-27: second reading: every check re-ran, a refused trade added, and the settlement flag read again at block 26,718,316, still set; confirmed.
- 2026-12-28: LOW kept under the closed-path ruling (#5908): final settlement refuses trades, only the proxy admin's multisig can upgrade the perpetual, and users withdraw by their own call. Reason line reworded.
