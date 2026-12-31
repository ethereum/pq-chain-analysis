---
id: fbtc-c96de260-minter-key
format: 2
title: FBTC mints on one minter key a quantum attacker could forge
status: candidate
severity: LOW
justification: One known 5-of-8 Safe replaces either single-key minter role with one setting, so the fix needs no protocol change.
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
action: 'Replace the mint-role or cross-chain-role holder through the 5-of-8 Safe: removing one is immediate, naming a new one takes 3 days.'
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
- id: bridge-impl
  storage: '0xbee335bb44e75c4794a0b9b54e8027b111395943'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c5e2f85cb57350d3ae918d8b038f891f8ed6f6e5'
  says: the bridge's EIP-1967 implementation is FireBridge 0xc5e2f85c, so its source governs confirmations
  for: [what, evidence-1, notes]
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
- id: mint-request-user
  source: '0xc5e2f85cb57350d3ae918d8b038f891f8ed6f6e5'
  file: contracts/FireBridge.sol
  lines: [241, 247]
  has: onlyActiveQualifiedUser
  says: only a whitelisted, unlocked user can make the mint request that the deposit-mint key confirms
  for: [what, notes]
- id: mint-request-to
  source: '0xc5e2f85cb57350d3ae918d8b038f891f8ed6f6e5'
  file: contracts/FireBridge.sol
  line: 269
  has: "dstAddress: abi.encode(msg.sender),"
  says: a mint request always pays the user who made it
  for: [what, notes]
