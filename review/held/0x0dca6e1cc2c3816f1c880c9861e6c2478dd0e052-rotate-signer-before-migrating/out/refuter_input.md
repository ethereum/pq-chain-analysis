# The author proposes: not-affected

This deposit guard is not in use. Its deposit path ends in LIDO.deposit(uint256,uint256,bytes), which Lido's current implementation lacks, so the call reverts NON_EMPTY_DATA; Lido's locator names another deposit security module (0x39bb...63e0) and another staking router (0xfddf...2999). Its pause path reaches only its own router 0xae2d...7de5, which is not the locator's router and whose Lido (0xe541...ded3) has zero supply and zero pooled ether. Neither signed path reaches Lido's live system, and the module holds nothing.

# The author's checks, as run

- [ok] deposit-call: depositBufferedEther ends by calling Lido's deposit(uint256,uint256,bytes)
    {"source": "0x0dca6e1cc2c3816f1c880c9861e6c2478dd0e052", "file": "contracts/0.8.9/DepositSecurityModule.sol", "line": 435, "has": "LIDO.deposit(maxDepositsPerBlock, stakingModuleId, depositCalldata);"}
    found: contracts/0.8.9/DepositSecurityModule.sol lines 435-435: LIDO.deposit(maxDepositsPerBlock, stakingModuleId, depositCalldata);
- [ok] lido-deposit-reverts: a deposit call from this module reverts at Lido
    {"call": "0xae7ab96520de3a18e5e111b5eaab095312d7fe84", "fn": "deposit(uint256,uint256,bytes)()", "args": [1, 1, "0x1234"], "from": "0x0dca6e1cc2c3816f1c880c9861e6c2478dd0e052", "reverts_with": "NON_EMPTY_DATA"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: NON_EMPTY_DATA', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000)
- [ok] lido-no-selector: Lido's current implementation has no deposit(uint256,uint256,bytes)
    {"selector": "0x028271e30a695c0527a0c50ca30603fed004cdb0", "fn": "deposit(uint256,uint256,bytes)", "absent": true}
    found: 0xaa0b7db7 absent
- [ok] lido-impl: Lido's proxy runs that implementation at the block
    {"call": "0xae7ab96520de3a18e5e111b5eaab095312d7fe84", "fn": "implementation()(address)", "is": "0x028271E30a695c0527A0C50cA30603feD004cDb0"}
    found: 0x028271e30a695c0527a0c50ca30603fed004cdb0
- [ok] locator: Lido's locator names another deposit security module
    {"call": "0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb", "fn": "depositSecurityModule()(address)", "is": "0x39BB5d491e98A44D1bfe8047A737a81E296a63E0"}
    found: 0x39bb5d491e98a44d1bfe8047a737a81e296a63e0
- [ok] live-router: Lido's locator names a staking router other than this module's
    {"call": "0xc1d0b3de6792bf6b4b37eccdcc24e45978cfd2eb", "fn": "stakingRouter()(address)", "is": "0xFdDf38947aFB03C621C71b06C9C70bce73f12999"}
    found: 0xfddf38947afb03c621c71b06c9c70bce73f12999
- [ok] router: this module pauses through router 0xae2d...7de5
    {"call": "0x0dca6e1cc2c3816f1c880c9861e6c2478dd0e052", "fn": "STAKING_ROUTER()(address)", "is": "0xaE2D1ef2061389e106726CFD158eBd6f5DE07De5"}
    found: 0xae2d1ef2061389e106726cfd158ebd6f5de07de5
- [ok] pause-call: a pause acts only on the module's own STAKING_ROUTER
    {"source": "0x0dca6e1cc2c3816f1c880c9861e6c2478dd0e052", "file": "contracts/0.8.9/DepositSecurityModule.sol", "line": 358, "has": "STAKING_ROUTER.pauseStakingModule(stakingModuleId);"}
    found: contracts/0.8.9/DepositSecurityModule.sol lines 358-358: STAKING_ROUTER.pauseStakingModule(stakingModuleId);
- [ok] old-router-lido: that router serves a Lido other than the live one
    {"call": "0xae2d1ef2061389e106726cfd158ebd6f5de07de5", "fn": "getLido()(address)", "is": "0xE5418393B2D9D36e94b7a8906Fb2e4E9dce9DEd3"}
    found: 0xe5418393b2d9d36e94b7a8906fb2e4e9dce9ded3
- [ok] old-lido-supply: that Lido has zero supply
    {"call": "0xe5418393b2d9d36e94b7a8906fb2e4e9dce9ded3", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] old-lido-pooled: that Lido pools no ether
    {"call": "0xe5418393b2d9d36e94b7a8906fb2e4e9dce9ded3", "fn": "getTotalPooledEther()(uint256)", "is": 0}
    found: 0
- [ok] eth: the module holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x0dca6e1cc2c3816f1c880c9861e6c2478dd0e052"], "is": 0}
    found: 0
