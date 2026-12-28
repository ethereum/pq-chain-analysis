---
id: cypherbank-629836d9-fee-transfer-blocks-sales
format: 2
title: "Depositors can't sell if the operator's fee wallet takes real code"
status: confirmed
severity: CRITICAL
justification: "Users lose their way out when the operator's wallet takes code; no setter or upgrade can change it."
category: migration-notice
pattern: PQ-41
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x629836d92e13a7728dcfb9fba40b2377e528dfb0"
  name: "CypherBank"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x629836d92e13a7728dcfb9fba40b2377e528dfb0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x849121aec664f6c08f2c91d305ed72c5bfcc913a"
value:
  usd: 3230
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Keep the fee wallet free of real code, or give it only code that accepts a 2,300-gas transfer when cold."
evidence_level: source
checks:
- id: "fee"
  source: "0x629836d92e13a7728dcfb9fba40b2377e528dfb0"
  file: "CypherBank.sol"
  line: 175
  has: "dev.transfer(_devexitindividual_final);"
  says: "the fee goes out by a transfer, which passes 2,300 gas and reverts when it fails"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "percent"
  source: "0x629836d92e13a7728dcfb9fba40b2377e528dfb0"
  file: "CypherBank.sol"
  lines:
  - 168
  - 169
  has: "_devexitindividual_final = SafeMath.div(_devexitindividual, 10);"
  says: "the operator's fee is a tenth of 25% of the sale, 2.5%"
  for:
  - what
  - justification
- id: "withdraw"
  source: "0x629836d92e13a7728dcfb9fba40b2377e528dfb0"
  file: "CypherBank.sol"
  line: 155
  has: "_customerAddress.transfer(_dividends);"
  says: "withdraw pays credited dividends without the fee"
  for:
  - notes
- id: "wallet"
  source: "0x629836d92e13a7728dcfb9fba40b2377e528dfb0"
  file: "CypherBank.sol"
  line: 94
  has: "address dev = 0xbD4DA497c4F4B035935adb72c65302e6b9b19fd7;"
  says: "the fee wallet is set at deployment, and no function writes it"
  for:
  - what
  - justification
  - action
  - notes
- id: "no-setter"
  selector: "0x629836d92e13a7728dcfb9fba40b2377e528dfb0"
  fn: "updateDev(address)"
  absent: true
  says: "the code has no such setter; the whole source was read for others"
  for:
  - justification
  - what
- id: "sale-plain"
  call: "0x629836d92e13a7728dcfb9fba40b2377e528dfb0"
  data: "0xe4849b320000000000000000000000000000000000000000000000671e964af93b4f26cb"
  from: "0x6ecf433345eeced3fe5b2bc84e53caf774c76808"
  is: "0x"
  says: "a user's sale succeeds at the block"
  for:
  - what
  - evidence-2
  - justification
- id: "sale-coded"
  call: "0x629836d92e13a7728dcfb9fba40b2377e528dfb0"
  data: "0xe4849b320000000000000000000000000000000000000000000000671e964af93b4f26cb"
  from: "0x6ecf433345eeced3fe5b2bc84e53caf774c76808"
  override: {"0xbd4da497c4f4b035935adb72c65302e6b9b19fd7": {"code": "0x60005460005560006000f3"}}
  reverts: true
  says: "the same sale reverts once the wallet has code that needs more than 2,300 gas"
  for:
  - what
  - evidence-2
  - justification
- id: "last"
  tx: "0x29ef233a6f0071a2ae00edb9732602ecf15c471129552bccf6d43ade7c0ecf3b"
  to: "0x629836d92e13a7728dcfb9fba40b2377e528dfb0"
  ok: true
  says: "a real sale succeeded"
  for:
  - evidence-2
- id: "wallet-code"
  code: "0xbd4da497c4f4b035935adb72c65302e6b9b19fd7"
  is: "empty"
  says: "the wallet has no code at the block"
  for:
  - evidence-3
  - notes
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x629836d92e13a7728dcfb9fba40b2377e528dfb0"]
  is: 2128658214347336351
  says: "the contract holds 2.13 ETH"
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
  note: "tools/verify_card.py, another model, from --prepare: sell sends 2.5% to dev by transfer (line 175); a sale succeeds with dev plain and reverts with code; dev is written once (line 94) with no setter"
  claims: "3e2838f944b9146853a72162b458c859e541459c495f9aa4884c4577d34818c5"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "2b64e0e9c32e8ae61600435ccedad6810f5956062d3ec0a8d30550a2ddf3414e"
related: []
---

## What happens

Selling this token back to the contract also sends 2.5% of the sale to one operator wallet with a 2,300-gas transfer. If that wallet takes code that needs more gas, every sale reverts and depositors can't turn their tokens back into ETH. No function names another wallet.

## Evidence

- [sell](https://etherscan.io/address/0x629836d92e13a7728dcfb9fba40b2377e528dfb0#code) sends the operator's fee with transfer, before the user is paid or credited.
- [A real sale](https://etherscan.io/tx/0x29ef233a6f0071a2ae00edb9732602ecf15c471129552bccf6d43ade7c0ecf3b) succeeded. One tried at the block succeeds too, and reverts once the wallet has code that needs more than 2,300 gas.
- [The contract](https://etherscan.io/address/0x629836d92e13a7728dcfb9fba40b2377e528dfb0) holds 2.13 ETH, and the operator wallet has no code today.

## Reviewer notes

### Mechanism

sell (line 159) burns the tokens, then sends 2.5% of their value with dev.transfer (line 175) and only then credits the seller. exit calls sell first. Dividends already credited still come out through withdraw, without a fee; the value of the tokens comes out only through sell. The wallet is written once, at line 94.

At the block: 2.13 ETH; fee wallet 0xbd4da497c4f4b035935adb72c65302e6b9b19fd7, without code. The ETH backs the holders' tokens and dividends. The operator acts first here, so nothing fails until it moves the wallet to real code. A user who warms the wallet with an access list gets through when its receive then fits the stipend; code that refuses the transfer even warm stops everyone.

Rated CRITICAL (R3, the owner, 2026-12-25): users lose their way out and no setter or upgrade exists.

### Checks

- eth_getCode at block 26,690,000: 9,039 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x849121aec664f6c08f2c91d305ed72c5bfcc913a
- Sourcify for 0x629836d92e13a7728dcfb9fba40b2377e528dfb0: verified, name CypherBank
- value at block 26,690,000: 2.13 ETH + 1 priced token = $3,230
- dev is set once at line 94; withdraw (line 155) pays credited dividends without the fee.
- Ruled out: a fixed gas amount that fails for everyone at activation: the sale succeeds while the wallet is plain.
- Ruled out: a fee the call can do without: it is a transfer, so its failure reverts the call.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #4338: filed as a candidate, from the contracts that showed the pattern when it was proposed.
- 2026-12-24: #4981: confirmed after reading the source and re-running the checks at block 26,690,000.
- 2026-12-25: re-rated INFORMATIONAL to CRITICAL (R3, the owner, 2026-12-25): users lose their way out when the operator's wallet takes code, and no update path exists.

