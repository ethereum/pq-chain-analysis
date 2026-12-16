---
id: proxy-ffffffae-trusted-forwarder-ecdsa-only
format: 2
title: Synthetix core trusts an ECDSA-only relayed caller as account owner
status: confirmed
severity: MEDIUM
justification: 'Fixable: the owner can upgrade the core to trust a forwarder that accepts post-quantum signatures.'
category: quantum-exposure
pattern: PQ-1
study: null
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffffffaeff0b96ea8e4f94b2253f31abdd875847'
  name: Proxy
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0xffffffaeff0b96ea8e4f94b2253f31abdd875847#code
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0xeb3107117fead7de89cd14d463d340a2e6917769'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Upgrade the core to trust a forwarder that accepts post-quantum account signatures before keys can be forged.
evidence_level: source
primitive: ecrecover
checks:
- id: fwd-recover
  source: '0xe2c5658cc5c448b48141168f3e475df8f65a1e3e'
  file: lib/openzeppelin-contracts/contracts/metatx/ERC2771Forwarder.sol
  line: 207
  has: isValid && recovered == request.from,
  says: the forwarder accepts a request only if the ECDSA signer is the named user
  for:
  - what
  - evidence-1
  - justification
- id: fwd-append
  source: '0xe2c5658cc5c448b48141168f3e475df8f65a1e3e'
  file: lib/openzeppelin-contracts/contracts/metatx/ERC2771Forwarder.sol
  line: 284
  has: abi.encodePacked(request.data, request.from)
  says: the forwarder appends the named user to the call it makes
  for:
  - what
  - notes
- id: fwd-no1271
  bytecode: '0xe2c5658cc5c448b48141168f3e475df8f65a1e3e'
  has: 1626ba7e
  absent: true
  says: the forwarder code has no ERC-1271 isValidSignature selector
  for:
  - what
  - evidence-1
- id: trusts
  call: '0xffffffaeff0b96ea8e4f94b2253f31abdd875847'
  fn: isTrustedForwarder(address)(bool)
  args:
  - '0xe2c5658cc5c448b48141168f3e475df8f65a1e3e'
  is: true
  says: the core trusts the forwarder at the block
  for:
  - what
  - justification
- id: getfwd
  call: '0xffffffaeff0b96ea8e4f94b2253f31abdd875847'
  fn: getTrustedForwarder()(address)
  is: '0xe2c5658cc5c448b48141168f3e475df8f65a1e3e'
  says: the core names this forwarder as its trusted forwarder
  for:
  - what
- id: constant
  source: '0xd63b709d3e260341c07cb4d3a62585a6a7e67fde'
  file: '@synthetixio/core-contracts/contracts/utils/ERC2771Context.sol'
  line: 9
  has: address private constant TRUSTED_FORWARDER = 0xE2C5658cC5C448B48141168f3e475dF8f65A1e3e;
  says: the forwarder is a constant of the modules
  for:
  - what
  - justification
