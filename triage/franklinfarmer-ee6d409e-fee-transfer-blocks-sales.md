---
id: franklinfarmer-ee6d409e-fee-transfer-blocks-sales
format: 2
title: "Players can't cash in if the owner's wallet takes real code"
status: candidate
severity: INFORMATIONAL
justification: "Users lose their way out when the operator's wallet takes code; the owner can name another."
category: migration-notice
pattern: PQ-41
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0xee6d409e9d08af082c2493ea955a0d3ea418dc0f"
  name: "FranklinFarmer"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xee6d409e9d08af082c2493ea955a0d3ea418dc0f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x31f3b1089a2485d820d48fe0d05798ee69806d83"
value:
  usd: 1677
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Transfer ownership to an account that stays plain before the owner's wallet takes real code."
evidence_level: source
checks:
- id: "fee"
  source: "0xee6d409e9d08af082c2493ea955a0d3ea418dc0f"
  file: "FranklinFarmer.sol"
  line: 97
  has: "owner.transfer(fee);"
  says: "the fee goes out by a transfer, which passes 2,300 gas and reverts when it fails"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "wallet-now"
  call: "0xee6d409e9d08af082c2493ea955a0d3ea418dc0f"
  fn: "owner()(address)"
  is: "0x31f3b1089a2485d820d48fe0d05798ee69806d83"
  says: "the wallet that gets the fee at the block"
  for:
  - what
  - evidence-3
  - notes
- id: "handover"
  selector: "0xee6d409e9d08af082c2493ea955a0d3ea418dc0f"
  fn: "transferOwnership(address)"
  says: "the owner can hand ownership, and with it the fee, to another account"
  for:
  - what
  - justification
  - action
- id: "sale-plain"
  call: "0xee6d409e9d08af082c2493ea955a0d3ea418dc0f"
  data: "0x9a71825e"
  from: "0xf7ce2705dd51b7990bf10fd6502a384f7bbb267d"
  is: "0x"
  says: "a user's sale succeeds at the block"
  for:
  - what
  - evidence-2
  - justification
- id: "sale-coded"
  call: "0xee6d409e9d08af082c2493ea955a0d3ea418dc0f"
  data: "0x9a71825e"
  from: "0xf7ce2705dd51b7990bf10fd6502a384f7bbb267d"
  override: {"0x31f3b1089a2485d820d48fe0d05798ee69806d83": {"code": "0x60005460005560006000f3"}}
  reverts: true
  says: "the same sale reverts once the wallet has code that needs more than 2,300 gas"
  for:
  - what
  - evidence-2
  - justification
- id: "last"
  tx: "0xfe6defdc19cc318a8f03c21195f65b6aac74406dcfe8cb724b6d61ef62189b6c"
  to: "0xee6d409e9d08af082c2493ea955a0d3ea418dc0f"
  ok: true
  says: "a real sale succeeded"
  for:
  - evidence-2
- id: "wallet-code"
  code: "0x31f3b1089a2485d820d48fe0d05798ee69806d83"
  is: "empty"
  says: "the wallet has no code at the block"
  for:
  - evidence-3
  - notes
- id: "balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xee6d409e9d08af082c2493ea955a0d3ea418dc0f"]
  is: 1105285981796798139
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
reviews: []
related: []
---

## What happens

A player of this game cashes in through sellKnowledge, which first sends 10% to the owner with a 2,300-gas transfer. If the owner's wallet takes code that needs more gas, no player can cash in until it hands ownership to another account.

## Evidence

- [sellKnowledge](https://etherscan.io/address/0xee6d409e9d08af082c2493ea955a0d3ea418dc0f#code) sends the operator's fee with transfer, before the player is paid or credited.
- [A real sale](https://etherscan.io/tx/0xfe6defdc19cc318a8f03c21195f65b6aac74406dcfe8cb724b6d61ef62189b6c) succeeded. One tried at the block succeeds too, and reverts once the wallet has code that needs more than 2,300 gas.
- [The contract](https://etherscan.io/address/0xee6d409e9d08af082c2493ea955a0d3ea418dc0f) holds 1.11 ETH, and the operator wallet has no code today.

## Reviewer notes

### Mechanism

sellKnowledge (line 88) values the player's knowledge, sends 10% of it with owner.transfer (line 97) and buys Revolution1 tokens for the player with the rest. It is the only way ETH leaves for a player. transferOwnership takes a call from the owner itself, which a migrated wallet can still make; giving it up would point the fee at the zero address, which accepts it.

At the block: 1.11 ETH; fee wallet 0x31f3b1089a2485d820d48fe0d05798ee69806d83, without code. The ETH is the pot that players cash in from. The operator acts first here, so nothing fails until it moves the wallet to real code. A user who warms the wallet with an access list gets through when its receive then fits the stipend; code that refuses the transfer even warm stops everyone.

### Checks

- eth_getCode at block 26,690,000: 6,624 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,690,000: 0x31f3b1089a2485d820d48fe0d05798ee69806d83
- Sourcify for 0xee6d409e9d08af082c2493ea955a0d3ea418dc0f: verified, name FranklinFarmer
- value at block 26,690,000: 1.11 ETH + 1 priced token = $1,677
- Ruled out: a fixed gas amount that fails for everyone at activation: the sale succeeds while the wallet is plain.
- Ruled out: a fee the call can do without: it is a transfer, so its failure reverts the call.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: #4338: filed as a candidate, from the contracts that showed the pattern when it was proposed.
