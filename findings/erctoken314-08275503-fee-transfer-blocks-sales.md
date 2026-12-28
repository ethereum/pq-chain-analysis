---
id: erctoken314-08275503-fee-transfer-blocks-sales
format: 2
title: "Holders can't sell if the fee wallet takes real code"
status: confirmed
severity: CRITICAL
justification: "Users lose their way out when the operator's wallet takes code; no setter or upgrade can change it."
category: migration-notice
pattern: PQ-41
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x0827550307d636c5d6229c1a0a922efb34000314"
  name: "ERCTOKEN314"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0827550307d636c5d6229c1a0a922efb34000314#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1686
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
  source: "0x0827550307d636c5d6229c1a0a922efb34000314"
  file: "ERCTOKEN314.sol"
  line: 245
  has: "payable(feeReceiver).transfer(feeValue);"
  says: "the fee goes out by a transfer, which passes 2,300 gas and reverts when it fails"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "percent"
  source: "0x0827550307d636c5d6229c1a0a922efb34000314"
  file: "ERCTOKEN314.sol"
  lines:
  - 244
  - 245
  has: "uint256 feeValue = ethAmount * sellFee / 10000;"
  says: "the fee is 450 of 10,000, 4.5% of the sale"
  for:
  - what
  - justification
- id: "buy-fee"
  source: "0x0827550307d636c5d6229c1a0a922efb34000314"
  file: "ERCTOKEN314.sol"
  line: 209
  has: "feeReceiver.transfer(feeValue);"
  says: "purchases pay the same wallet by transfer"
  for:
  - notes
- id: "lp"
  call: "0x0827550307d636c5d6229c1a0a922efb34000314"
  fn: "liquidityProvider()(address)"
  is: "0x9c6f4ddb50e67ad009fddee00d9f1544e886da88"
  says: "the liquidity provider is 0x9c6f4ddb at the block"
  for:
  - notes
  - whose
- id: "unlock"
  call: "0x0827550307d636c5d6229c1a0a922efb34000314"
  fn: "blockToUnlockLiquidity()(uint32)"
  is: 46308234
  says: "the liquidity provider's withdrawal unlocks at block 46,308,234"
  for:
  - notes
  - whose
- id: "remove"
  source: "0x0827550307d636c5d6229c1a0a922efb34000314"
  file: "ERCTOKEN314.sol"
  lines:
  - 162
  - 169
  has: "require(block.number > blockToUnlockLiquidity, 'Liquidity locked');"
  says: "the liquidity provider can take the balance only after the unlock block"
  for:
  - notes
  - whose
- id: "wallet"
  source: "0x0827550307d636c5d6229c1a0a922efb34000314"
  file: "ERCTOKEN314.sol"
  line: 51
  has: "feeReceiver = payable(0x00F639ea67d2D57e8a188E8f1CAac26289e5435d);"
  says: "the fee wallet is set in the constructor, and no function writes it"
  for:
  - what
  - justification
  - action
  - notes
- id: "wallet-now"
  call: "0x0827550307d636c5d6229c1a0a922efb34000314"
  fn: "feeReceiver()(address)"
  is: "0x00f639ea67d2d57e8a188e8f1caac26289e5435d"
  says: "the wallet that gets the fee at the block"
  for:
  - what
  - evidence-3
  - notes
- id: "no-setter"
  selector: "0x0827550307d636c5d6229c1a0a922efb34000314"
  fn: "setFeeReceiver(address)"
  absent: true
  says: "the code has no such setter; the whole source was read for others"
  for:
  - justification
  - what
- id: "no-owner"
  call: "0x0827550307d636c5d6229c1a0a922efb34000314"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "nobody owns the contract"
  for:
  - what
  - notes
- id: "sale-plain"
  call: "0x0827550307d636c5d6229c1a0a922efb34000314"
  data: "0xa9059cbb0000000000000000000000000827550307d636c5d6229c1a0a922efb3400031400000000000000000000000000000000000000000000674215f25f41614c9132"
  from: "0x80b08cc34ae8e75046270c2280061f2c35752912"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "a user's sale succeeds at the block"
  for:
  - what
  - evidence-2
  - justification
