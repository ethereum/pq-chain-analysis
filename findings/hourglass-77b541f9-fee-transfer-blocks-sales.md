---
id: hourglass-77b541f9-fee-transfer-blocks-sales
format: 2
title: "Holders can't sell if the administrator's fee wallet takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Users lose their way out when the operator's wallet takes code; the administrator can name another."
category: migration-notice
pattern: PQ-41
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x77b541f90ecfa09f854209eefeca24c295050e2e"
  name: "Hourglass"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x77b541f90ecfa09f854209eefeca24c295050e2e#code
  proxy_of:
  copies: 2
  family: "0x4d19aa6ac72fe4e4d1595529a85ed7f17b73a4b2a63fc488a676d86e1c06f544"
  upgradeable: "no"
  admin:
value:
  usd: 4262
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Call changeAdmin with an account that stays plain before the administrator's wallet takes real code."
evidence_level: source
checks:
- id: "fee"
  source: "0x77b541f90ecfa09f854209eefeca24c295050e2e"
  file: "Hourglass.sol"
  line: 228
  has: "admin_.transfer(_adminFees);"
  says: "the fee goes out by a transfer, which passes 2,300 gas and reverts when it fails"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "percent"
  source: "0x77b541f90ecfa09f854209eefeca24c295050e2e"
  file: "Hourglass.sol"
  lines:
  - 218
  - 220
  has: "uint256 _adminFees = SafeMath.div(SafeMath.mul(_dividends,3),100);"
  says: "the admin's fee is 3% of the 10% dividend, 0.3% of the sale"
  for:
  - what
  - justification
- id: "admin-gate"
  source: "0x77b541f90ecfa09f854209eefeca24c295050e2e"
  file: "Hourglass.sol"
  line: 31
  has: "require(admin_ == _customerAddress);"
  says: "only the present administrator can call changeAdmin"
  for:
  - what
  - notes
- id: "withdraw"
  source: "0x77b541f90ecfa09f854209eefeca24c295050e2e"
  file: "Hourglass.sol"
  line: 199
  has: "_customerAddress.transfer(_dividends);"
  says: "withdraw pays credited dividends without the fee"
  for:
  - notes
- id: "copy-code"
  code: "0x622277d4dcc7b9b01f35e029557d0b4c1eb936fe"
  is: "contract"
  bytes: 11305
  says: "the one other address with this code runs the same code"
  for:
  - notes
- id: "copy-balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x622277d4dcc7b9b01f35e029557d0b4c1eb936fe"]
  is: 0
  says: "that copy holds no ETH at the block"
  for:
  - notes
- id: "copy-supply"
  call: "0x622277d4dcc7b9b01f35e029557d0b4c1eb936fe"
  fn: "totalSupply()(uint256)"
  is: 0
  says: "that copy has no tokens in issue at the block"
  for:
  - notes
- id: "wallet"
  source: "0x77b541f90ecfa09f854209eefeca24c295050e2e"
  file: "Hourglass.sol"
  line: 304
  has: "admin_ = _newAdmin;"
  says: "changeAdmin writes the wallet"
  for:
  - what
  - justification
  - action
  - notes
- id: "wallet-now"
  storage: "0x77b541f90ecfa09f854209eefeca24c295050e2e"
  slot: "0x3"
  is: "0x7077b53978d570a1ca3b9d3f54741813c6d30600"
  says: "the wallet that gets the fee at the block"
  for:
  - what
  - evidence-3
  - notes
- id: "sale-plain"
  call: "0x77b541f90ecfa09f854209eefeca24c295050e2e"
  data: "0xe4849b320000000000000000000000000000000000000000000002a464571376540df256"
  from: "0xb373f6ee4cefefd085dbc0cbab12c682c676e63b"
  is: "0x"
  says: "a user's sale succeeds at the block"
  for:
  - what
  - evidence-2
  - justification
