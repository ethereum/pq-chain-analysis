---
id: categoryfive-2e8d989e-fee-transfer-blocks-sales
format: 2
title: "Stakers can't withdraw from the ETH pool if the treasury takes real code"
status: confirmed
severity: CRITICAL
justification: "Users lose their way out when the operator's wallet takes code; no setter or upgrade can change it."
category: migration-notice
pattern: PQ-41
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2"
  name: "CategoryFive"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: 'no'
  admin: "0x5d2eba498031ec93a7b7e3b05d16a3c454210469"
value:
  usd: 3004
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
  source: "0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2"
  file: "/Users/mwilliams/Library/Mobile Documents/com~apple~CloudDocs/Projects/Qubicles/Technology/Hurricane/testing/contracts/CategoryFive.sol"
  line: 370
  has: "treasury.transfer(treasuryFee);"
  says: "the fee goes out by a transfer, which passes 2,300 gas and reverts when it fails"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "percent"
  source: "0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2"
  file: "/Users/mwilliams/Library/Mobile Documents/com~apple~CloudDocs/Projects/Qubicles/Technology/Hurricane/testing/contracts/CategoryFive.sol"
  line: 90
  has: "uint256 public katrinaExitFeePercent = 4;"
  says: "the ETH pool's exit fee is 4%"
  for:
  - what
  - justification
- id: "claim"
  source: "0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2"
  file: "/Users/mwilliams/Library/Mobile Documents/com~apple~CloudDocs/Projects/Qubicles/Technology/Hurricane/testing/contracts/CategoryFive.sol"
  line: 529
  has: "msg.sender.transfer(account.lpEthReward);"
  says: "claimLP pays a staker's earned ETH without the fee"
  for:
  - notes
  - whose
- id: "stakers"
  call: "0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2"
  fn: "accountInfosLength(uint256)(uint256)"
  args: [1]
  is: 114
  says: "the ETH pool records 114 stakers at the block"
  for:
  - notes
- id: "wallet"
  source: "0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2"
  file: "/Users/mwilliams/Library/Mobile Documents/com~apple~CloudDocs/Projects/Qubicles/Technology/Hurricane/testing/contracts/CategoryFive.sol"
  line: 123
  has: "treasury = _treasury;"
  says: "the treasury is set in the constructor, and no function writes it"
  for:
  - what
  - justification
  - action
  - notes
- id: "wallet-now"
  call: "0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2"
  fn: "treasury()(address)"
  is: "0x1b5ed7c13eb64819f7b0c7b2d810daba93dfc2e0"
  says: "the wallet that gets the fee at the block"
  for:
  - what
  - evidence-3
  - notes
- id: "no-setter"
  selector: "0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2"
  fn: "setTreasury(address)"
  absent: true
  says: "the code has no such setter; the whole source was read for others"
  for:
  - justification
  - what
- id: "sale-plain"
  call: "0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2"
  data: "0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc4c0db643ec78c2c2a058d66b8f37fc2b3ef8c74"
  is: "0x"
  says: "a user's withdrawal succeeds at the block"
  for:
  - what
  - evidence-2
  - justification
- id: "sale-coded"
  call: "0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2"
  data: "0x2e1a7d4d0000000000000000000000000000000000000000000000000000000000000001"
  from: "0xc4c0db643ec78c2c2a058d66b8f37fc2b3ef8c74"
  override: {"0x1b5ed7c13eb64819f7b0c7b2d810daba93dfc2e0": {"code": "0x60005460005560006000f3"}}
  reverts: true
  says: "the same withdrawal reverts once the wallet has code that needs more than 2,300 gas"
  for:
  - what
  - evidence-2
  - justification
- id: "last"
  tx: "0x6ede42491a103ddfd2f8ea178e3513ca1e48335b48d8a13c80750f11974e1a56"
  to: "0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2"
  ok: true
  says: "a real withdrawal succeeded"
  for:
  - evidence-2
