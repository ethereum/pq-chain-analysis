---
id: gold-786b9b1e-fee-transfer-blocks-sales
format: 2
title: "Holders can't sell if either operator fee wallet takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Users lose their way out when the operator's wallets take code; the contract's owner can name another."
category: migration-notice
pattern: PQ-41
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf"
  name: "Gold"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x87c64ad5a88c72f8a597cbc33d1d4f24d9e6d4d4"
value:
  usd: 1878
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Call updateDev or updateDev1 with an account that stays plain before either wallet takes real code."
evidence_level: source
checks:
- id: "fee"
  source: "0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf"
  file: "Gold.sol"
  line: 180
  has: "dev.transfer(_devexitindividual_final);"
  says: "the fee goes out by a transfer, which passes 2,300 gas and reverts when it fails"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "fee-2"
  source: "0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf"
  file: "Gold.sol"
  line: 181
  has: "dev1.transfer(_devexitindividual_final);"
  says: "the second wallet is paid the same way"
  for:
  - what
  - evidence-1
- id: "wallet"
  source: "0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf"
  file: "Gold.sol"
  line: 101
  has: "address dev = 0xb0B2fdde021b5a7D1397aeCeB89eBDCf17cd76e2;"
  says: "the first fee wallet as deployed"
  for:
  - what
  - justification
  - action
  - notes
- id: "wallet-2"
  source: "0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf"
  file: "Gold.sol"
  line: 102
  has: "address dev1 = 0x329De1aFe6e87e4C0c4716A22067A852c42898A7;"
  says: "the second fee wallet as deployed"
  for:
  - what
  - notes
- id: "handover"
  source: "0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf"
  file: "Gold.sol"
  line: 421
  has: "function updateDev(address _address)"
  says: "the owner can name another first wallet"
  for:
  - what
  - justification
  - action
- id: "handover-2"
  source: "0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf"
  file: "Gold.sol"
  line: 426
  has: "function updateDev1(address _address)"
  says: "the owner can name another second wallet"
  for:
  - what
  - justification
  - action
- id: "owner-code"
  code: "0x87c64ad5a88c72f8a597cbc33d1d4f24d9e6d4d4"
  is: "empty"
  says: "the owner has no code at the block"
  for:
  - notes
- id: "withdraw"
  source: "0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf"
  file: "Gold.sol"
  line: 162
  has: "_customerAddress.transfer(_dividends);"
  says: "withdraw pays credited dividends without the fee"
  for:
  - notes
- id: "owner"
  call: "0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf"
  fn: "owner()(address)"
  is: "0x87c64ad5a88c72f8a597cbc33d1d4f24d9e6d4d4"
  says: "the owner is neither of the two wallets"
  for:
  - what
  - notes
- id: "sale-plain"
  call: "0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf"
  data: "0xe4849b3200000000000000000000000000000000000000000000006c744363e99c9ccb83"
  from: "0x46091f77b224576e224796de5c50e8120ad7d764"
  is: "0x"
  says: "the largest holder's sale succeeds at the block"
  for:
  - what
  - evidence-2
  - justification
- id: "sale-coded"
  call: "0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf"
  data: "0xe4849b3200000000000000000000000000000000000000000000006c744363e99c9ccb83"
  from: "0x46091f77b224576e224796de5c50e8120ad7d764"
  override: {"0xb0b2fdde021b5a7d1397aeceb89ebdcf17cd76e2": {"code": "0x60005460005560006000f3"}}
  reverts: true
  says: "the same sale reverts once the first wallet has code that needs more than 2,300 gas"
  for:
  - what
  - evidence-2
  - justification
- id: "sale-coded-2"
  call: "0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf"
  data: "0xe4849b3200000000000000000000000000000000000000000000006c744363e99c9ccb83"
  from: "0x46091f77b224576e224796de5c50e8120ad7d764"
  override: {"0x329de1afe6e87e4c0c4716a22067a852c42898a7": {"code": "0x60005460005560006000f3"}}
  reverts: true
  says: "and it reverts once only the second wallet has such code"
  for:
  - what
  - evidence-2
  - justification
- id: "last"
  tx: "0x38fc0b1d31763ff336072365a78acbcff03626436e7cff728b376e3b4b303e33"
  to: "0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf"
  ok: true
  says: "a real sale succeeded"
  for:
  - evidence-2
- id: "wallet-1-code"
  code: "0xb0b2fdde021b5a7d1397aeceb89ebdcf17cd76e2"
  is: "empty"
  says: "the wallet has no code at the block"
  for:
  - evidence-3
  - notes
- id: "wallet-2-code"
  code: "0x329de1afe6e87e4c0c4716a22067a852c42898a7"
  is: "empty"
  says: "the wallet has no code at the block"
  for:
  - evidence-3
  - notes
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf"]
  is: 1237869575851705243
  says: "the contract holds 1.24 ETH"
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
  note: "tools/verify_card.py, another model, from --prepare: sell sends fees to both wallets by transfer (lines 180-181); a sale succeeds plain and reverts with code on either; updateDev/updateDev1 let the owner rename them"
  claims: "31ab31fbaf798a596a2f8c5d0784d2e17d792d0df21bdb9f875b3138c29f6840"
related: []
---

## What happens

Selling this token back to the contract also sends a fee to each of two operator wallets with 2,300-gas transfers. If either wallet takes code that needs more gas, every sale reverts until the contract's owner names another wallet.

## Evidence

- [sell](https://etherscan.io/address/0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf#code) sends the operator's fee with transfer, before the user is paid or credited.
- [A real sale](https://etherscan.io/tx/0x38fc0b1d31763ff336072365a78acbcff03626436e7cff728b376e3b4b303e33) succeeded. One tried at the block succeeds too, and reverts once the first or the second wallet has code that needs more than 2,300 gas.
- [The contract](https://etherscan.io/address/0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf) holds 1.24 ETH, and the two operator wallets have no code today.

## Reviewer notes

### Mechanism

sell (line 166) burns the tokens, sends a share to each of the two wallets with transfer (lines 180-181) and only then credits the seller. exit calls sell first. Dividends already credited still come out through withdraw, without a fee. updateDev and updateDev1 (lines 421-430) name other wallets and take a call from the owner, 0x87c64ad5, which is neither wallet and has no code.

At the block: 1.24 ETH; fee wallets 0xb0b2fdde021b5a7d1397aeceb89ebdcf17cd76e2, 0x329de1afe6e87e4c0c4716a22067a852c42898a7, without code. The ETH backs the holders' tokens and dividends. The operator acts first here, so nothing fails until it moves the wallet to real code. A user who warms the wallet with an access list gets through when its receive then fits the stipend; code that refuses the transfer even warm stops everyone.

### Checks

- eth_getCode at block 26,690,000: 9,970 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x87c64ad5a88c72f8a597cbc33d1d4f24d9e6d4d4
- Sourcify for 0x786b9b1e08689defb60bfc63f9c3c1c4f964d0cf: verified, name Gold
- value at block 26,690,000: 1.24 ETH + 1 priced token = $1,878
- dev1 is 0x329de1af at line 102; updateDev1 (line 426) is onlyOwner; owner 0x87c64ad5 has no code.
- Ruled out: a fixed gas amount that fails for everyone at activation: the sale succeeds while the wallet is plain.
- Ruled out: a fee the call can do without: it is a transfer, so its failure reverts the call.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #4338: filed as a candidate, from the contracts that showed the pattern when it was proposed.
- 2026-12-24: #4981: confirmed after reading the source and re-running the checks at block 26,690,000.
