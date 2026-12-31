# Multisigs from $1M that can't take what their contract holds

Read from verified source or runtime code at block 26,740,000. The dollar amounts are what the contract holds.

| Multisig | Contract | Why not |
|---|---|---|
| 0x82af9d2e | IdolMain 0x439cac14, $4.2M | The owner sets a reward and lists of allowed contracts; no function pays the stETH out |
| 0xe24f4870 | ZkSyncLiteSunsetClaimDistributorL1 0x0a14b696, $4.0M | The owner can pause and unpause; another account is the proxy admin |
| 0xf2b3e628 | Tranche 0x039c8b35, $3.8M | The owner can only send the stETH back to the Safe that granted it, a fixed address in the code |
| 0xaee01705 | Redeem 0x98169228, $3.4M | The owner can only hand on the ownership; another Safe, 0x30506204, replaces the code |
| 0xb6d22223 | EthPrivVault 0x579ecfe4, $3.0M | The admin can only move to code that the vault registry lists |
| 0x9437b2a8 | DVV 0x5e362eb2, $2.7M | The admin sets limits, pauses and lists of depositors; another Safe, 0x81698f87, replaces the code |
| 0x7101b786 | TimelockController 0xfe89cc7a, $2.5M | A council that can only cancel orders |
| 0xb0895da7 | AllowListNFTRecoveryAccountant 0xa4b86bcb, $2.2M | The owner can send only what is above the sum still owed, to a fixed account |
| 0xf56d6601 | WstETHEthereumStrategy 0xde44c213, $2.0M | rescueTokens refuses wstETH; moving it takes the vault. The Safe has a card for other contracts |
| 0x67f60b08 | SwapFlashLoan 0x1116898d, $1.9M | The owner sets fees and the curve within limits |
| 0xf330b5fe | EthGenesisVault 0xac0f906e, $1.8M | As EthPrivVault |
| 0xe0b96195 | Curve 0x4f32ab77, $1.5M | The owner can only shut the pool down; holders still withdraw |
| 0xc34c24ac | CErc20 0xa5aea6ca, $1.3M | The interest model reverts, so no loan and no redemption works for anyone; the run failed for this reason |
| 0xb1748c79 | FraxlendPair 0x32467a5f, $1.3M | The owner takes fees and lists swappers; loans must stay solvent |
| 0x4b55fa10 | RegenStaker 0x7bee381d, $1.0M | Not run. The Safe has a card for other contracts |
| 0x5e89f8d8 | Mooniswap 0x6a11f3e5, $1.0M | rescueFunds keeps the pool's own two tokens |
| 0x2da02ac5 | MainchainGatewayV3 0x64192819, $1.0M | It gives out roles, but a migration pays only accounts that the proxy admin has listed |

Below $1M, one of 14 can't:

| Multisig | Contract | Why not |
|---|---|---|
| 0xf155a263 | EarlyAdopterPool 0x7623e9dc, $0.9M | The owner names the contract that claims go to, but only a depositor can send his own deposit there |
