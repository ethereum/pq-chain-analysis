---
id: flatpricesale-v-4-0-d29576c3-signer-upgrade-only
format: 2
title: Token sale stops selling if its access signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the purchase and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd29576c3f6dcb3047d13d821f30e90d82a5cbe7c'
  name: FlatPriceSale_v_4_0
  code: verified
  code_url: https://etherscan.io/address/0x08299e0fa3eb142122a8a7973888b0c990b097f8#code
  proxy_of: '0x08299e0fa3eb142122a8a7973888b0c990b097f8'
  copies: 1
  upgradeable: 'no'
  admin: '0xf9e6ac3d391408784a2e6f7036048d5023366d21'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before the access signer's account takes real code, upgrade the shared network config so it returns a new
  signer key.
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xd29576c3f6dcb3047d13d821f30e90d82a5cbe7c']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/118ace45042b21fd0e748db4dd0ded719c92117c/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: clone
  bytecode: '0xd29576c3f6dcb3047d13d821f30e90d82a5cbe7c'
  has: 7308299e0fa3eb142122a8a7973888b0c990b097f85af4
  says: the address is a minimal clone delegating to the FlatPriceSale_v_4_0 implementation
  for:
  - notes
- id: recover
  source: '0x08299e0fa3eb142122a8a7973888b0c990b097f8'
  file: contracts/utilities/AccessVerifier.sol
  lines:
  - 23
  - 26
  has: 'address signer = ECDSA.recover(ethSignedMessageHash, signature); // TODO: use custom error objects with
    a revert statement require(signer == accessAuthorityAddress, "access signature invalid");'
  says: the access signature is recovered with ECDSA and must equal the access authority
  for:
  - evidence-1
  - justification
  - what
- id: authority-src
  source: '0x08299e0fa3eb142122a8a7973888b0c990b097f8'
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
  source: '0x08299e0fa3eb142122a8a7973888b0c990b097f8'
  file: contracts/sale/v4/FlatPriceSale.sol
  line: 583
  has: canAccessSale(userLimit, expiresAt, signature)
  says: buyWithToken requires the access signature
  for:
  - evidence-1
  - what
- id: gated-native
  source: '0x08299e0fa3eb142122a8a7973888b0c990b097f8'
  file: contracts/sale/v4/FlatPriceSale.sol
  line: 650
  has: canAccessSale(userLimit, expiresAt, signature)
  says: buyWithNative requires the access signature
  for:
  - evidence-1
  - what
- id: netcfg
  call: '0xd29576c3f6dcb3047d13d821f30e90d82a5cbe7c'
  fn: networkConfig()(address)
  is: '0x054697a09718da76ba0795cfc17f744d4371dc7d'
  says: the sale reads its access authority from the shared network config 0x054697a0
  for:
  - what
- id: authority
  call: '0x054697a09718da76ba0795cfc17f744d4371dc7d'
  fn: getAccessAuthorityAddress()(address)
  is: '0x02fdcc7ceff66fb4871027001de8a7e89e84baac'
  says: the access authority is 0x02fdcc7c
  for:
  - what
- id: authority-eoa
  code: '0x02fdcc7ceff66fb4871027001de8a7e89e84baac'
  is: empty
  says: the access authority has no code today
  for:
  - notes
