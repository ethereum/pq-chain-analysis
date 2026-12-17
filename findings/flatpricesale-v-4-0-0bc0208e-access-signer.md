---
id: flatpricesale-v-4-0-0bc0208e-access-signer
format: 2
title: Forged access signature lets any wallet buy in this open sale
status: confirmed
severity: LOW
justification: A forged access signature admits a purchase the buyer still pays for; only the sale's owner can end the sale.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-17
block: 26647000
contract:
  address: "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31"
  name: "FlatPriceSale_v_4_0"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31#code
  proxy_of: "0x08299e0fa3eb142122a8a7973888b0c990b097f8"
  copies: 48
  family: d15c7c0804d406c08f0cedac7923ed72
  upgradeable: "no"
  admin: "0x38a0a3dfc0db830e47c8a55d9962a43c98660a69"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: End the sale with update, or upgrade the shared network config to verify access signatures with a post-quantum scheme.
evidence_level: source
checks:
- id: clone
  bytecode: "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31"
  has: 7308299e0fa3eb142122a8a7973888b0c990b097f85af4
  says: the address is a minimal clone delegating to the FlatPriceSale_v_4_0 implementation
  for:
  - what
  - notes
- id: recover
  source: "0x08299e0fa3eb142122a8a7973888b0c990b097f8"
  file: contracts/utilities/AccessVerifier.sol
  lines:
  - 23
  - 26
  has: 'address signer = ECDSA.recover(ethSignedMessageHash, signature); // TODO: use custom error objects with a revert statement require(signer == accessAuthorityAddress, "access signature invalid");'
  says: the access signature is recovered with ECDSA and must equal the access authority
  for:
  - evidence-1
  - justification
  - what