- id: perm
  source: '0x24a3074e41b534480b210e6198f40d9d98f23dba'
  file: contracts/storage/Account.sol
  line: 223
  has: if (!account.rbac.authorized(permission, ERC2771Context._msgSender())) {
  says: account permissions are checked against the relayed caller
  for:
  - what
  - evidence-2
- id: withdraw
  source: '0x24a3074e41b534480b210e6198f40d9d98f23dba'
  file: contracts/modules/core/CollateralModule.sol
  line: 106
  has: collateralType.safeTransfer(ERC2771Context._msgSender(), tokenAmount);
  says: a withdrawal pays the relayed caller
  for:
  - what
  - evidence-2
- id: upgrade
  source: '0x828eed723caf0a8f822249231266e38df614923c'
  file: '@synthetixio/core-modules/contracts/modules/UpgradeModule.sol'
  lines:
  - 8
  - 9
  has: OwnableStorage.onlyOwner();
  says: the owner can upgrade the core
  for:
  - upgradeable
  - justification
  - action
- id: snx-held
  call: '0xc011a73ee8576fb46f5e1c5751ca3b9fe0af2a6f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xffffffaeff0b96ea8e4f94b2253f31abdd875847'
  is: 0
  says: the core holds no SNX at the block
  for:
  - what
- id: susd-held
  call: '0xb2f30a7c980f052f02563fb518dcc39e6bf38175'
  fn: balanceOf(address)(uint256)
  args:
  - '0xffffffaeff0b96ea8e4f94b2253f31abdd875847'
  is: 0
  says: the core holds no sUSD at the block
  for:
  - what
- id: withdraw-off
  call: '0xffffffaeff0b96ea8e4f94b2253f31abdd875847'
  fn: withdraw(uint128,address,uint256)
  args:
  - 1
  - '0xC011a73ee8576Fb46F5E1c5751cA3B9Fe0af2a6F'
  - 0
  from: '0xE2C5658cC5C448B48141168f3e475dF8f65A1e3e'
  reverts_with: '0x7e023fb7'
  says: withdraw reverts as unavailable even when the forwarder calls it
  for:
  - what
  - justification
sources:
- who: casparschwa:T-01a268eb-ba10-75f8-b695-d88751bb149e (Claude)
  date: 2026-12-15
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a27845-2200-7671-9db0-680f57e4bd19, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The core reads the relayed caller for account permissions, but withdraw reverts as unavailable at the block, and the card now says the path is dormant."
  claims: "af98f23d80c8579d40f670483acb4f9d37fe00c3232ea7324751b37faab57952"
- who: "skylenet:T-01a27845-2200-7671-9db0-680f57e4bd19, DeepSeek"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The core reads the relayed caller for account permissions, but withdraw reverts as unavailable at the block, and the card now says the path is dormant."
  claims: "0487acf0d274c7675c3cf15042462b4228ca0d69768b53c529ba8840857038b5"
related:
- trustedmulticallforwarder-e2c5658c-signed-shortcut-lost
---

## What happens

Synthetix's core takes the address its fixed forwarder appends as the caller, so a relayed request speaks for that user in account permission checks. The withdraw feature allows nobody at the block, so the path is dormant; the owner can open it or upgrade the core.

## Evidence

- [The forwarder](https://etherscan.io/address/0xe2c5658cc5c448b48141168f3e475df8f65a1e3e#code) accepts a request only when the ECDSA signer is the named user, and has no ERC-1271 path.
- [The collateral module](https://etherscan.io/address/0x24a3074e41b534480b210e6198f40d9d98f23dba#code) pays a withdrawal to the relayed caller; its feature flag allows nobody at the block.

## Reviewer notes

### Mechanism

The TrustedMulticallForwarder requires the ECDSA signer to equal request.from (ERC2771Forwarder.sol line 207), appends it (line 284) and calls the core. The core's modules read the caller with ERC2771Context, whose forwarder is a constant (line 9). Account permissions are checked against that caller (Account.sol line 223), and withdraw pays it (CollateralModule.sol line 106) after the account's WITHDRAW permission. The router routes upgradeTo to UpgradeModule, guarded by onlyOwner.

The withdraw path is dormant at the block: CollateralModule.withdraw first calls FeatureFlag.ensureAccessToFeature("withdraw"), which tests msg.sender, and a call from the forwarder reverts FeatureUnavailable("withdraw"), as does one from another address. getFeatureFlagAllowAll read false for deposit, withdraw, mintUsd, burnUsd, delegateCollateral, migrateDelegation, claimRewards, createAccount, createPool, registerMarket, depositMarketUsd, withdrawMarketUsd, liquidate, liquidateToTreasury, liquidateVault and associateDebt. The owner can set a flag with setFeatureFlagAllowAll or add permissioned addresses, and can upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- eth_getCode at block 26,438,999: 344 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; the core proxy keeps its implementation in its own ProxyStorage slot, which is why the tool read no proxy; `upgradeable: yes` is backed by the UpgradeModule check
- owner() at block 26,438,999: 0xeb3107117fead7de89cd14d463d340a2e6917769
- Sourcify/Blockscout/Routescan for 0xffffffaeff0b96ea8e4f94b2253f31abdd875847: verified, name Proxy
- value at block 26,438,999: 0.00 ETH + 0 priced tokens = $0
- Read: isTrustedForwarder and getTrustedForwarder at the block, owner (scaffold), SNX and sUSD balances, the withdraw feature flag and a withdraw call from the forwarder. Most of the forwarder's traffic is the unsigned aggregate path, which passes the real caller; the exposure is the signed execute path.

### History

- 2026-12-15: scaffolded by tools/new_finding.py at block 26438999.
- 2026-12-15: read again for confirmation; the withdraw feature flag read, the path stated dormant, the notes' "not a proxy" sentence replaced (the core proxy's slot is its own, not EIP-1967).
