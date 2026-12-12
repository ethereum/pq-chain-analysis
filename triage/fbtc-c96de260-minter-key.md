---
id: fbtc-c96de260-minter-key
format: 2
title: FBTC mints on one minter key a quantum attacker could forge
status: candidate
severity: MEDIUM
justification: One EOA with the mint role mints FBTC without a cap; replacing it takes the bridge owner, a 5-of-8 Safe.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-12
block: 26614000
contract:
  address: "0xc96de26018a54d51c097160568752c4e3bd6c364"
  name: "FBTC"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc96de26018a54d51c097160568752c4e3bd6c364#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
value:
  usd: 21897519
  whose: mixed
  basis: market-cap
activity:
  txs_90d:
  last:
impact: funds-loss
action: Give the mint role to a contract that verifies post-quantum signatures, or replace the minter key, through the 5-of-8 Safe.
evidence_level: source
primitive: ecrecover
checks:
- id: mint-only-bridge
  source: '0xc96de26018a54d51c097160568752c4e3bd6c364'
  file: contracts/base/FToken.sol
  lines: [49, 51]
  has: function mint(address to, uint256 amount) external onlyBridge {
  says: the token mints only for its bridge
  for: [what, evidence-1, justification]
- id: mint-body
  source: '0xc96de26018a54d51c097160568752c4e3bd6c364'
  file: contracts/base/FToken.sol
  line: 50
  has: _mint(to, amount);
  says: the mint body is one _mint call, with no cap, pause or end flag
  for: [what, justification]
- id: set-bridge
  source: '0xc96de26018a54d51c097160568752c4e3bd6c364'
  file: contracts/base/FToken.sol
  line: 43
  has: function setBridge(address _bridge) external onlyOwner {
  says: the token owner can point mint and burn at any other address with one call
  for: [what, action, justification]
- id: bridge-confirm
  source: '0xc5e2f85cb57350d3ae918d8b038f891f8ed6f6e5'
  file: contracts/FireBridge.sol
  lines: [393, 395]
  has: ) external onlyMinter whenNotPaused {
  says: a mint is confirmed only by the bridge's minter, while the bridge is not paused
  for: [what, evidence-1, justification]
- id: bridge-mint
  source: '0xc5e2f85cb57350d3ae918d8b038f891f8ed6f6e5'
  file: contracts/FireBridge.sol
  line: 417
  has: FToken(fbtc).mint(abi.decode(r.dstAddress, (address)), _amount);
  says: the confirmation mints the request's amount to the requester
  for: [what, evidence-1]
- id: bridge-set-minter
  source: '0xc5e2f85cb57350d3ae918d8b038f891f8ed6f6e5'
  file: contracts/FireBridge.sol
  line: 177
  has: function setMinter(address _minter) external onlyOwner {
  says: the bridge owner can name any new minter with one call
  for: [action, justification]
- id: minter-role
  source: '0x80b534d4bb3d809fbda809dcb26d3f220634aed7'
  file: contracts/FBTCMinter.sol
  lines: [34, 35]
  has: function confirmMintRequest(bytes32 _hash) external onlyRole(MINT_ROLE) {
  says: the minter contract forwards a confirmation only for an account holding MINT_ROLE
  for: [what, evidence-1]
- id: grant-role
  source: '0x80b534d4bb3d809fbda809dcb26d3f220634aed7'
  file: contracts/base/RoleBasedAccessControl.sol
  line: 35
  has: function grantRole(bytes32 role, address account) external onlyOwner {
  says: the minter contract's owner grants and revokes the mint role
  for: [action, justification]
- id: token-bridge
  call: '0xc96de26018a54d51c097160568752c4e3bd6c364'
  fn: bridge()(address)
  is: '0xbee335bb44e75c4794a0b9b54e8027b111395943'
  says: the token's bridge is 0xbee335bb, the FireBridge proxy
  for: [what, evidence-1]
- id: bridge-minter
  call: '0xbee335bb44e75c4794a0b9b54e8027b111395943'
  fn: minter()(address)
  is: '0x80b534d4bb3d809fbda809dcb26d3f220634aed7'
  says: the bridge's minter is the FBTCMinter contract 0x80b534d4
  for: [what, evidence-1]
- id: role-members
  call: '0x80b534d4bb3d809fbda809dcb26d3f220634aed7'
  fn: getRoleMembers(bytes32)(address[])
  args: ['0x315f6d696e740000000000000000000000000000000000000000000000000000']
  is: ['0x53fea0c9350b4393581d5d5d6c343e5b6c3f31f3']
  says: one account holds MINT_ROLE, 0x53fea0c9
  for: [what, evidence-2, justification]
- id: role-member-eoa
  code: '0x53fea0c9350b4393581d5d5d6c343e5b6c3f31f3'
  is: empty
  says: the mint role's holder has no code, so its key signs every confirmation
  for: [what, evidence-2]
- id: role-member-nonce
  nonce: '0x53fea0c9350b4393581d5d5d6c343e5b6c3f31f3'
  min: 1
  says: the mint role's holder has sent transactions, so its public key is on chain
  for: [what, evidence-2]
- id: minter-owner
  call: '0x80b534d4bb3d809fbda809dcb26d3f220634aed7'
  fn: owner()(address)
  is: '0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9'
  says: the minter contract's owner is 0xd5bc4bc0
  for: [what, action, justification]
- id: bridge-owner
  call: '0xbee335bb44e75c4794a0b9b54e8027b111395943'
  fn: owner()(address)
  is: '0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9'
  says: the bridge's owner is the same 0xd5bc4bc0 Safe, so it can set a new minter
  for: [what, action, justification]
- id: owner-threshold
  call: '0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9'
  fn: getThreshold()(uint256)
  is: '5'
  says: the owner is a Safe that needs five of its owners to act
  for: [what, action, justification]
- id: owner-count
  call: '0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9'
  fn: getOwners()(address[])
  is: ['0x76dffd8677a2b008557178e28baed443414ed77e', '0x3b271f19385e35111f7e375e20b148c8aa777076', '0xe1e6e2166e045f5ff02c9ebfb9b3ca98cee96063', '0xd816c1552ee62ba3abb1306879941f239fa6cf83', '0xe192bebd1784f5f0d67979d2a4af903a4378ad00', '0xfddbeb376c4aad1db4ebd66f3b797b7ed776d001', '0xbe73dea9c8dcddb6b03f7e5797b85982065fe34e', '0x4e59e778a0fb77fbb305637435c62faed9aed40f']
  says: the Safe has eight owners, so replacing the minter takes five of them
  for: [what, justification]
- id: bridge-live
  call: '0xbee335bb44e75c4794a0b9b54e8027b111395943'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused, so a confirmation would mint today
  for: [what, justification]
- id: supply
  call: '0xc96de26018a54d51c097160568752c4e3bd6c364'
  fn: totalSupply()(uint256)
  is: '45863245792'
  says: 458.63245792 FBTC are outstanding, the supply a forged mint dilutes
  for: [evidence-3, what]
- id: btc-price
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  data: '0xfeaf968c'
  is: '0x0000000000000000000000000000000000000000000000070000000000006c6e00000000000000000000000000000000000000000000000000000457a7d69f72000000000000000000000000000000000000000000000000000000006b1d2c59000000000000000000000000000000000000000000000000000000006b1d2c6b0000000000000000000000000000000000000000000000070000000000006c6e'
  says: BTC/USD is $47,745.25 at the block, the price the supply is valued at
  for: [justification, notes]
- id: no-proxy
  storage: '0xc96de26018a54d51c097160568752c4e3bd6c364'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so no proxy runs the token at another address
  for: [notes]
sources:
- who: "skylenet:T-01a26a97-2c6f-7080-a150-76f0457e366f, DeepSeek"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

FBTC mints only when its bridge confirms a BTC deposit, and the bridge takes that confirmation from one account: the sole holder of the mint role. A quantum attacker who derives that key mints FBTC without a cap and dilutes every holder. The bridge owner, a 5-of-8 Safe, can replace the minter.

## Evidence

- [mint](https://etherscan.io/address/0xc96de26018a54d51c097160568752c4e3bd6c364#code) takes only the bridge, and the bridge confirms a mint only for its minter.
- The minter is [FBTCMinter](https://etherscan.io/address/0x80b534d4bb3d809fbda809dcb26d3f220634aed7#code), whose mint role one EOA holds: 0x53fea0c9350b4393581d5d5d6c343e5b6c3f31f3.
- [FBTC](https://etherscan.io/token/0xc96de26018a54d51c097160568752c4e3bd6c364) has 458.63 tokens outstanding, about $21.9M at the block's BTC price: an upper bound, not funds held.

## Reviewer notes

### Mechanism

The FBTC token at 0xc96de260 is a standalone contract (verified FBTC and FToken); its mint and burn are open only to `bridge` (FToken.sol 49-53), and the owner sets that address with `setBridge` (line 43). At the block the bridge is 0xbee335bb, a UUPS proxy whose implementation 0xc5e2f85c is FireBridge. `confirmMintRequest` there (FireBridge.sol 393-417) is `onlyMinter whenNotPaused`: it marks the request confirmed and calls `FToken(fbtc).mint` for the request's amount, with no cap. `minter` is one address (BridgeStorage.sol 8), set by the bridge owner with `setMinter` (FireBridge.sol 177). At the block the minter is FBTCMinter 0x80b534d4, whose `confirmMintRequest` is `onlyRole(MINT_ROLE)` (FBTCMinter.sol 34-35); the role constant is "1_mint" (line 11) and `getRoleMembers` returns one account, 0x53fea0c9, which has no code and a nonce of 569, so its public key is on chain. The role is granted and revoked by the minter contract's owner (RoleBasedAccessControl.sol 35-41), and that owner is the same 0xd5bc4bc0 Safe as the token and bridge owner: a 5-of-8 Safe. So one EOA key mints today, and the fix is a setting by that Safe.

The token carries UUPS functions but nothing delegates to it: its EIP-1967 slot is empty, so the code that runs cannot be replaced; the bridge, which does hold the mint, is a proxy and can be upgraded by the same Safe.

### Checks

Read at block 26,614,000: the token's verified source (FToken.sol), the bridge implementation's source (FireBridge.sol, BridgeStorage.sol), the minter's source (FBTCMinter.sol, RoleBasedAccessControl.sol), `bridge()`, `minter()`, `getRoleMembers(MINT_ROLE)`, the role member's code and nonce, `owner()` on the minter and `getThreshold()`/`getOwners()` on that Safe, `paused()` on the bridge, `totalSupply()`, and the Chainlink BTC/USD feed. Ruled out: a supply cap or pause in the mint body, a second holder of the mint role, and a minter that is itself a contract with its own threshold.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26614000; judgment written from the verified source and the reads above.

### Questions

- Which team operates FBTC? Neither the verified source nor the chain names it.
