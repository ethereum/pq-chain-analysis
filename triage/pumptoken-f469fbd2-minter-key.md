---
id: pumptoken-f469fbd2-minter-key
format: 2
title: pumpBTC mints on a minter key a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: Any account the owner marks as minter mints pumpBTC without a cap; replacing it takes the 2-of-3 Safe.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-12
block: 26614000
contract:
  address: "0xf469fbd2abcd6b9de8e169d128226c0fc90a012e"
  name: "PumpToken"
  project: pumpbtc
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf469fbd2abcd6b9de8e169d128226c0fc90a012e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777"
value:
  usd: 22425437
  whose: mixed
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move the mint to a contract that verifies post-quantum signatures, or name a post-quantum minter, from the 2-of-3 Safe.
evidence_level: source
primitive: ecrecover
checks:
- id: only-minter
  source: '0xf469fbd2abcd6b9de8e169d128226c0fc90a012e'
  file: contracts/PumpToken.sol
  lines: [12, 14]
  has: 'require(isMinter[_msgSender()], "PumpToken: not the minter");'
  says: mint and burn accept only an account the owner has marked as minter
  for: [what, evidence-1]
- id: mint
  source: '0xf469fbd2abcd6b9de8e169d128226c0fc90a012e'
  file: contracts/PumpToken.sol
  lines: [24, 26]
  has: function mint(address to, uint256 amount) public onlyMinter {
  says: mint is one _mint call behind the minter check
  for: [what, evidence-1]
- id: mint-body
  source: '0xf469fbd2abcd6b9de8e169d128226c0fc90a012e'
  file: contracts/PumpToken.sol
  line: 25
  has: _mint(to, amount);
  says: the mint body has no cap, pause or end flag
  for: [what, justification]
- id: burn
  source: '0xf469fbd2abcd6b9de8e169d128226c0fc90a012e'
  file: contracts/PumpToken.sol
  lines: [28, 30]
  has: function burn(address from, uint256 amount) public onlyMinter {
  says: burn, the redemption side, takes the same minter accounts
  for: [what]
- id: set-minter
  source: '0xf469fbd2abcd6b9de8e169d128226c0fc90a012e'
  file: contracts/PumpToken.sol
  lines: [19, 22]
  has: function setMinter(address minter, bool isMinter_) public onlyOwner {
  says: the owner names and revokes minters with one call
  for: [what, action, justification]
- id: owner
  call: '0xf469fbd2abcd6b9de8e169d128226c0fc90a012e'
  fn: owner()(address)
  is: '0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777'
  says: the owner is 0x77a0545d
  for: [what, evidence-2, action, justification]
- id: threshold
  call: '0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs two of its owners to act
  for: [justification, evidence-2]
- id: owners
  call: '0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777'
  fn: getOwners()(address[])
  is: ['0x34d21c893076552850f595e94449d490a69c3d81', '0x48c2c935363339dabb53a14f9626a8426e1ac162', '0x62fe55a5a59a0382aa16388077105771bd327a68']
  says: the Safe has three owners
  for: [evidence-2, justification]
- id: name
  call: '0xf469fbd2abcd6b9de8e169d128226c0fc90a012e'
  fn: name()(string)
  is: 'pumpBTC'
  says: the token's on-chain name is pumpBTC
  for: [project]
- id: supply
  call: '0xf469fbd2abcd6b9de8e169d128226c0fc90a012e'
  fn: totalSupply()(uint256)
  is: '46968943426'
  says: 469.68943426 pumpBTC are outstanding, the supply a forged mint dilutes
  for: [evidence-3, what]
- id: decimals
  call: '0xf469fbd2abcd6b9de8e169d128226c0fc90a012e'
  fn: decimals()(uint8)
  is: '8'
  says: the token has 8 decimals, so the raw supply is 469.68943426 tokens
  for: [notes, evidence-3]
- id: btc-price
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  data: '0xfeaf968c'
  is: '0x0000000000000000000000000000000000000000000000070000000000006c6e00000000000000000000000000000000000000000000000000000457a7d69f72000000000000000000000000000000000000000000000000000000006b1d2c59000000000000000000000000000000000000000000000000000000006b1d2c6b0000000000000000000000000000000000000000000000070000000000006c6e'
  says: BTC/USD is $47,745.25 at the block, the price the supply is valued at
  for: [justification, notes]
sources:
- who: "skylenet:T-01a26a97-2c6f-7080-a150-76f0457e366f, DeepSeek"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

pumpBTC mints for any account its owner has marked as a minter, and burns for the same accounts; there is no cap and no pause. A quantum attacker who derives a minter key mints unbacked pumpBTC and dilutes every holder. The owner, a 2-of-3 Safe, can replace a minter.

## Evidence

- [mint](https://etherscan.io/address/0xf469fbd2abcd6b9de8e169d128226c0fc90a012e#code) accepts any account the owner marked with setMinter, and has no cap.
- [The owner](https://etherscan.io/address/0x77a0545dc1dc6baee8d9c1d436c6688a75ae5777) is a Safe that needs two of its three owners to act.
- [pumpBTC](https://etherscan.io/token/0xf469fbd2abcd6b9de8e169d128226c0fc90a012e) has 469.69 tokens outstanding, about $22.4M at the block's BTC price: an upper bound, not funds held.

## Reviewer notes

### Mechanism

pumpBTC is a plain ERC20 with Ownable (contracts/PumpToken.sol). `mint` and `burn` (lines 24-30) are `onlyMinter`, and the modifier reads `isMinter[_msgSender()]` (lines 12-14). `setMinter` (lines 19-22) is `onlyOwner`, so one key names and revokes minters. The mint body is one `_mint` with no cap, no pause and no end flag. `owner()` at the block is 0x77a0545d, a Safe with threshold 2 and three owners; replacing a minter is a Safe transaction, so it takes two of the three. The mapping is private and has no getter, so which accounts are minters today is not established here; the token's recent history in the 20,000 blocks to the block shows no mint.

### Checks

Read at block 26,614,000: the verified source (PumpToken.sol), `owner()`, `getThreshold()` and `getOwners()` on that Safe, `totalSupply()`, `decimals()` and the Chainlink BTC/USD feed. Ruled out: a cap or pause in the mint body, and a second mint path outside the minter mapping.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26614000; judgment written from the verified source and the reads above.

### Questions

- Which accounts hold the minter role today? The mapping is private, and no mint appeared in the 20,000 blocks to the block.
