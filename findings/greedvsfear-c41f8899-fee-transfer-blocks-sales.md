---
id: greedvsfear-c41f8899-fee-transfer-blocks-sales
format: 2
title: "Holders can't sell if the operator's fee wallet takes real code"
status: confirmed
severity: CRITICAL
justification: "Users lose their way out when the operator's wallet takes code; no setter or upgrade can change it."
category: migration-notice
pattern: PQ-41
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xc41f889947be4c71bf97d383ec15f83d8cceec75"
  name: "GreedVSFear"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc41f889947be4c71bf97d383ec15f83d8cceec75#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin:
value:
  usd: 3353
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep the fee wallet free of real code, or give it only code that accepts a 2,300-gas transfer when cold."
evidence_level: source
checks:
- id: "fee"
  source: "0xc41f889947be4c71bf97d383ec15f83d8cceec75"
  file: "GreedVSFear.sol"
  line: 309
  has: "devGreed.transfer(_greedyFee);"
  says: "the fee goes out by a transfer, which passes 2,300 gas and reverts when it fails"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "percent"
  source: "0xc41f889947be4c71bf97d383ec15f83d8cceec75"
  file: "GreedVSFear.sol"
  line: 127
  has: "uint8 constant internal greedFee_ = 5;"
  says: "the developer's fee is 5% of the sale"
  for:
  - what
  - justification
- id: "jackpot"
  call: "0xc41f889947be4c71bf97d383ec15f83d8cceec75"
  fn: "releaseJackpot()(uint256)"
  is: 475693718201618502
  says: "the contract still owes its jackpot address 0.4757 ETH"
  for:
  - notes
  - whose
- id: "jackpot-addr"
  call: "0xc41f889947be4c71bf97d383ec15f83d8cceec75"
  fn: "jackpotAddress()(address)"
  is: "0xfeb461a778be56aee6f8138d1dda8fcc768e5800"
  says: "the jackpot address is fixed in the code"
  for:
  - notes
  - whose
- id: "jackpot-code"
  code: "0xfeb461a778be56aee6f8138d1dda8fcc768e5800"
  is: "empty"
  says: "the jackpot address has no code at the block"
  for:
  - notes
- id: "withdraw"
  source: "0xc41f889947be4c71bf97d383ec15f83d8cceec75"
  file: "GreedVSFear.sol"
  line: 284
  has: "_customerAddress.transfer(_dividends);"
  says: "withdraw pays credited dividends without the fee"
  for:
  - notes
- id: "transfer"
  source: "0xc41f889947be4c71bf97d383ec15f83d8cceec75"
  file: "GreedVSFear.sol"
  line: 353
  has: "tokenBalanceLedger_[_toAddress] = SafeMath.add(tokenBalanceLedger_[_toAddress], _amountOfTokens);"
  says: "transfer moves tokens to another holder"
  for:
  - notes
- id: "wallet"
  source: "0xc41f889947be4c71bf97d383ec15f83d8cceec75"
  file: "GreedVSFear.sol"
  line: 132
  has: "address constant public devGreed"
  says: "the fee wallet is a constant"
  for:
  - what
  - justification
  - action
  - notes
- id: "wallet-now"
  call: "0xc41f889947be4c71bf97d383ec15f83d8cceec75"
  fn: "devGreed()(address)"
  is: "0x90f1a46816d26db43397729f50c6622e795f9957"
  says: "the wallet that gets the fee at the block"
  for:
  - what
  - evidence-3
  - notes
- id: "sale-plain"
  call: "0xc41f889947be4c71bf97d383ec15f83d8cceec75"
  data: "0xe4849b32000000000000000000000000000000000000000000000044490dd88deff06707"
  from: "0x9427ba5b9686b1190f192887dad0f1a7b5d5e4ff"
  is: "0x"
  says: "a user's sale succeeds at the block"
  for:
  - what
  - evidence-2
  - justification
- id: "sale-coded"
  call: "0xc41f889947be4c71bf97d383ec15f83d8cceec75"
  data: "0xe4849b32000000000000000000000000000000000000000000000044490dd88deff06707"
  from: "0x9427ba5b9686b1190f192887dad0f1a7b5d5e4ff"
  override: {"0x90f1a46816d26db43397729f50c6622e795f9957": {"code": "0x60005460005560006000f3"}}
  reverts: true
  says: "the same sale reverts once the wallet has code that needs more than 2,300 gas"
  for:
  - what
  - evidence-2
  - justification