- id: "sale-coded"
  call: "0x0827550307d636c5d6229c1a0a922efb34000314"
  data: "0xa9059cbb0000000000000000000000000827550307d636c5d6229c1a0a922efb3400031400000000000000000000000000000000000000000000674215f25f41614c9132"
  from: "0x80b08cc34ae8e75046270c2280061f2c35752912"
  override: {"0x00f639ea67d2d57e8a188e8f1caac26289e5435d": {"code": "0x60005460005560006000f3"}}
  reverts: true
  says: "the same sale reverts once the wallet has code that needs more than 2,300 gas"
  for:
  - what
  - evidence-2
  - justification
- id: "last"
  tx: "0x057ba1b140c675ec6f7c311a253dd16c926237c61850d22c21f2d9de1255ac3b"
  to: "0x0827550307d636c5d6229c1a0a922efb34000314"
  ok: true
  says: "a real sale succeeded"
  for:
  - evidence-2
- id: "wallet-code"
  code: "0x00f639ea67d2d57e8a188e8f1caac26289e5435d"
  is: "empty"
  says: "the wallet has no code at the block"
  for:
  - evidence-3
  - notes
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x0827550307d636c5d6229c1a0a922efb34000314"]
  is: 1110925449017710312
  says: "the contract holds 1.11 ETH"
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
  note: "tools/verify_card.py, another model, from --prepare: sell sends 4.5% to feeReceiver by transfer (line 245); a sale succeeds with it plain and reverts with code; feeReceiver set once in constructor, owner is zero"
  claims: "bb781a4b42d97eeaeedbb5266af5991dece466079949e57c592cbca9ce157a8e"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "f4738d8854bb79abf0908f94fe03021e232b75dca4654d121a2b877942ecfd57"
related: []
---

## What happens

Sending this token to its own contract sells it for ETH and sends 4.5% to a fee wallet with a 2,300-gas transfer. If that wallet takes code that needs more gas, every sale reverts and holders can't sell here. No function names another wallet, and nobody owns the contract.

## Evidence

- [sell](https://etherscan.io/address/0x0827550307d636c5d6229c1a0a922efb34000314#code) sends the operator's fee with transfer, before the user is paid or credited.
- [A real sale](https://etherscan.io/tx/0x057ba1b140c675ec6f7c311a253dd16c926237c61850d22c21f2d9de1255ac3b) succeeded. One tried at the block succeeds too, and reverts once the wallet has code that needs more than 2,300 gas.
- [The contract](https://etherscan.io/address/0x0827550307d636c5d6229c1a0a922efb34000314) holds 1.11 ETH, and the operator wallet has no code today.

## Reviewer notes

### Mechanism

transfer to the contract itself calls sell (line 228), which sends sellFee (450 of 10,000) with payable(feeReceiver).transfer (line 245) before it pays the seller (line 246). A fee of 0 would not help: a transfer of 0 still calls the wallet, and the owner that could change the fee is the zero address. Purchases meet the same transfer (line 209). The liquidity provider can take the whole balance with removeLiquidity only after block 46,308,234.

At the block: 1.11 ETH; fee wallet 0x00f639ea67d2d57e8a188e8f1caac26289e5435d, without code. The ETH pays holders who sell; the liquidity provider can take what is left after block 46,308,234. The operator acts first here, so nothing fails until it moves the wallet to real code. A user who warms the wallet with an access list gets through when its receive then fits the stipend; code that refuses the transfer even warm stops everyone.

Rated CRITICAL (R3, the owner, 2026-12-25): users lose their way out and no setter or upgrade exists.

### Checks

- eth_getCode at block 26,690,000: 6,660 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,690,000: no answer
- Sourcify for 0x0827550307d636c5d6229c1a0a922efb34000314: verified, name ERCTOKEN314
- value at block 26,690,000: 1.11 ETH + 1 priced token = $1,686
- liquidityProvider() at block 26,690,000: 0x9c6f4ddb; blockToUnlockLiquidity(): 46,308,234; sellFee 450 of 10,000.
- Ruled out: a fixed gas amount that fails for everyone at activation: the sale succeeds while the wallet is plain.
- Ruled out: a fee the call can do without: it is a transfer, so its failure reverts the call.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #4338: filed as a candidate, from the contracts that showed the pattern when it was proposed.
- 2026-12-24: #4981: confirmed after reading the source and re-running the checks at block 26,690,000.
- 2026-12-25: re-rated INFORMATIONAL to CRITICAL (R3, the owner, 2026-12-25): users lose their way out when the operator's wallet takes code, and no update path exists.