- id: bridge-set-minter
  source: '0xc5e2f85cb57350d3ae918d8b038f891f8ed6f6e5'
  file: contracts/FireBridge.sol
  line: 177
  has: function setMinter(address _minter) external onlyOwner {
  says: the bridge owner can name any new minter with one call
  for: [action, justification]
- id: bridge-storage-minter
  source: '0xc5e2f85cb57350d3ae918d8b038f891f8ed6f6e5'
  file: contracts/base/BridgeStorage.sol
  line: 8
  has: address public minter;
  says: the bridge's minter is stored as one address
  for: [notes]
- id: bridge-uups
  source: '0xc5e2f85cb57350d3ae918d8b038f891f8ed6f6e5'
  file: contracts/base/BaseOwnableUpgradeable.sol
  lines: [28, 30]
  has: function _authorizeUpgrade(
  says: the bridge is UUPS-upgradeable, authorized by its own owner
  for: [notes]
- id: token-uups
  source: '0xc96de26018a54d51c097160568752c4e3bd6c364'
  file: contracts/base/BaseOwnableUpgradeable.sol
  lines: [28, 30]
  has: function _authorizeUpgrade(
  says: the token also carries UUPS upgrade functions, authorized by its own owner
  for: [notes]
- id: crosschain-confirm
  source: '0xc5e2f85cb57350d3ae918d8b038f891f8ed6f6e5'
  file: contracts/FireBridge.sol
  lines: [468, 470]
  has: ) external onlyMinter whenNotPaused {
  says: a second bridge function, the cross-chain mint, is gated the same way, with no deposit check on the amount
  for: [what, evidence-1]
- id: crosschain-gate
  source: '0x80b534d4bb3d809fbda809dcb26d3f220634aed7'
  file: contracts/FBTCMinter.sol
  lines: [46, 49]
  has: external onlyRole(CROSSCHAIN_ROLE) {
  says: the minter forwards the cross-chain mint only for an account holding CROSSCHAIN_ROLE
  for: [what, evidence-1, evidence-2]
- id: minter-role
  source: '0x80b534d4bb3d809fbda809dcb26d3f220634aed7'
  file: contracts/FBTCMinter.sol
  lines: [34, 35]
  has: function confirmMintRequest(bytes32 _hash) external onlyRole(MINT_ROLE) {
  says: the minter contract forwards a confirmation only for an account holding MINT_ROLE
  for: [what, evidence-1]
- id: mint-role-const
  source: '0x80b534d4bb3d809fbda809dcb26d3f220634aed7'
  file: contracts/FBTCMinter.sol
  line: 11
  has: bytes32 public constant MINT_ROLE = "1_mint";
  says: the mint role is declared once, as a constant
  for: [notes]
- id: grant-role
  source: '0x80b534d4bb3d809fbda809dcb26d3f220634aed7'
  file: contracts/base/RoleBasedAccessControl.sol
  line: 35
  has: function grantRole(bytes32 role, address account) external onlyOwner {
  says: the minter contract's owner grants a role
  for: [action, justification]
- id: revoke-role
  source: '0x80b534d4bb3d809fbda809dcb26d3f220634aed7'
  file: contracts/base/RoleBasedAccessControl.sol
  line: 39
  has: function revokeRole(bytes32 role, address account) external onlyOwner {
  says: the same owner also revokes a role
  for: [action, justification, notes]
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
- id: crosschain-role-members
  call: '0x80b534d4bb3d809fbda809dcb26d3f220634aed7'
  fn: getRoleMembers(bytes32)(address[])
  args: ['0x335f63726f7373636861696e0000000000000000000000000000000000000000']
  is: ['0x3160b5308d7d7485fb4a1385c1062cd919c2c35d']
  says: one account holds CROSSCHAIN_ROLE, 0x3160b530, a different account from MINT_ROLE's
  for: [what, evidence-2]
- id: crosschain-role-eoa
  code: '0x3160b5308d7d7485fb4a1385c1062cd919c2c35d'
  is: empty
  says: the cross-chain role's holder has no code, so its key signs every confirmation
  for: [evidence-2]
- id: crosschain-role-nonce
  nonce: '0x3160b5308d7d7485fb4a1385c1062cd919c2c35d'
  min: 1
  says: the cross-chain role's holder has sent transactions, so its public key is on chain
  for: [evidence-2]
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
- id: no-proxy
  storage: '0xc96de26018a54d51c097160568752c4e3bd6c364'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so no proxy runs the token at another address
  for: [notes]
- id: safe-revokes
  call: "0x80b534d4bb3d809fbda809dcb26d3f220634aed7"
  data: "0xd547741f335f63726f7373636861696e00000000000000000000000000000000000000000000000000000000000000003160b5308d7d7485fb4a1385c1062cd919c2c35d"
  from: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  is: "0x"
  says: "the minter contract lets the Safe take the cross-chain role from its holder"
  for: [justification, action, notes]
- id: safe-grants
  call: "0x80b534d4bb3d809fbda809dcb26d3f220634aed7"
  data: "0x2f2ff15d335f63726f7373636861696e00000000000000000000000000000000000000000000000000000000000000006161616161616161616161616161616161616161"
  from: "0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9"
  is: "0x"
  says: "and lets it give the role to another account"
  for: [justification, action, notes]
- id: safe-guard
  storage: '0xd5bc4bc0d8c055fcf2ba97010c9d32ffc7d424d9'
  slot: '0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8'
  is: '0x000000000000000000000000612c5267ac7c728092d564eb9d91e9ca4fdb3b21'
  says: the Safe has a transaction guard, a TimelockSafeGuard
  for: [action, notes]
- id: guard-delay
  call: '0x612c5267ac7c728092d564eb9d91e9ca4fdb3b21'
  fn: getMinDelay()(uint256)
  is: 259200
  says: the guard makes the Safe schedule a transaction three days ahead
  for: [action, notes]
- id: guard-lets-revoke
  call: '0x612c5267ac7c728092d564eb9d91e9ca4fdb3b21'
  fn: isAllowedSelector(address,bytes4)(bool)
  args: ['0x80b534d4bb3d809fbda809dcb26d3f220634aed7', '0xd547741f']
  is: true
  says: taking a role from a minter is exempt from the wait
  for: [justification, action, notes]
- id: guard-holds-grant
  call: '0x612c5267ac7c728092d564eb9d91e9ca4fdb3b21'
  fn: isAllowedSelector(address,bytes4)(bool)
  args: ['0x80b534d4bb3d809fbda809dcb26d3f220634aed7', '0x2f2ff15d']
  is: false
  says: naming a new minter isn't exempt, so it waits three days
  for: [action, notes]
- id: guard-run
  ref: https://github.com/ethereum/pq-chain-analysis/blob/db33b64866a9dd2e0f27db3afb375b7697b63f2c/guarded-safe/fbtc.txt
  says: real Safe transactions on a fork, where the revoke passes at once and the grant only three days after it's scheduled
  for: [action, notes]
- id: stranger-grants
  call: "0x80b534d4bb3d809fbda809dcb26d3f220634aed7"
  data: "0x2f2ff15d335f63726f7373636861696e00000000000000000000000000000000000000000000000000000000000000006161616161616161616161616161616161616161"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [notes]
- id: sell-supply
  call: "0xb27308f9f90d607463bb33ea1bebb41c27ce5ab6"
  fn: "quoteExactInputSingle(address,address,uint24,uint256,uint160)(uint256)"
  args: ["0xc96de26018a54d51c097160568752c4e3bd6c364", "0x2260fac5e5542a773aa44fbcfedf7c193bc2c599", 3000, "45863245792", 0]
  is: 3002246099
  says: "Uniswap v3's 0.3% pool would pay 30.02 WBTC for as many FBTC as exist"
  for: [evidence-3, notes]
sources:
- who: "skylenet:T-01a26a97-2c6f-7080-a150-76f0457e366f, DeepSeek"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both confirm paths are onlyMinter whenNotPaused with no cap (FireBridge.sol 393-417, 468-508); FBTCMinter gates each to one EOA role holder; bridge unpaused; Safe 5-of-8 owns setMinter/grantRole."
  claims: "722273e826c5e1281c09261d6d3ab45c739f94562eb19c2fe533021774acf74c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the cross-chain key mints any amount; the deposit-mint key only confirms a whitelisted user's own request; one Safe replaces both: LOW. This reader proposed the What happens wording"
  claims: "5b097dfd332983363d37c10f65ae7ec9b393d2a13130ada13af414599cd426ac"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Real Safe+TimelockSafeGuard run: revokeRole passes at once, grantRole waits 3 days (executor-only), module can't reach it; one known Safe names an account, so LOW holds."
  claims: "b03b1b1767dab4b38cfb24fe1b750a8987e11d5f5f629a942686672fde679cf5"
related: [gnosissafe-d5bc4bc0-admin-owner-keys]
---

## What happens

FBTC mints when its bridge confirms a request. Whoever derives the cross-chain key mints any amount to any address. The deposit-mint key only confirms requests of whitelisted users, so a forger needs one of their keys too. A 5-of-8 Safe can replace both keys.

## Evidence

- [mint](https://etherscan.io/address/0xc96de26018a54d51c097160568752c4e3bd6c364#code) takes only the bridge; its code (0xc5e2f85c) confirms a deposit or cross-chain mint, each gated to one role.
- Each role has one holder: [MINT_ROLE](https://etherscan.io/address/0x53fea0c9350b4393581d5d5d6c343e5b6c3f31f3) and CROSSCHAIN_ROLE 0x3160b5308d7d7485fb4a1385c1062cd919c2c35d, both EOAs with no code.
- [FBTC](https://etherscan.io/token/0xc96de26018a54d51c097160568752c4e3bd6c364) has 458.63 tokens outstanding, which the value counts. For that many forged ones, Uniswap's 0.3% WBTC pool would pay 30.02 WBTC.

## Reviewer notes

### Mechanism

The FBTC token at 0xc96de260 is a standalone contract (verified FToken); its mint and burn are open only to `bridge` (FToken.sol 49-53), set by the owner with `setBridge` (line 43). At the block the bridge is 0xbee335bb, whose EIP-1967 implementation slot reads FireBridge 0xc5e2f85c, UUPS-upgradeable by its owner (BaseOwnableUpgradeable.sol 28-30). `confirmMintRequest` (FireBridge.sol 393-417) is `onlyMinter whenNotPaused` and mints a pending request's amount, with no cap, to the user who made it; only a whitelisted user can make one (`addMintRequest`, lines 241-281, `onlyActiveQualifiedUser`); `confirmCrosschainRequest` (FireBridge.sol 468-508) is the same gate and mints an arbitrary amount with no deposit check. `minter` is one address (BridgeStorage.sol 8), set by the bridge owner with `setMinter` (FireBridge.sol 177); at the block it is FBTCMinter 0x80b534d4, which gates each path to its own role: `confirmMintRequest` needs MINT_ROLE (FBTCMinter.sol 34-35), `confirmCrosschainRequest` needs CROSSCHAIN_ROLE (FBTCMinter.sol 46-49). Each role has one EOA (MINT_ROLE 0x53fea0c9; CROSSCHAIN_ROLE 0x3160b530), granted and revoked by the minter's owner (RoleBasedAccessControl.sol 35, 39), the same 0xd5bc4bc0 Safe as the token and bridge owner: a 5-of-8 Safe. The cross-chain key alone mints today; the deposit-mint key also needs a request from a whitelisted user. The fix for either is a setting by that Safe. Its guard lets a revoke through at once; a grant has to be scheduled three days ahead.

### Checks

Read at block 26,614,000: the token's verified source (FToken.sol), the bridge's EIP-1967 implementation slot and its source (FireBridge.sol, BridgeStorage.sol), the minter's source (FBTCMinter.sol, RoleBasedAccessControl.sol), `bridge()`, `minter()`, `getRoleMembers` for both MINT_ROLE and CROSSCHAIN_ROLE, each role holder's code and nonce, `owner()` on the minter and `getThreshold()`/`getOwners()` on that Safe, `paused()` on the bridge, and `totalSupply()`. Ruled out: a supply cap or pause in either mint body, a second holder of either role, and a minter that is itself a contract with its own threshold.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26614000.
- 2026-12-12: MEDIUM to LOW (#2148, step 3): one known Safe replaces the minter with one setting.
- 2026-12-12: after a rejected check (#2148), the second mint path was found and carded.
- 2026-12-26: the Safe's calls and a pool quote added; on a fork at block 26,700,000 the cross-chain key minted 458 FBTC, and was refused once the Safe revoked it (#5330). LOW kept.
- 2026-12-26: corrected after a second reading: the deposit-mint key only confirms a whitelisted user's request, so it does not mint freely; the cross-chain key does.
- 2026-12-26: the Safe's guard read and its real transactions run: a grant takes three days. LOW kept.

### Questions

- Which team operates FBTC? Neither the verified source nor the chain names it.