- id: "last"
  tx: "0x0e8af2a1c715b397cfefaad490b33fabff3225d9bfe6bef070c326ecdb953e26"
  to: "0xc41f889947be4c71bf97d383ec15f83d8cceec75"
  ok: true
  says: "a real sale succeeded"
  for:
  - evidence-2
- id: "wallet-code"
  code: "0x90f1a46816d26db43397729f50c6622e795f9957"
  is: "empty"
  says: "the wallet has no code at the block"
  for:
  - evidence-3
  - notes
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xc41f889947be4c71bf97d383ec15f83d8cceec75"]
  is: 2209716107792777253
  says: "the contract holds 2.21 ETH"
  for:
  - evidence-3
  - whose
  - notes
- id: impl-slot
  storage: '0xc41f889947be4c71bf97d383ec15f83d8cceec75'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: admin-slot
  storage: '0xc41f889947be4c71bf97d383ec15f83d8cceec75'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: beacon-slot
  storage: '0xc41f889947be4c71bf97d383ec15f83d8cceec75'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 beacon slot is empty
  for:
  - upgradeable
- id: no-upgrade
  selector: '0xc41f889947be4c71bf97d383ec15f83d8cceec75'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall selector
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0xc41f889947be4c71bf97d383ec15f83d8cceec75'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo selector
  for:
  - upgradeable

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
  note: "tools/verify_card.py, another model, from --prepare: sell sends 5% to devGreed by transfer (line 309); a sale succeeds with it plain and reverts with code; devGreed is constant, no function names another wallet"
  claims: "72f3e43dc1460d9076864abd4a2e57d2516e18e8270a554f8adbb2845c502c3e"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "b81d3a160abeb11d52b88437f40c0d039daa1c6f78b067d51682c828d5f51bad"
related: []
---

## What happens

Selling this token back to the contract also sends 5% of the sale to one fixed operator wallet with a 2,300-gas transfer. If that wallet takes code that needs more gas, every sale reverts and holders can't turn their tokens back into ETH. No function names another wallet.

## Evidence

- [sell](https://etherscan.io/address/0xc41f889947be4c71bf97d383ec15f83d8cceec75#code) sends the operator's fee with transfer, before the user is paid or credited.
- [A real sale](https://etherscan.io/tx/0x0e8af2a1c715b397cfefaad490b33fabff3225d9bfe6bef070c326ecdb953e26) succeeded. One tried at the block succeeds too, and reverts once the wallet has code that needs more than 2,300 gas.
- [The contract](https://etherscan.io/address/0xc41f889947be4c71bf97d383ec15f83d8cceec75) holds 2.21 ETH, and the operator wallet has no code today.

## Reviewer notes

### Mechanism

sell (line 293) computes a 5% fee and sends it with devGreed.transfer (line 309) before it burns the tokens and credits the seller. exit calls sell first. Dividends already credited still come out through withdraw, which pays no fee, but the value of the tokens themselves comes out only through sell. transfer moves tokens to another holder, who meets the same wall.

At the block: 2.21 ETH; fee wallet 0x90f1a46816d26db43397729f50c6622e795f9957, without code. The ETH backs the holders' tokens and dividends; about 0.48 ETH of it is a jackpot share the contract still owes its jackpot address. The operator acts first here, so nothing fails until it moves the wallet to real code. A user who warms the wallet with an access list gets through when its receive then fits the stipend; code that refuses the transfer even warm stops everyone.

Rated CRITICAL (R3, the owner, 2026-12-25): users lose their way out and no setter or upgrade exists.

### Checks

- eth_getCode at block 26,690,000: 7,304 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,690,000: no answer
- Sourcify for 0xc41f889947be4c71bf97d383ec15f83d8cceec75: verified, name GreedVSFear
- value at block 26,690,000: 2.21 ETH + 1 priced token = $3,353
- releaseJackpot() at block 26,690,000: 0.4757 ETH; jackpotAddress() 0xfeb461a7, no code; greedFee_ 5%.
- Ruled out: a fixed gas amount that fails for everyone at activation: the sale succeeds while the wallet is plain.
- Ruled out: a fee the call can do without: it is a transfer, so its failure reverts the call.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #4338: filed as a candidate, from the contracts that showed the pattern when it was proposed.
- 2026-12-24: #4981: confirmed after reading the source and re-running the checks at block 26,690,000.
- 2026-12-25: re-rated INFORMATIONAL to CRITICAL (R3, the owner, 2026-12-25): users lose their way out when the operator's wallet takes code, and no update path exists.

