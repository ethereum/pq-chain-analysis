---
id: sht-token-871df24b-fee-transfer-blocks-sales
format: 2
title: "Holders can't sell if the developer's tip wallet takes real code"
status: confirmed
severity: CRITICAL
justification: "Users lose their way out when the operator's wallet takes code; no setter or upgrade can change it."
category: migration-notice
pattern: PQ-41
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x871df24bcf3a0ba05fded754a2dd4368e9b29145"
  name: "SHT_Token"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x871df24bcf3a0ba05fded754a2dd4368e9b29145#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x6a5d9648381b90af0e6881c26739efa4379c19b2"
value:
  usd: 2803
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
  source: "0x871df24bcf3a0ba05fded754a2dd4368e9b29145"
  file: "SHT_Token.sol"
  line: 271
  has: "dev.transfer(tip4Dev);"
  says: "the fee goes out by a transfer, which passes 2,300 gas and reverts when it fails"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "percent"
  source: "0x871df24bcf3a0ba05fded754a2dd4368e9b29145"
  file: "SHT_Token.sol"
  lines:
  - 251
  - 252
  has: "uint256 tip4Dev = lotteryDivs;"
  says: "the developer's tip is 1% of the sale"
  for:
  - what
  - justification
- id: "ob2"
  source: "0x871df24bcf3a0ba05fded754a2dd4368e9b29145"
  file: "SHT_Token.sol"
  line: 268
  has: "ob2.fromGame.value(ob2Divs)();"
  says: "the sale also sends a share to a second game"
  for:
  - notes
- id: "eoa"
  source: "0x871df24bcf3a0ba05fded754a2dd4368e9b29145"
  file: "SHT_Token.sol"
  line: 240
  has: "require (msg.sender == tx.origin);"
  says: "only accounts that send their own transaction can call sell"
  for:
  - notes
- id: "withdraw"
  source: "0x871df24bcf3a0ba05fded754a2dd4368e9b29145"
  file: "SHT_Token.sol"
  line: 227
  has: "customerAddress.transfer(dividends);"
  says: "withdraw pays credited dividends without the fee"
  for:
  - notes
- id: "whale"
  call: "0x871df24bcf3a0ba05fded754a2dd4368e9b29145"
  fn: "whaleBalance()(uint256)"
  is: 218570544381898735
  says: "the owner's whale balance is 0.2186 ETH at the block"
  for:
  - notes
  - whose
- id: "owner"
  call: "0x871df24bcf3a0ba05fded754a2dd4368e9b29145"
  fn: "owner()(address)"
  is: "0x6a5d9648381b90af0e6881c26739efa4379c19b2"
  says: "the owner is 0x6a5d9648 at the block"
  for:
  - notes
- id: "wallet"
  source: "0x871df24bcf3a0ba05fded754a2dd4368e9b29145"
  file: "SHT_Token.sol"
  line: 128
  has: "dev = address(0x7e474fe5Cfb720804860215f407111183cbc2f85);"
  says: "the tip wallet is set in the constructor, and no function writes it"
  for:
  - what
  - justification
  - action
  - notes
- id: "wallet-now"
  call: "0x871df24bcf3a0ba05fded754a2dd4368e9b29145"
  fn: "dev()(address)"
  is: "0x7e474fe5cfb720804860215f407111183cbc2f85"
  says: "the wallet that gets the fee at the block"
  for:
  - what
  - evidence-3
  - notes
- id: "no-setter"
  selector: "0x871df24bcf3a0ba05fded754a2dd4368e9b29145"
  fn: "updateDev(address)"
  absent: true
  says: "the code has no such setter; the whole source was read for others"
  for:
  - justification
  - what
- id: "sale-plain"
  call: "0x871df24bcf3a0ba05fded754a2dd4368e9b29145"
  data: "0xe4849b320000000000000000000000000000000000000000000000181f9d9649f8d40000"
  from: "0x55b0f28110f4292e7a3aa2a72a18041f040bc826"
  is: "0x"
  says: "a user's sale succeeds at the block"
  for:
  - what
  - evidence-2
  - justification