- id: "sale-coded"
  call: "0x77b541f90ecfa09f854209eefeca24c295050e2e"
  data: "0xe4849b320000000000000000000000000000000000000000000002a464571376540df256"
  from: "0xb373f6ee4cefefd085dbc0cbab12c682c676e63b"
  override: {"0x7077b53978d570a1ca3b9d3f54741813c6d30600": {"code": "0x60005460005560006000f3"}}
  reverts: true
  says: "the same sale reverts once the wallet has code that needs more than 2,300 gas"
  for:
  - what
  - evidence-2
  - justification
- id: "last"
  tx: "0x1380c1c43218d520c8944ab3d7db64000d3b8d3bb92ad2a2a64f5435825cf54f"
  to: "0x77b541f90ecfa09f854209eefeca24c295050e2e"
  ok: true
  says: "a real sale succeeded"
  for:
  - evidence-2
- id: "wallet-code"
  code: "0x7077b53978d570a1ca3b9d3f54741813c6d30600"
  is: "empty"
  says: "the wallet has no code at the block"
  for:
  - evidence-3
  - notes
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x77b541f90ecfa09f854209eefeca24c295050e2e"]
  is: 2808694806433822005
  says: "the contract holds 2.81 ETH"
  for:
  - evidence-3
  - whose
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a5c3-0b2d-7505-9b5f-022c5dd17d81, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sell sends 0.3% to admin_ by transfer (line 228); a sale succeeds with it plain and reverts with code; changeAdmin lets the present admin name another wallet"
  claims: "4fbc7daf32814fd86230e021c06a0c5b83c86cb5965074154b6296b15ee90acc"
related: []
---

## What happens

Selling this token back to the contract also sends 0.3% of the sale to the administrator's wallet with a 2,300-gas transfer. If that wallet takes code that needs more gas, every sale reverts until the administrator names another wallet. Only that wallet can do so.

## Evidence

- [sell](https://etherscan.io/address/0x77b541f90ecfa09f854209eefeca24c295050e2e#code) sends the operator's fee with transfer, before the user is paid or credited.
- [A real sale](https://etherscan.io/tx/0x1380c1c43218d520c8944ab3d7db64000d3b8d3bb92ad2a2a64f5435825cf54f) succeeded. One tried at the block succeeds too, and reverts once the wallet has code that needs more than 2,300 gas.
- [The contract](https://etherscan.io/address/0x77b541f90ecfa09f854209eefeca24c295050e2e) holds 2.81 ETH, and the operator wallet has no code today.

## Reviewer notes

### Mechanism

sell (line 208) sends 3% of the 10% fee with admin_.transfer (line 228) before it credits the seller. exit calls sell first. Dividends already credited still come out through withdraw, without a fee. changeAdmin (line 299) names another wallet; it takes a call from the present one (onlyAdministrator, line 29), which a migrated wallet can still make. The wallet stands in storage slot 3.

At the block: 2.81 ETH; fee wallet 0x7077b53978d570a1ca3b9d3f54741813c6d30600, without code. The ETH backs the holders' tokens and dividends. The operator acts first here, so nothing fails until it moves the wallet to real code. A user who warms the wallet with an access list gets through when its receive then fits the stipend; code that refuses the transfer even warm stops everyone.

### Checks

- eth_getCode at block 26,690,000: 11,305 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify for 0x77b541f90ecfa09f854209eefeca24c295050e2e: verified, name Hourglass
- value at block 26,690,000: 2.81 ETH + 1 priced token = $4,262
- Copies: Xatu canonical_execution_contracts on init_code_hash at the block names 0x622277d4 only: 11,305 bytes, 0 ETH, totalSupply 0.
- Ruled out: a fixed gas amount that fails for everyone at activation: the sale succeeds while the wallet is plain.
- Ruled out: a fee the call can do without: it is a transfer, so its failure reverts the call.
- Ruled out: the one other address with this code, 0x622277d4: it holds no ETH and has no tokens in issue.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #4338: filed as a candidate, from the contracts that showed the pattern when it was proposed.
- 2026-12-24: #4981: confirmed after reading the source and re-running the checks at block 26,690,000.
