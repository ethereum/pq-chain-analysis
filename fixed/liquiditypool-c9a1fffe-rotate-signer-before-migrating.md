---
id: liquiditypool-c9a1fffe-rotate-signer-before-migrating
format: 2
title: Pool swaps stop if its maintainer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the maintainer moves its account to real code; the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  name: LiquidityPool
  code: verified
  code_url: https://etherscan.io/address/0xa23d758a45cdcee8ec69585ccff0f47e41edbf52#code
  proxy_of: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  copies: 1
  upgradeable: 'yes'
  admin: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the maintainer with setMaintainer before moving the maintainer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  file: contracts/LiquidityPool.sol
  lines:
  - 661
  - 662
  has: if (signer != maintainer) revert InvalidSignature();
  says: the swap check recovers the maintainer's signature with ECDSA and reverts unless it matches the stored maintainer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-fee
  source: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  file: contracts/LiquidityPool.sol
  lines:
  - 687
  - 688
  has: address signer = ECDSA.recover(_hashTypedDataV4(structHash), maintainerSig);
  says: the swap-with-fee check used by singleChainSwap does the same
  for:
  - evidence-1
  - what
- id: len65
  source: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 60
  has: if (signature.length == 65) {
  says: ECDSA.recover accepts only a 65-byte signature
  for:
  - what
- id: no1271
  selector: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation's code never asks ERC-1271
  for:
  - notes
- id: swap-paths
  source: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  file: contracts/LiquidityPool.sol
  line: 307
  has: _executeSwapWithFee(params, maintainerSig, msg.sender, executionFeeNative);
  says: singleChainSwap goes through the maintainer check
  for:
  - notes
- id: maint
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  fn: maintainer()(address)
  is: '0x6228ab40e809d3077667630b622a4a44a2dd8919'
  says: the stored maintainer at the block
  for:
  - evidence-1
  - what
- id: maint-code
  code: '0x6228ab40e809d3077667630b622a4a44a2dd8919'
  is: empty
  says: the maintainer's account has no code at the block
  for:
  - what
- id: setmaint
  source: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  file: contracts/LiquidityPool.sol
  lines:
  - 179
  - 180
  has: function setMaintainer(address newMaintainer) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: the default admin role can replace the maintainer
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: admin-count
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the default admin role has one member
  for:
  - admin
  - evidence-2
  - justification
  - what
- id: admin-member
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  says: the default admin
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: admin-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  is: empty
  says: the default admin is an account with no code
  for:
  - notes
- id: upgrade-auth
  source: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  file: contracts/LiquidityPool.sol
  lines:
  - 785
  - 787
  has: internal override onlyRole(UPGRADER_ROLE) {}
  says: upgrades need UPGRADER_ROLE
  for:
  - admin
- id: upg-count
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  is: 0
  says: UPGRADER_ROLE has no member at the block
  for:
  - notes
- id: upg-admin
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x189ab7a9244df0848122154315af71fe140f3db0fe014031783b0946b8c9d2e3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin role administers UPGRADER_ROLE
  for:
  - admin
- id: pauser-count
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a'
  is: 0
  says: PAUSER_ROLE has no member at the block
  for:
  - notes
- id: paused
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  fn: paused()(bool)
  is: false
  says: the pool is not paused
  for:
  - what
- id: notpaused-guard
  source: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  file: contracts/LiquidityPool.sol
  line: 301
  has: ) external payable nonReentrant whenNotPaused {
  says: singleChainSwap runs only while not paused
  for:
  - notes
- id: init-disabled
  storage: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0xffffffffffffffff'
  says: the implementation's initializers are disabled
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  is: 0
  says: the pool holds no ETH
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  is: 0
  says: the pool holds no USDC
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  is: 0
  says: the pool holds no USDT
  for:
  - notes
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  is: 0
  says: the pool holds no WETH
  for:
  - notes
- id: r-maint-slot
  storage: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  slot: '0x1'
  is: '0x6228ab40e809d3077667630b622a4a44a2dd8919'
  says: storage slot 1 of the proxy holds the maintainer the swap check compares with
  for:
  - notes
- id: r-setmaint-line
  source: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  file: contracts/LiquidityPool.sol
  lines:
  - 179
  - 181
  has: maintainer = newMaintainer;
  says: setMaintainer writes the maintainer variable that lines 662 and 688 compare with
  for:
  - notes
- id: r-setmaint-admin
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  data: '0x13ea5d290000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  is: 0x
  says: setMaintainer called by the default admin succeeds at the block
  for:
  - action
  - what
- id: r-setmaint-other
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  data: '0x13ea5d290000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  from: '0xb78eb3fbb5a74cc002b54e8d4758fd0839d3b787'
  reverts_with: '0xe2517d3f'
  says: setMaintainer from the cross-chain manager reverts AccessControlUnauthorizedAccount
  for:
  - what
- id: r-swap-oldkey
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  data: '0x3578077a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004153ce8dd2e104bede1294d26f16b1f0d82966ce3c0f0702e7f301cd97f9502dad3fe82411648862d51c3625a93fe56fd32b96111f1338592d6354f30232e8ffca1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8baa579f'
  says: a zero-amount USDC to USDT singleChainSwap signed by a key other than the maintainer reverts InvalidSignature
  for:
  - notes
- id: r-swap-newkey
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  data: '0x3578077a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000001000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000713fb300000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004153ce8dd2e104bede1294d26f16b1f0d82966ce3c0f0702e7f301cd97f9502dad3fe82411648862d51c3625a93fe56fd32b96111f1338592d6354f30232e8ffca1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0xdf17e316000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: with the maintainer slot set to the signing key, the same swap passes the signature check and reverts NotWhitelisted(USDC)
  for:
  - action
- id: r-wl-line
  source: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  file: contracts/LiquidityPool.sol
  lines:
  - 696
  - 697
  has: if (!isWhitelisted[params.tokenIn]) revert NotWhitelisted(params.tokenIn);
  says: every swap reverts unless both tokens are whitelisted
  for:
  - what
- id: r-wl-usdc
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  fn: isWhitelisted(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: false
  says: USDC is not whitelisted
  for:
  - what
- id: r-wl-usdt
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  fn: isWhitelisted(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: false
  says: USDT is not whitelisted
  for:
  - notes
- id: r-wl-weth
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  fn: isWhitelisted(address)(bool)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  is: false
  says: WETH is not whitelisted
  for:
  - notes
- id: r-dec-usdc
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  fn: tokenDecimals(address)(uint8)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: 0
  says: setupToken was never run for USDC (it would store its decimals)
  for:
  - notes
- id: r-setup-line
  source: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  file: contracts/LiquidityPool.sol
  lines:
  - 192
  - 205
  has: isWhitelisted[token] = status;
  says: 'setupToken, open to POOL_MANAGER_ROLE, sets the whitelist: the setter that can reopen swaps'
  for:
  - what
- id: r-pm-count
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x6077685936c8169d09204a1d97db12e41713588c38e1d29a61867d3dcee98aff'
  is: 1
  says: POOL_MANAGER_ROLE has one member
  for:
  - what
- id: r-pm-member
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x6077685936c8169d09204a1d97db12e41713588c38e1d29a61867d3dcee98aff'
  - 0
  is: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  says: the pool manager is 0x49a6922a
  for:
  - what
- id: r-pm-admin
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x6077685936c8169d09204a1d97db12e41713588c38e1d29a61867d3dcee98aff'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the default admin administers POOL_MANAGER_ROLE and can grant it
  for:
  - what
- id: r-maint-nonce
  nonce: '0x6228ab40e809d3077667630b622a4a44a2dd8919'
  is: 0
  says: the maintainer key has never sent a transaction (presumed live)
  for:
  - notes
- id: r-no1271
  selector: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation never asks ERC-1271
  for:
  - notes
- id: r-len65
  source: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 60
  has: if (signature.length == 65) {
  says: only a 65-byte signature can pass
  for:
  - notes
- id: r-impl
  storage: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  says: the proxy runs the implementation whose source is read
  for:
  - notes
- id: r-paused
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  fn: paused()(bool)
  is: false
  says: the pool is not paused
  for:
  - notes
- id: r-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  is: 0
  says: no ETH
  for:
  - notes
- id: r-admin-count
  call: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the default admin role has one member at the block
  for:
  - notes
- id: b-proxy-before
  code: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  at: 23746107
  is: empty
  says: the pool had no code before block 23,746,108, so it emitted nothing earlier
  for:
  - what
- id: b-admin-code0
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23746107
  is: empty
  says: the default admin had no code before the pool existed
  for:
  - what
- id: b-init
  storage: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the pool is initialized, so initialize cannot grant roles again
  for:
  - what
- id: b-grant-line
  source: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 142
  has: function grantRole(bytes32 role, address account) public virtual onlyRole(getRoleAdmin(role)) {
  says: a role is granted only by a holder of its admin role
  for:
  - what
- id: b-emit-line
  source: '0xa23d758a45cdcee8ec69585ccff0f47e41edbf52'
  file: contracts/LiquidityPool.sol
  lines:
  - 205
  - 211
  has: emit TokenSetup(token, status, tokenDecimals[token], X, Y, Z, protocolFee);
  says: setupToken emits TokenSetup whenever it writes the whitelist
  for:
  - what
- id: b-safe-n0
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  fn: nonce()(uint256)
  at: 23746767
  is: 0
  says: the pool manager Safe had executed nothing before it got the role
  for:
  - what
- id: b-safe-m0
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  data: '0xcc2f84520000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a'
  at: 23746767
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the pool manager Safe had no module before it got the role
  for:
  - what
- id: b-safe-nend
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  fn: nonce()(uint256)
  is: 10
  says: the pool manager Safe has executed 10 transactions by the block
  for:
  - what
- id: b-admin-nend
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  is: 59
  says: the default admin has sent 59 transactions by the block
  for:
  - what
- id: b-g1-da
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23746108
  to: 23748108
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000b8525f484ce5ddbe39ccee1ee084a3df235520e'
  count: 1
  says: the default admin role was granted once in the first window, to 0x0b8525f4
  for:
  - what
- id: b-g1-pm
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23746108
  to: 23748108
  topics:
  - '0x6077685936c8169d09204a1d97db12e41713588c38e1d29a61867d3dcee98aff'
  - '0x00000000000000000000000049a6922a9eb69ead298339cc2f58d755f338df2b'
  count: 1
  says: the pool manager role was granted once in the first window, to 0x49a6922a
  for:
  - what
- id: b-g1-rm
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23746108
  to: 23748108
  topics:
  - '0xa0121e0c2fe71ea0a4b5d0acb929c8e4e72578ecf3cce9464d4349280bc171d2'
  - '0x000000000000000000000000cd941d7f0c458e7fc4b176671d1f6b8b5d401f0a'
  count: 1
  says: the routing module role was granted once in the first window, to 0xcd941d7f
  for:
  - what
- id: b-g1-ccm
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23746108
  to: 23748108
  topics:
  - '0x3d0ceed088567eb1d2a7213f96f831bc48c54e8a5bc4bb0b083f21375ae4014a'
  - '0x000000000000000000000000b78eb3fbb5a74cc002b54e8d4758fd0839d3b787'
  count: 1
  says: the cross-chain manager role was granted once in the first window, to 0xb78eb3fb
  for:
  - what
- id: b-a1-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23746107
  is: 1
  says: admin nonce 1 before window 1
  for:
  - what
- id: b-a1-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23748108
  is: 11
  says: admin nonce 11 at the end of window 1
  for:
  - what
- id: b-a1-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23748108
  is: empty
  says: the admin has no code or delegation at the end of window 1
  for:
  - what
- id: b-a1-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23746108
  to: 23748108
  count: 4
  says: 4 role grants by the pool in admin window 1
  for:
  - what
- id: b-a2-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23768299
  is: 11
  says: admin nonce 11 before window 2
  for:
  - what
- id: b-a2-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23770300
  is: 18
  says: admin nonce 18 at the end of window 2
  for:
  - what
- id: b-a2-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23770300
  is: empty
  says: the admin has no code or delegation at the end of window 2
  for:
  - what
- id: b-a2-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23768300
  to: 23770300
  count: 0
  says: 0 role grants by the pool in admin window 2
  for:
  - what
- id: b-a3-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23776350
  is: 18
  says: admin nonce 18 before window 3
  for:
  - what
- id: b-a3-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23778351
  is: 20
  says: admin nonce 20 at the end of window 3
  for:
  - what
- id: b-a3-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23778351
  is: empty
  says: the admin has no code or delegation at the end of window 3
  for:
  - what
- id: b-a3-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23776351
  to: 23778351
  count: 0
  says: 0 role grants by the pool in admin window 3
  for:
  - what
- id: b-a4-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23790506
  is: 20
  says: admin nonce 20 before window 4
  for:
  - what
- id: b-a4-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23792507
  is: 21
  says: admin nonce 21 at the end of window 4
  for:
  - what
- id: b-a4-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23792507
  is: empty
  says: the admin has no code or delegation at the end of window 4
  for:
  - what
- id: b-a4-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23790507
  to: 23792507
  count: 0
  says: 0 role grants by the pool in admin window 4
  for:
  - what
- id: b-a5-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23797287
  is: 21
  says: admin nonce 21 before window 5
  for:
  - what
- id: b-a5-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23799288
  is: 26
  says: admin nonce 26 at the end of window 5
  for:
  - what
- id: b-a5-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23799288
  is: empty
  says: the admin has no code or delegation at the end of window 5
  for:
  - what
- id: b-a5-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23797288
  to: 23799288
  count: 0
  says: 0 role grants by the pool in admin window 5
  for:
  - what
- id: b-a6-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23841102
  is: 26
  says: admin nonce 26 before window 6
  for:
  - what
- id: b-a6-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23843103
  is: 29
  says: admin nonce 29 at the end of window 6
  for:
  - what
- id: b-a6-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23843103
  is: empty
  says: the admin has no code or delegation at the end of window 6
  for:
  - what
- id: b-a6-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23841103
  to: 23843103
  count: 0
  says: 0 role grants by the pool in admin window 6
  for:
  - what
- id: b-a7-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23912405
  is: 29
  says: admin nonce 29 before window 7
  for:
  - what
- id: b-a7-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23914406
  is: 31
  says: admin nonce 31 at the end of window 7
  for:
  - what
- id: b-a7-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23914406
  is: empty
  says: the admin has no code or delegation at the end of window 7
  for:
  - what
- id: b-a7-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23912406
  to: 23914406
  count: 0
  says: 0 role grants by the pool in admin window 7
  for:
  - what
- id: b-a8-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23925892
  is: 31
  says: admin nonce 31 before window 8
  for:
  - what
- id: b-a8-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23927893
  is: 34
  says: admin nonce 34 at the end of window 8
  for:
  - what
- id: b-a8-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23927893
  is: empty
  says: the admin has no code or delegation at the end of window 8
  for:
  - what
- id: b-a8-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23925893
  to: 23927893
  count: 0
  says: 0 role grants by the pool in admin window 8
  for:
  - what
- id: b-a9-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23982044
  is: 34
  says: admin nonce 34 before window 9
  for:
  - what
- id: b-a9-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23984045
  is: 37
  says: admin nonce 37 at the end of window 9
  for:
  - what
- id: b-a9-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23984045
  is: empty
  says: the admin has no code or delegation at the end of window 9
  for:
  - what
- id: b-a9-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23982045
  to: 23984045
  count: 0
  says: 0 role grants by the pool in admin window 9
  for:
  - what
- id: b-a10-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23984251
  is: 37
  says: admin nonce 37 before window 10
  for:
  - what
- id: b-a10-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23986252
  is: 38
  says: admin nonce 38 at the end of window 10
  for:
  - what
- id: b-a10-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23986252
  is: empty
  says: the admin has no code or delegation at the end of window 10
  for:
  - what
- id: b-a10-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23984252
  to: 23986252
  count: 0
  says: 0 role grants by the pool in admin window 10
  for:
  - what
- id: b-a11-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23988543
  is: 38
  says: admin nonce 38 before window 11
  for:
  - what
- id: b-a11-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23990544
  is: 43
  says: admin nonce 43 at the end of window 11
  for:
  - what
- id: b-a11-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23990544
  is: empty
  says: the admin has no code or delegation at the end of window 11
  for:
  - what
- id: b-a11-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23988544
  to: 23990544
  count: 0
  says: 0 role grants by the pool in admin window 11
  for:
  - what
- id: b-a12-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23995020
  is: 43
  says: admin nonce 43 before window 12
  for:
  - what
- id: b-a12-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23997021
  is: 47
  says: admin nonce 47 at the end of window 12
  for:
  - what
- id: b-a12-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 23997021
  is: empty
  says: the admin has no code or delegation at the end of window 12
  for:
  - what
- id: b-a12-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23995021
  to: 23997021
  count: 0
  says: 0 role grants by the pool in admin window 12
  for:
  - what
- id: b-a13-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24037975
  is: 47
  says: admin nonce 47 before window 13
  for:
  - what
- id: b-a13-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24039976
  is: 49
  says: admin nonce 49 at the end of window 13
  for:
  - what
- id: b-a13-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24039976
  is: empty
  says: the admin has no code or delegation at the end of window 13
  for:
  - what
- id: b-a13-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 24037976
  to: 24039976
  count: 0
  says: 0 role grants by the pool in admin window 13
  for:
  - what
- id: b-a14-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24044897
  is: 49
  says: admin nonce 49 before window 14
  for:
  - what
- id: b-a14-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24046898
  is: 51
  says: admin nonce 51 at the end of window 14
  for:
  - what
- id: b-a14-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24046898
  is: empty
  says: the admin has no code or delegation at the end of window 14
  for:
  - what
- id: b-a14-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 24044898
  to: 24046898
  count: 0
  says: 0 role grants by the pool in admin window 14
  for:
  - what
- id: b-a15-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24082102
  is: 51
  says: admin nonce 51 before window 15
  for:
  - what
- id: b-a15-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24084103
  is: 53
  says: admin nonce 53 at the end of window 15
  for:
  - what
- id: b-a15-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24084103
  is: empty
  says: the admin has no code or delegation at the end of window 15
  for:
  - what
- id: b-a15-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 24082103
  to: 24084103
  count: 0
  says: 0 role grants by the pool in admin window 15
  for:
  - what
- id: b-a16-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24197640
  is: 53
  says: admin nonce 53 before window 16
  for:
  - what
- id: b-a16-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24199641
  is: 54
  says: admin nonce 54 at the end of window 16
  for:
  - what
- id: b-a16-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24199641
  is: empty
  says: the admin has no code or delegation at the end of window 16
  for:
  - what
- id: b-a16-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 24197641
  to: 24199641
  count: 0
  says: 0 role grants by the pool in admin window 16
  for:
  - what
- id: b-a17-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24224359
  is: 54
  says: admin nonce 54 before window 17
  for:
  - what
- id: b-a17-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24226360
  is: 55
  says: admin nonce 55 at the end of window 17
  for:
  - what
- id: b-a17-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24226360
  is: empty
  says: the admin has no code or delegation at the end of window 17
  for:
  - what
- id: b-a17-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 24224360
  to: 24226360
  count: 0
  says: 0 role grants by the pool in admin window 17
  for:
  - what
- id: b-a18-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24719663
  is: 55
  says: admin nonce 55 before window 18
  for:
  - what
- id: b-a18-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24721664
  is: 57
  says: admin nonce 57 at the end of window 18
  for:
  - what
- id: b-a18-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24721664
  is: empty
  says: the admin has no code or delegation at the end of window 18
  for:
  - what
- id: b-a18-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 24719664
  to: 24721664
  count: 0
  says: 0 role grants by the pool in admin window 18
  for:
  - what
- id: b-a19-n0
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24736469
  is: 57
  says: admin nonce 57 before window 19
  for:
  - what
- id: b-a19-n1
  nonce: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24738470
  is: 59
  says: admin nonce 59 at the end of window 19
  for:
  - what
- id: b-a19-code
  code: '0x0b8525f484ce5ddbe39ccee1ee084a3df235520e'
  at: 24738470
  is: empty
  says: the admin has no code or delegation at the end of window 19
  for:
  - what
- id: b-a19-rg
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 24736470
  to: 24738470
  count: 0
  says: 0 role grants by the pool in admin window 19
  for:
  - what
- id: b-s1-n0
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  fn: nonce()(uint256)
  at: 23746767
  is: 0
  says: Safe nonce 0 before window 1
  for:
  - what
- id: b-s1-n1
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  fn: nonce()(uint256)
  at: 23748768
  is: 1
  says: Safe nonce 1 at the end of window 1
  for:
  - what
- id: b-s1-mods
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  data: '0xcc2f84520000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a'
  at: 23748768
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the Safe has no module at the end of window 1
  for:
  - what
- id: b-s1-ts
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x41f8285f7881a89a0b491804ce80a8ea2c35c95afb9e0c0197c2618e54c5c983'
  from: 23746768
  to: 23748768
  count: 0
  says: no TokenSetup event in Safe window 1
  for:
  - what
- id: b-s2-n0
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  fn: nonce()(uint256)
  at: 23776329
  is: 1
  says: Safe nonce 1 before window 2
  for:
  - what
- id: b-s2-n1
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  fn: nonce()(uint256)
  at: 23778330
  is: 2
  says: Safe nonce 2 at the end of window 2
  for:
  - what
- id: b-s2-mods
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  data: '0xcc2f84520000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a'
  at: 23778330
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the Safe has no module at the end of window 2
  for:
  - what
- id: b-s2-ts
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x41f8285f7881a89a0b491804ce80a8ea2c35c95afb9e0c0197c2618e54c5c983'
  from: 23776330
  to: 23778330
  count: 0
  says: no TokenSetup event in Safe window 2
  for:
  - what
- id: b-s3-n0
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  fn: nonce()(uint256)
  at: 24240363
  is: 2
  says: Safe nonce 2 before window 3
  for:
  - what
- id: b-s3-n1
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  fn: nonce()(uint256)
  at: 24242364
  is: 3
  says: Safe nonce 3 at the end of window 3
  for:
  - what
- id: b-s3-mods
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  data: '0xcc2f84520000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a'
  at: 24242364
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the Safe has no module at the end of window 3
  for:
  - what
- id: b-s3-ts
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x41f8285f7881a89a0b491804ce80a8ea2c35c95afb9e0c0197c2618e54c5c983'
  from: 24240364
  to: 24242364
  count: 0
  says: no TokenSetup event in Safe window 3
  for:
  - what
- id: b-s4-n0
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  fn: nonce()(uint256)
  at: 24669457
  is: 3
  says: Safe nonce 3 before window 4
  for:
  - what
- id: b-s4-n1
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  fn: nonce()(uint256)
  at: 24671458
  is: 4
  says: Safe nonce 4 at the end of window 4
  for:
  - what
- id: b-s4-mods
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  data: '0xcc2f84520000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a'
  at: 24671458
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the Safe has no module at the end of window 4
  for:
  - what
- id: b-s4-ts
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x41f8285f7881a89a0b491804ce80a8ea2c35c95afb9e0c0197c2618e54c5c983'
  from: 24669458
  to: 24671458
  count: 0
  says: no TokenSetup event in Safe window 4
  for:
  - what
- id: b-s5-n0
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  fn: nonce()(uint256)
  at: 24993654
  is: 4
  says: Safe nonce 4 before window 5
  for:
  - what
- id: b-s5-n1
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  fn: nonce()(uint256)
  at: 24995655
  is: 5
  says: Safe nonce 5 at the end of window 5
  for:
  - what
- id: b-s5-mods
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  data: '0xcc2f84520000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a'
  at: 24995655
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the Safe has no module at the end of window 5
  for:
  - what
- id: b-s5-ts
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x41f8285f7881a89a0b491804ce80a8ea2c35c95afb9e0c0197c2618e54c5c983'
  from: 24993655
  to: 24995655
  count: 0
  says: no TokenSetup event in Safe window 5
  for:
  - what
- id: b-s6-n0
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  fn: nonce()(uint256)
  at: 25144252
  is: 5
  says: Safe nonce 5 before window 6
  for:
  - what
- id: b-s6-n1
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  fn: nonce()(uint256)
  at: 25146253
  is: 7
  says: Safe nonce 7 at the end of window 6
  for:
  - what
- id: b-s6-mods
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  data: '0xcc2f84520000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a'
  at: 25146253
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the Safe has no module at the end of window 6
  for:
  - what
- id: b-s6-ts
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x41f8285f7881a89a0b491804ce80a8ea2c35c95afb9e0c0197c2618e54c5c983'
  from: 25144253
  to: 25146253
  count: 0
  says: no TokenSetup event in Safe window 6
  for:
  - what
- id: b-s7-n0
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  fn: nonce()(uint256)
  at: 25172075
  is: 7
  says: Safe nonce 7 before window 7
  for:
  - what
- id: b-s7-n1
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  fn: nonce()(uint256)
  at: 25174076
  is: 10
  says: Safe nonce 10 at the end of window 7
  for:
  - what
- id: b-s7-mods
  call: '0x49a6922a9eb69ead298339cc2f58d755f338df2b'
  data: '0xcc2f84520000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000a'
  at: 25174076
  is: '0x000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  says: the Safe has no module at the end of window 7
  for:
  - what
- id: b-s7-ts
  logs: '0xc9a1fffe5aa11e7927436b4bacd5ac048cc69ba8'
  topic: '0x41f8285f7881a89a0b491804ce80a8ea2c35c95afb9e0c0197c2618e54c5c983'
  from: 25172076
  to: 25174076
  count: 0
  says: no TokenSetup event in Safe window 7
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c9a1fffe, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: ''Swaps are open'' is wrong in effect; no token is whitelisted (no TokenSetup since deployment),
    so every swap reverts NotWhitelisted after the signature check. The card should say the swap path is dormant,
    and that the pool manager 0x49a6922a (setupToken) or the default admin can reopen it. (the card was edited after
    this answer)'
- who: reader-113, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PQ-17 notice; swaps dormant: windowed logs and nonce checks show no token was ever whitelisted; the
    pool manager can add tokens; admin''s setMaintainer writes the key the swap checks'
- who: "reader-113"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Swaps check the stored maintainer by ECDSA.recover (LiquidityPool.sol:661-662, 687-688); the admin's setMaintainer call succeeds; dormancy shown by unwhitelisted tokens and no TokenSetup in any manager window"
  claims: "1096f372f5633977b3c7404b28f7ac1a9e0d1daa79ee31586a8ba2d29c3d7ec3"
related: []
---

## What happens

Each swap needs an ECDSA signature from the pool's maintainer key; if that account takes real code, swaps are refused (EIP-7702 delegation still works). Swaps are dormant: no token was ever whitelisted, which each swap needs; the pool manager can add tokens. One admin key can replace the maintainer.

## Evidence

- The [verified source](https://etherscan.io/address/0xa23d758a45cdcee8ec69585ccff0f47e41edbf52#code) recovers the maintainer's signature with ECDSA and reverts unless it matches the stored maintainer.
- setMaintainer is open to the default admin role, held by [one account](https://etherscan.io/address/0x0b8525f484ce5ddbe39ccee1ee084a3df235520e).

## Reviewer notes

### Mechanism

The proxy runs LiquidityPool. singleChainSwap (open to anyone, whenNotPaused) checks the maintainer's signature in _validateSwapLocalWithFee (lines 687-688); singleChainSwapWithPermit, WithPermit2 and WithSignature (CROSS_CHAIN_MANAGER_ROLE) check it in _validateSwapLocal (lines 661-662). Both recover with OpenZeppelin ECDSA.recover, which takes only a 65-byte signature, and revert unless the result equals the stored maintainer, an account with no code at the block. setMaintainer (DEFAULT_ADMIN_ROLE, line 179) replaces it; that role has one member, an account with no code. Upgrades need UPGRADER_ROLE, which has no member at the block and whose admin role is the default admin role, so the same key can grant it. The pool is not paused; PAUSER_ROLE has no member. Every swap reverts unless both tokens are whitelisted. Only setupToken (pool manager role) writes the whitelist, and it emits TokenSetup. Since deployment the pool granted four roles, all in the first window; the admin, without code, acted only in windows its nonce bounds, with no other grant. The one pool manager, a Safe without modules, emitted no TokenSetup in the windows its nonce bounds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a maintainer with code: the swap checks call ECDSA.recover only (lines 661, 687) and the implementation has no ERC-1271 selector.
- Ruled out: a swap without the maintainer's signature: all four swap functions reach _validateSwapLocal or _validateSwapLocalWithFee (lines 307, 335, 370, 399).
- Ruled out: the implementation used on its own: its initializers are disabled (initialized slot is the maximum value).
- Ruled out: the user signatures on the role-gated swap and lock paths (ECDSA only) are a different issue for users, not this maintainer notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