- id: authority-src
  source: "0x08299e0fa3eb142122a8a7973888b0c990b097f8"
  file: contracts/sale/v4/FlatPriceSale.sol
  lines:
  - 247
  - 248
  has: verifyAccessSignature( networkConfig.getAccessAuthorityAddress(),
  says: the expected signer is read from the network config on every purchase
  for:
  - evidence-1
  - justification
  - what
- id: gated-token
  source: "0x08299e0fa3eb142122a8a7973888b0c990b097f8"
  file: contracts/sale/v4/FlatPriceSale.sol
  line: 583
  has: canAccessSale(userLimit, expiresAt, signature)
  says: buyWithToken requires the access signature
  for:
  - evidence-1
  - what
- id: gated-native
  source: "0x08299e0fa3eb142122a8a7973888b0c990b097f8"
  file: contracts/sale/v4/FlatPriceSale.sol
  line: 650
  has: canAccessSale(userLimit, expiresAt, signature)
  says: buyWithNative requires the access signature
  for:
  - evidence-1
  - what
- id: eoa
  source: "0x08299e0fa3eb142122a8a7973888b0c990b097f8"
  file: contracts/sale/v4/FlatPriceSale.sol
  line: 245
  has: 'require((_msgSender() == tx.origin), "Must buy with an EOA");'
  says: the buyer must be an EOA
  for:
  - what
  - notes
- id: netcfg
  call: "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31"
  fn: networkConfig()(address)
  is: "0x054697a09718da76ba0795cfc17f744d4371dc7d"
  says: the sale reads its access authority from the shared network config 0x054697a0
  for:
  - what
  - evidence-2
- id: authority
  call: "0x054697a09718da76ba0795cfc17f744d4371dc7d"
  fn: getAccessAuthorityAddress()(address)
  is: "0x02fdcc7ceff66fb4871027001de8a7e89e84baac"
  says: the access authority is 0x02fdcc7c
  for:
  - what
  - evidence-1
- id: authority-eoa
  code: "0x02fdcc7ceff66fb4871027001de8a7e89e84baac"
  is: empty
  says: the access authority has no code at the block
  for:
  - notes
- id: cfg-set
  source: "0x440f2f5f6946147c452770d3a33eace87b45f085"
  file: contracts/config/NetworkConfig.sol
  lines:
  - 15
  - 22
  has: accessAuthorityAddress = _accessAuthorityAddress;
  says: NetworkConfig writes the access authority only in initialize
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cfg-init-reverts
  call: "0x054697a09718da76ba0795cfc17f744d4371dc7d"
  fn: initialize(address,address,address,uint256,address)()
  args:
  - "0x0000000000000000000000000000000000000001"
  - "0x0000000000000000000000000000000000000001"
  - "0x0000000000000000000000000000000000000001"
  - 1
  - "0x0000000000000000000000000000000000000001"
  reverts_with: 'Initializable: contract is already initialized'
  says: the network config cannot be initialized again
  for:
  - evidence-2
  - justification
  - what
- id: cfg-impl
  storage: "0x054697a09718da76ba0795cfc17f744d4371dc7d"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000440f2f5f6946147c452770d3a33eace87b45f085"
  says: the network config proxy runs NetworkConfig at 0x440f2f5f
  for:
  - action
  - evidence-2
- id: cfg-admin
  storage: "0x054697a09718da76ba0795cfc17f744d4371dc7d"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x00000000000000000000000052c263698b5b11aacaf0f74333dc921b26ffa5b7"
  says: the network config proxy's admin is the timelock 0x52c26369
  for:
  - action
  - evidence-2
  - justification
  - what
- id: proxy-upgrade
  source: "0x054697a09718da76ba0795cfc17f744d4371dc7d"
  file: '@openzeppelin/contracts/proxy/transparent/TransparentUpgradeableProxy.sol'
  lines:
  - 85
  - 89
  has: if (msg.sender == _getAdmin()) {
  says: only the proxy's admin can upgrade the network config
  for:
  - action
  - evidence-2
- id: tl-impl
  storage: "0x52c263698b5b11aacaf0f74333dc921b26ffa5b7"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0000000000000000000000008d1fa828e0b99f2cd9bec6c51ff11e97b502db8a"
  says: the admin runs the TimelockController at 0x8d1fa828
  for:
  - evidence-2
- id: tl-delay
  call: "0x52c263698b5b11aacaf0f74333dc921b26ffa5b7"
  fn: getMinDelay()(uint256)
  is: 172800
  says: the timelock waits 172,800 seconds, 2 days
  for:
  - evidence-2
- id: tl-admin
  call: "0x52c263698b5b11aacaf0f74333dc921b26ffa5b7"
  fn: hasRole(bytes32,address)(bool)
  args:
  - "0x5f58e3a2316349923ce3780f8d587db2d72378aed66a8261c916544fa6846ca5"
  - "0x132c50a3d9439a21cc8bfadeeac06045db3a29a7"
  is: true
  says: 0x132c50a3 holds the timelock's admin role
  for:
  - action
- id: tl-proposer-admin
  source: "0x8d1fa828e0b99f2cd9bec6c51ff11e97b502db8a"
  file: '@openzeppelin/contracts-upgradeable/governance/TimelockControllerUpgradeable.sol'
  line: 91
  has: _setRoleAdmin(PROPOSER_ROLE, TIMELOCK_ADMIN_ROLE);
  says: the timelock's admin role grants the proposer role
  for:
  - notes
- id: tl-executor
  call: "0x52c263698b5b11aacaf0f74333dc921b26ffa5b7"
  fn: hasRole(bytes32,address)(bool)
  args:
  - "0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63"
  - "0x132c50a3d9439a21cc8bfadeeac06045db3a29a7"
  is: true
  says: 0x132c50a3 holds the timelock's executor role
  for:
  - notes
- id: tl-admin-live
  nonce: "0x132c50a3d9439a21cc8bfadeeac06045db3a29a7"
  min: 278
  says: the timelock's admin is an account that has sent at least 278 transactions
  for:
  - action
- id: open
  call: "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31"
  fn: isOpen()(bool)
  is: true
  says: the sale is open at the block
  for:
  - what
  - evidence-3
- id: config
  call: "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31"
  fn: config()(address,bytes32,uint256,uint256,uint256,uint256,uint256,uint256,string)
  is:
  - "0x38a0a3dfc0db830e47c8a55d9962a43c98660a69"
  - "0x0010613a3ae03da19b6b1b9402c2b14ab23822fc5ab1e421a5a9eeb9a94dd238"
  - 1000000000000000
  - 10000000000000
  - 1000000000000
  - 1743609360
  - 1854892560
  - 0
  - ipfs://QmRGjTLcNtZEgrGDUXs7MmxEJEjUkRb37EFYahuLHnxxJf
  says: the recipient is 0x38a0a3df and the sale ends at 1854892560 (2028-10-11)
  for:
  - what
  - notes
- id: metrics
  call: "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31"
  fn: metrics()(uint256,uint256,uint256)
  is:
  - 0
  - 0
  - 0
  says: no purchase has been recorded
  for:
  - what
  - evidence-3
- id: owner
  call: "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31"
  fn: owner()(address)
  is: "0x38a0a3dfc0db830e47c8a55d9962a43c98660a69"
  says: the sale's owner is also its recipient
  for:
  - admin
  - notes
- id: update-src
  source: "0x08299e0fa3eb142122a8a7973888b0c990b097f8"
  file: contracts/sale/v4/FlatPriceSale.sol
  line: 706
  has: ') external validUpdate(_config) onlyOwner {'
  says: the sale owner can update the sale config, including its end time
  for:
  - action
  - notes
- id: validupdate-src
  source: "0x08299e0fa3eb142122a8a7973888b0c990b097f8"
  file: contracts/sale/v4/FlatPriceSale.sol
  lines:
  - 288
  - 291
  has: block.timestamp < oldConfig.endTime,
  says: an existing sale cannot be updated once it has ended
  for:
  - notes
  - action
- id: proceeds-in
  source: "0x08299e0fa3eb142122a8a7973888b0c990b097f8"
  file: contracts/sale/v4/FlatPriceSale.sol
  line: 528
  has: token.safeTransferFrom(_msgSender(), address(this), quantity - fee);
  says: token payments stay in the sale
  for:
  - notes
- id: sweep
  source: "0x08299e0fa3eb142122a8a7973888b0c990b097f8"
  file: contracts/sale/v4/FlatPriceSale.sol
  line: 726
  has: token.safeTransfer(config.recipient, amount);
  says: what the sale holds is swept to the sale's recipient
  for:
  - notes
- id: usdc
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: balanceOf(address)(uint256)
  args:
  - "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31"
  is: 0
  says: the sale holds no USDC at the block
  for:
  - what
  - justification
  - notes
- id: usdt
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: balanceOf(address)(uint256)
  args:
  - "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31"
  is: 0
  says: the sale holds no USDT at the block
  for:
  - what
  - justification
  - notes
- id: forge-real
  call: "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31"
  data: "0xa6b84e3100000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f00bfaabff4e6a3ec63f661e0af645efc2d216c25efd0da50433a68801a93ee373d4e3b3302f770d26e99671759c0014b754b7eb86bfd7f93d2794e30a9a66de1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  reverts_with: access signature invalid
  says: a purchase signed by a test key is refused while the network config names the real access authority
  for:
  - what
  - evidence-1
- id: forge-test
  call: "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31"
  data: "0xa6b84e3100000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f00bfaabff4e6a3ec63f661e0af645efc2d216c25efd0da50433a68801a93ee373d4e3b3302f770d26e99671759c0014b754b7eb86bfd7f93d2794e30a9a66de1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  override:
    "0x054697a09718da76ba0795cfc17f744d4371dc7d":
      stateDiff:
        "0x0000000000000000000000000000000000000000000000000000000000000069": "0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  reverts_with: purchase under minimum
  says: with the test key as access authority the same signature passes every access guard and the call reaches the purchase amount check
  for:
  - what
  - justification
  - evidence-1
- id: authority-slot
  storage: "0x054697a09718da76ba0795cfc17f744d4371dc7d"
  slot: 105
  is: "0x00000000000000000000000002fdcc7ceff66fb4871027001de8a7e89e84baac"
  says: slot 105 of the network config holds the access authority the override replaces
  for:
  - what
  - notes
- id: authority-nonce
  nonce: "0x02fdcc7ceff66fb4871027001de8a7e89e84baac"
  is: 0
  says: the access authority has sent no transaction
  for:
  - notes
- id: end-sale
  call: "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31"
  data: "0x826b90f2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000038a0a3dfc0db830e47c8a55d9962a43c98660a690010613a3ae03da19b6b1b9402c2b14ab23822fc5ab1e421a5a9eeb9a94dd23800000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000009184e72a000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000000000000000000000000000000000067ed5e10000000000000000000000000000000000000000000000000000000006b234580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000035697066733a2f2f516d52476a544c634e745a4567724744555873374d6d78454a456a556b526233374546596168754c486e78784a660000000000000000000000"
  from: "0x38a0a3dfc0db830e47c8a55d9962a43c98660a69"
  is: "0x"
  says: the sale owner can call update with the same config and an end time one second after the block
  for:
  - action
  - justification
  - what
- id: owner-code
  code: "0x38a0a3dfc0db830e47c8a55d9962a43c98660a69"
  is: empty
  says: the sale owner has no code
  for:
  - action
  - justification
- id: owner-nonce
  nonce: "0x38a0a3dfc0db830e47c8a55d9962a43c98660a69"
  min: 310
  says: the sale owner has sent at least 310 transactions
  for:
  - action
  - justification
- id: sibling-open
  call: "0xd29576c3f6dcb3047d13d821f30e90d82a5cbe7c"
  fn: isOpen()(bool)
  is: true
  says: the other clone named in the notes is also open at the block
  for:
  - notes
- id: forge-real-token
  call: "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31"
  data: "0xb4215207000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000038d7ea4c6800000000000000000000000000000000000000000000000000000000000f486570000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f00bfaabff4e6a3ec63f661e0af645efc2d216c25efd0da50433a68801a93ee373d4e3b3302f770d26e99671759c0014b754b7eb86bfd7f93d2794e30a9a66de1b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  reverts_with: access signature invalid
  says: buyWithToken with a test-key access signature is refused too
  for:
  - what
  - evidence-1
  - notes
- id: endtime-slot
  storage: "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31"
  slot: 214
  is: 1854892560
  says: slot 214 holds the sale's end time
  for:
  - notes
- id: stays-closed
  call: "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31"
  data: "0x826b90f2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000038a0a3dfc0db830e47c8a55d9962a43c98660a690010613a3ae03da19b6b1b9402c2b14ab23822fc5ab1e421a5a9eeb9a94dd23800000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000009184e72a000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000000000000000000000000000000000067ed5e10000000000000000000000000000000000000000000000000000000006b234580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000035697066733a2f2f516d52476a544c634e745a4567724744555873374d6d78454a456a556b526233374546596168754c486e78784a660000000000000000000000"
  from: "0x38a0a3dfc0db830e47c8a55d9962a43c98660a69"
  override:
    "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31":
      stateDiff:
        "0x00000000000000000000000000000000000000000000000000000000000000d6": "0x0000000000000000000000000000000000000000000000000000000067e30000"
  reverts_with: 'sale is over: cannot upate'
  says: with the stored end time (slot 214) set before the block, the owner's update reverts, so an ended sale cannot be reopened
  for:
  - notes
  - action
- id: nonowner-update
  call: "0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31"
  data: "0x826b90f2000000000000000000000000000000000000000000000000000000000000002000000000000000000000000038a0a3dfc0db830e47c8a55d9962a43c98660a690010613a3ae03da19b6b1b9402c2b14ab23822fc5ab1e421a5a9eeb9a94dd23800000000000000000000000000000000000000000000000000038d7ea4c68000000000000000000000000000000000000000000000000000000009184e72a000000000000000000000000000000000000000000000000000000000e8d4a510000000000000000000000000000000000000000000000000000000000067ed5e10000000000000000000000000000000000000000000000000000000006b234580000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000035697066733a2f2f516d52476a544c634e745a4567724744555873374d6d78454a456a556b526233374546596168754c486e78784a660000000000000000000000"
  from: "0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  reverts_with: 'Ownable: caller is not the owner'
  says: the same update from another account reverts
  for:
  - justification
  - action
- id: netcfg-in-code
  bytecode: "0x08299e0fa3eb142122a8a7973888b0c990b097f8"
  has: 054697a09718da76ba0795cfc17f744d4371dc7d
  says: the network config address is written into the implementation's code
  for:
  - notes
- id: userlimit
  source: "0x08299e0fa3eb142122a8a7973888b0c990b097f8"
  file: contracts/sale/v4/FlatPriceSale.sol
  lines:
  - 485
  - 489
  has: '"purchase exceeds your limit"'
  says: _execute caps the buyer's total at the signed userLimit
  for:
  - notes
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA access check (AccessVerifier.sol:23-26) with authority from a config whose initialize reverts; forge-test passes access guards; isOpen true, owner update ends it"
  claims: "29f324572e5e1033cacaba128484e162cd71e8b55ef3f365314bc59a095672cf"
related: [flatpricesale-v-4-0-d29576c3-signer-upgrade-only, flatpricesale-v-4-0-d29576c3-access-signer]
---

## What happens

This sale lets a wallet buy only with an access signature from the access authority a shared network config names. A quantum attacker with that key could sign access for any wallet and limit, skipping KYC, but still pays the sale price. The sale is open until October 2028 and holds no USDC or USDT.

## Evidence

- [canAccessSale](https://etherscan.io/address/0x08299e0fa3eb142122a8a7973888b0c990b097f8#code) recovers the buyer's signature with ECDSA and requires the config's access authority.
- The [network config](https://etherscan.io/address/0x054697a09718da76ba0795cfc17f744d4371dc7d#code) sets the access authority in initialize, which cannot run again; its timelock can upgrade it. The sale's owner can end the sale.
- The [sale](https://etherscan.io/address/0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31) is open at block 26,647,000, holds no USDC or USDT, and has recorded no purchase.

## Reviewer notes

### Mechanism

The address is a minimal clone of FlatPriceSale_v_4_0 (0x08299e0f). buyWithToken and buyWithNative carry canAccessSale (FlatPriceSale.sol 239-269): the buyer must be an EOA (245), and verifyAccessSignature (247-248) checks networkConfig.getAccessAuthorityAddress(). AccessVerifier.sol (23-26) recovers the signature with ECDSA.recover over the eth-signed hash of (sale, buyer, userLimit, expiresAt) and requires the recovered address to equal the access authority, before expires_at. _execute caps the buyer's total at the signed userLimit (485-489). A forged signature admits a purchase at the sale's price, paid from the buyer's own token or ETH (528). networkConfig is written into the implementation's code: 0x054697a0, a transparent proxy of NetworkConfig (0x440f2f5f) whose accessAuthorityAddress is set in initialize, which reverts when called again. The proxy's admin is a TimelockController proxy (0x52c26369, implementation 0x8d1fa828) with a 172,800-second delay; the EOA 0x132c50a3 holds its admin role (which administers the proposer role) and its executor role, so a new NetworkConfig can be scheduled and installed after 2 days. The access authority 0x02fdcc7c is an EOA that has sent no transaction. The sale owner 0x38a0a3df can update the sale config with update (704-712) while the sale has not ended (288-291), including its end time, and is also its recipient. Token payments stay in the clone until anyone sweeps them to the recipient (528, 726).

### Checks

- Header facts: this address alone, at block 26,647,000; 48 addresses run this code. value.usd is 0 at the block; whose stays empty.
- Ruled out: a purchase without the signature: buyWithNative and buyWithToken both refuse a test-key access signature at the block.
- ERC-1271: verifyAccessSignature compares the ECDSA.recover result with the authority (23-26), and the authority has no code.
- Ruled out: funds at stake today: no USDC or USDT held and no purchase recorded.
- Forgery: with the network config's access authority slot (105) overridden to a test key, a buyWithNative call signed by that key passes every access guard and stops only at the purchase minimum (no ETH sent); the same call against the real authority reverts with access signature invalid.
- Fix by one operator: the sale owner (no code, a sending history) can call update with an end time one second after the block, and another account cannot; with the stored end time (slot 214) moved before the block, the owner's update reverts (288-291).
- Ruled out: a closed sale: isOpen is true; end time 1854892560 (2028-10-11).
- Family: 48 addresses run this code; 0xd29576c3 is the other clone open at the block and has its own card.

### History

- 2026-12-17: filed from discover task #3241 at block 26,647,000.
- 2026-12-17: confirmed for #3272 by parithosh:01a25a43-beea.