- id: cfg-set
  source: '0x440f2f5f6946147c452770d3a33eace87b45f085'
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
  call: '0x054697a09718da76ba0795cfc17f744d4371dc7d'
  fn: initialize(address,address,address,uint256,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - 1
  - '0x0000000000000000000000000000000000000001'
  reverts_with: 'Initializable: contract is already initialized'
  says: the network config cannot be initialized again
  for:
  - evidence-2
  - justification
  - what
- id: cfg-impl
  storage: '0x054697a09718da76ba0795cfc17f744d4371dc7d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000440f2f5f6946147c452770d3a33eace87b45f085'
  says: the network config proxy runs NetworkConfig at 0x440f2f5f
  for:
  - action
  - evidence-2
- id: cfg-admin
  storage: '0x054697a09718da76ba0795cfc17f744d4371dc7d'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000052c263698b5b11aacaf0f74333dc921b26ffa5b7'
  says: the network config proxy's admin is the timelock 0x52c26369
  for:
  - action
  - evidence-2
  - justification
  - what
- id: proxy-upgrade
  source: '0x054697a09718da76ba0795cfc17f744d4371dc7d'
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
  storage: '0x52c263698b5b11aacaf0f74333dc921b26ffa5b7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008d1fa828e0b99f2cd9bec6c51ff11e97b502db8a'
  says: the admin runs the TimelockController at 0x8d1fa828
  for:
  - evidence-2
- id: tl-delay
  call: '0x52c263698b5b11aacaf0f74333dc921b26ffa5b7'
  fn: getMinDelay()(uint256)
  is: 172800
  says: the timelock waits 172,800 seconds, 2 days
  for:
  - evidence-2
- id: tl-admin
  call: '0x52c263698b5b11aacaf0f74333dc921b26ffa5b7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x5f58e3a2316349923ce3780f8d587db2d72378aed66a8261c916544fa6846ca5'
  - '0x132c50a3d9439a21cc8bfadeeac06045db3a29a7'
  is: true
  says: 0x132c50a3 holds the timelock's admin role
  for:
  - action
- id: tl-proposer-admin
  source: '0x8d1fa828e0b99f2cd9bec6c51ff11e97b502db8a'
  file: '@openzeppelin/contracts-upgradeable/governance/TimelockControllerUpgradeable.sol'
  line: 91
  has: _setRoleAdmin(PROPOSER_ROLE, TIMELOCK_ADMIN_ROLE);
  says: the timelock's admin role grants the proposer role
  for:
  - notes
- id: tl-executor
  call: '0x52c263698b5b11aacaf0f74333dc921b26ffa5b7'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63'
  - '0x132c50a3d9439a21cc8bfadeeac06045db3a29a7'
  is: true
  says: 0x132c50a3 holds the timelock's executor role
  for:
  - notes
- id: tl-admin-live
  nonce: '0x132c50a3d9439a21cc8bfadeeac06045db3a29a7'
  min: 278
  says: the timelock's admin is an account that has sent 278 transactions
  for:
  - action
- id: open
  call: '0xd29576c3f6dcb3047d13d821f30e90d82a5cbe7c'
  fn: isOpen()(bool)
  is: true
  says: the sale is open at the block
  for:
  - what
- id: config
  call: '0xd29576c3f6dcb3047d13d821f30e90d82a5cbe7c'
  fn: config()(address,bytes32,uint256,uint256,uint256,uint256,uint256,uint256,string)
  is:
  - '0xf9e6ac3d391408784a2e6f7036048d5023366d21'
  - '0xd3ac72e7be0812f669e020a95446644d0a0e9272c2796f0d3427aa4ee5d28d6e'
  - 1000000000000
  - 50000000000
  - 1000000
  - 1735725600
  - 1830333600
  - 0
  - ipfs://QmYgxF5UPfJ5K6S5QTiuKVs3pXHokPj4oXch1anwP89UQz
  says: the recipient is 0xf9e6ac3d and the sale ends at 1830333600 (2028-01-01)
  for:
  - what
  - whose
- id: metrics
  call: '0xd29576c3f6dcb3047d13d821f30e90d82a5cbe7c'
  fn: metrics()(uint256,uint256,uint256)
  is:
  - 0
  - 0
  - 0
  says: no purchase has been recorded
  for:
  - what
- id: owner
  call: '0xd29576c3f6dcb3047d13d821f30e90d82a5cbe7c'
  fn: owner()(address)
  is: '0xf9e6ac3d391408784a2e6f7036048d5023366d21'
  says: the sale's owner is also its recipient
  for:
  - whose
- id: proceeds-in
  source: '0x08299e0fa3eb142122a8a7973888b0c990b097f8'
  file: contracts/sale/v4/FlatPriceSale.sol
  line: 528
  has: token.safeTransferFrom(_msgSender(), address(this), quantity - fee);
  says: token payments are kept in the sale
  for:
  - whose
- id: sweep
  source: '0x08299e0fa3eb142122a8a7973888b0c990b097f8'
  file: contracts/sale/v4/FlatPriceSale.sol
  line: 726
  has: token.safeTransfer(config.recipient, amount);
  says: what the sale holds is swept to the sale's recipient
  for:
  - whose
- id: "who-sends"
  source: "0x08299e0fa3eb142122a8a7973888b0c990b097f8"
  file: "contracts/sale/v4/FlatPriceSale.sol"
  line: 620
  has: "uint256 feeLevel = feeLevelJudge.getFeeLevel(_msgSender());"
  says: "buyWithToken acts for its sender: buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d29576c3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A sale clone (FlatPriceSale v4.0) whose sale is open at the block (ends 2028-01-01): its access
    signature is checked against the signer in the shared NetworkConfig, which only initialize writes, so no function
    replaces it; only an upgrade of NetworkConfig through its timelock does. Moved from rotate-signer-before-migrating
    to signer-upgrade-only (PQ-17), INFORMATIONAL. The refuter agreed and noted the timelock''s ProxyAdmin is owned
    by one live EOA that is also the timelock''s admin and executor. The other open clone, 0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31
    (same code and config, ends 2028-10-12), is its copy, listed on the task.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: canAccessSale (FlatPriceSale.sol:239-248) gates both buy paths on ECDSA recovery equal to the NetworkConfig authority, set only in initialize; no unsigned path or 1271 exists."
  claims: "cedd996b59c06fd47f3dbb0efaed88770c3bfab2b4b21a29fba8d571a79896ab"
related: []
---

## What happens

Every purchase in this sale needs an ECDSA signature from the access signer that a shared network config names. If that signer's account takes real code, purchases fail until the config is upgraded. Buyers cannot make it vouch. The sale is open until 2028 and has had no purchase yet.

## Evidence

- [canAccessSale](https://etherscan.io/address/0x08299e0fa3eb142122a8a7973888b0c990b097f8#code) recovers the buyer's access signature and requires it to match the network config's access authority.
- The [network config](https://etherscan.io/address/0x054697a09718da76ba0795cfc17f744d4371dc7d#code) sets the access authority only when initialized; a new one needs an upgrade by its timelock, which waits 2 days.

## Reviewer notes

### Mechanism

The address is a minimal clone of FlatPriceSale_v_4_0 (0x08299e0f). buyWithToken and buyWithNative carry canAccessSale, which calls verifyAccessSignature with networkConfig.getAccessAuthorityAddress(): ECDSA.recover over (sale, buyer, userLimit, expiresAt) must equal that address. networkConfig is immutable in the implementation: 0x054697a0, a transparent proxy of NetworkConfig (0x440f2f5f) whose accessAuthorityAddress is written only by initialize, already run. The proxy's admin is a TimelockController proxy (0x52c26369, implementation 0x8d1fa828) with a 172,800-second delay; the EOA 0x132c50a3 holds its admin role (which administers the proposer role) and its executor role, so a new NetworkConfig can be scheduled and installed after 2 days. The access authority 0x02fdcc7c is an EOA that has sent no transaction. Token payments stay in the clone until anyone sweeps them to the recipient, which is the sale's owner. Amended text: buyers need the key's signature and lose the purchase when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Holds at the block: no ETH; no token was ever sent to it.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: direct-path: no purchase without the signature; _execute, which records a purchase, is reached only from buyWithToken and buyWithNative, both gated by canAccessSale.
- Ruled out: setter: the clone's owner can change the sale config with update, not the signer; networkConfig is immutable in the implementation; NetworkConfig has no setter for the access authority, and its owner 0xb4b95fc4 has no function that changes it.
- Ruled out: erc1271: verifyAccessSignature uses ECDSA.recover only; no code-size branch or ERC-1271 call.
- Ruled out: breaks-by-itself: ECDSA.recover calls the precompile with all remaining gas; ETH leaves by sendValue, call or the pull-payment escrow, none at 2,300 gas.
- Ruled out: path-closed: the sale is open (isOpen true, end time 1830333600, 2028-01-01); nothing has been bought, and it holds nothing.
- Ruled out: copies: 0x0bc0208e2ec5b344e9e0478f6a769a12656e3d31 runs the same code with the same network config and is also open; 0x05d98574 ran it but its sale ended.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: #6034: a check reads what it holds.