- id: "sale-coded"
  call: "0x871df24bcf3a0ba05fded754a2dd4368e9b29145"
  data: "0xe4849b320000000000000000000000000000000000000000000000181f9d9649f8d40000"
  from: "0x55b0f28110f4292e7a3aa2a72a18041f040bc826"
  override: {"0x7e474fe5cfb720804860215f407111183cbc2f85": {"code": "0x60005460005560006000f3"}}
  reverts: true
  says: "the same sale reverts once the wallet has code that needs more than 2,300 gas"
  for:
  - what
  - evidence-2
  - justification
- id: "last"
  tx: "0xca77ed8815de7baed5a4e420049452db57a5f91b1d8ec4e6388c2f11324abafa"
  to: "0x871df24bcf3a0ba05fded754a2dd4368e9b29145"
  ok: true
  says: "a real sale succeeded"
  for:
  - evidence-2
- id: "wallet-code"
  code: "0x7e474fe5cfb720804860215f407111183cbc2f85"
  is: "empty"
  says: "the wallet has no code at the block"
  for:
  - evidence-3
  - notes
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x871df24bcf3a0ba05fded754a2dd4368e9b29145"]
  is: 1847612953673188852
  says: "the contract holds 1.85 ETH"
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
  note: "tools/verify_card.py, another model, from --prepare: sell sends 1% to dev by transfer (line 271); a sale succeeds with dev plain and reverts with code; dev is set once in the constructor (line 128), no setter"
  claims: "e77e310287439d89f68a5308e88c7c1d47e42a1b3a90174fe40829d3610e3eee"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "e60d1ed89a1afe7c3ea206364e2a9c6da3cc204cef597a0c7f56747d3da66600"
related: []
---

## What happens

Selling this token back to the contract also sends 1% of the sale to the developer's wallet with a 2,300-gas transfer. If that wallet takes code that needs more gas, every sale reverts and holders can't turn their tokens back into ETH. No function names another wallet.

## Evidence

- [sell](https://etherscan.io/address/0x871df24bcf3a0ba05fded754a2dd4368e9b29145#code) sends the operator's fee with transfer, before the user is paid or credited.
- [A real sale](https://etherscan.io/tx/0xca77ed8815de7baed5a4e420049452db57a5f91b1d8ec4e6388c2f11324abafa) succeeded. One tried at the block succeeds too, and reverts once the wallet has code that needs more than 2,300 gas.
- [The contract](https://etherscan.io/address/0x871df24bcf3a0ba05fded754a2dd4368e9b29145) holds 1.85 ETH, and the operator wallet has no code today.

## Reviewer notes

### Mechanism

sell (line 236) shares a fee among the holders, the owner and a second game, sends 1% with dev.transfer (line 271), then burns the tokens and credits the seller. exit calls sell first. Dividends already credited still come out through withdraw, without a fee. The wallet is written once, in the constructor (line 128). Only accounts that send their own transaction can call sell (msg.sender == tx.origin).

At the block: 1.85 ETH; fee wallet 0x7e474fe5cfb720804860215f407111183cbc2f85, without code. The ETH backs the holders' tokens and dividends, and the owner's share of past fees (whale balance 0.2186 ETH). The operator acts first here, so nothing fails until it moves the wallet to real code. A user who warms the wallet with an access list gets through when its receive then fits the stipend; code that refuses the transfer even warm stops everyone.

Rated CRITICAL (R3, the owner, 2026-12-25): users lose their way out and no setter or upgrade exists.

### Checks

- eth_getCode at block 26,690,000: 4,663 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x6a5d9648381b90af0e6881c26739efa4379c19b2
- Sourcify for 0x871df24bcf3a0ba05fded754a2dd4368e9b29145: verified, name SHT_Token
- value at block 26,690,000: 1.85 ETH + 1 priced token = $2,803
- whaleBalance() at block 26,690,000: 0.2186 ETH; owner() 0x6a5d9648, no code; ob2.fromGame at line 268; sell is tx.origin-gated (line 240).
- Ruled out: a fixed gas amount that fails for everyone at activation: the sale succeeds while the wallet is plain.
- Ruled out: a fee the call can do without: it is a transfer, so its failure reverts the call.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #4338: filed as a candidate, from the contracts that showed the pattern when it was proposed.
- 2026-12-24: #4981: confirmed after reading the source and re-running the checks at block 26,690,000.
- 2026-12-25: re-rated INFORMATIONAL to CRITICAL (R3, the owner, 2026-12-25): users lose their way out when the operator's wallet takes code, and no update path exists.