- id: "wallet-code"
  code: "0x1b5ed7c13eb64819f7b0c7b2d810daba93dfc2e0"
  is: "empty"
  says: "the wallet has no code at the block"
  for:
  - evidence-3
  - notes
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2"]
  is: 1979995825193176380
  says: "the contract holds 1.98 ETH"
  for:
  - evidence-3
  - whose
  - notes
- id: impl-slot
  storage: '0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - upgradeable
- id: admin-slot
  storage: '0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is empty
  for:
  - upgradeable
- id: beacon-slot
  storage: '0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 beacon slot is empty
  for:
  - upgradeable
- id: no-upgrade
  selector: '0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall selector
  for:
  - upgradeable
- id: no-upgrade2
  selector: '0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2'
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
  note: "tools/verify_card.py, another model, from --prepare: withdraw on the ETH pool sends 4% to treasury by transfer (line 370); a stake's withdrawal succeeds with treasury plain and reverts with code; no setter changes treasury"
  claims: "484756a73b0cd6e72f5223909780709f7269198d167d270c4f4bef1680a4e775"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "d453743947a9cb167df0232b4d2b0236876264629c0bc6cc4e1cf80c01462016"
related: []
---

## What happens

Withdrawing a stake from this farm's ETH pool also sends 4% of the ETH to the treasury with a 2,300-gas transfer. If the treasury takes code that needs more gas, every such withdrawal reverts and the stakes stay in the farm. No function names another treasury.

## Evidence

- [withdraw](https://etherscan.io/address/0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2#code) sends the operator's fee with transfer, before the user is paid or credited.
- [A real withdrawal](https://etherscan.io/tx/0x6ede42491a103ddfd2f8ea178e3513ca1e48335b48d8a13c80750f11974e1a56) succeeded. One tried at the block succeeds too, and reverts once the wallet has code that needs more than 2,300 gas.
- [The contract](https://etherscan.io/address/0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2) holds 1.98 ETH, and the operator wallet has no code today.

## Reviewer notes

### Mechanism

withdraw for the ETH pool (pool 1) removes the stake's share of the Uniswap pool, then sends the treasury 1/25 of the ETH with treasury.transfer (line 370 of CategoryFive.sol) and pays the staker the rest. The other pool pays its fee in a token and is not affected. claimLP pays a staker's earned ETH without a fee, so those rewards still come out. What stays is the staked Uniswap shares, which value.usd does not count. Read for all 114 stakers at the block: 75 can withdraw now; the other 39 are refused already, 33 by a subtraction in the contract and 6 because their share is too small.

At the block: 1.98 ETH; fee wallet 0x1b5ed7c13eb64819f7b0c7b2d810daba93dfc2e0, without code. The ETH is mostly the stakers' earned fees (1.675 ETH summed over the 114 stakers). The operator acts first here, so nothing fails until it moves the wallet to real code. A user who warms the wallet with an access list gets through when its receive then fits the stipend; code that refuses the transfer even warm stops everyone.

Rated CRITICAL (R3, the owner, 2026-12-25): users lose their way out and no setter or upgrade exists.

### Checks

- eth_getCode at block 26,690,000: 22,480 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() at block 26,690,000: 0x5d2eba498031ec93a7b7e3b05d16a3c454210469
- Sourcify for 0x2e8d989e2b2b2c55ba330b3f672d872256ad12e2: verified, name CategoryFive
- value at block 26,690,000: 1.98 ETH + 1 priced token = $3,004
- accountInfosLength(1) at block 26,690,000: 114 stakers; summed lpEthReward 1.675 ETH; withdraw(1) simulated for each: 75 succeed, 39 revert.
- Ruled out: a fixed gas amount that fails for everyone at activation: the withdrawal succeeds while the wallet is plain.
- Ruled out: a fee the call can do without: it is a transfer, so its failure reverts the call.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #4338: filed as a candidate, from the contracts that showed the pattern when it was proposed.
- 2026-12-24: #4981: confirmed after reading the source and re-running the checks at block 26,690,000.
- 2026-12-25: re-rated INFORMATIONAL to CRITICAL (R3, the owner, 2026-12-25): users lose their way out when the operator's wallet takes code, and no update path exists.

