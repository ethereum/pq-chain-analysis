# Who reads the price feeds and verifiers (#6070)

The census rates a feed or verifier that holds nothing by its readers (#6070, 28 December 2026, 11:59). This is the search behind the cards from d to z that stay INFORMATIONAL.

**How we searched** (ethPandaOps Xatu, Ethereum mainnet):

- Calls: `canonical_execution_traces`, every internal call to the address, from block 11,000,000 to 26,730,000. For contracts deployed in 2025 or 2026 from block 22,000,000.
- Code: `canonical_execution_contracts`, the address inside any deployed contract's code, by two sessions, from block 14,000,000.
- Storage: `canonical_execution_storage_diffs`, any write of the address, from block 15,000,000.

A reader that calls a feed only through `eth_call` and gets its address some other way would not show.

| Card | Readers, and why a halt locks nobody's money for good |
|---|---|
| `daimopaypricer-a8dcdf1f` | DepositAddressManager 0xfca14e46; anyone can send a payer's money to its refund address once the deposit address expires (refundDepositAddress, line 829). |
| `daverifierecdsa-12b2e560` | Phylax's StateOracle `0x9255dc50e47317af0d4d6c9e43946065f17244c8`, behind the proxy `0xb5e1b58638e05a69c853def16837d651b7eeeaa2`. It checks assertions. Its code has no CALL instruction, so it can't pay anything out. |
| `daverifierecdsa-eedd9c29` | Phylax's 0xbfbc833f, and 0xcd5fd8b8, which holds the address in its code; they check assertions, and neither holds any ETH. |
| `erc7412redstonefeed-993b33f7` | None found. |
| `ethereumalphagrowthmultifeedadapterwithoutroundsv2-5232974b` | Two price feeds, 0xd308867e (PAXG) and 0xa908a8a0 (USDC/USDT). Euler's 14 vaults on the router `0x3643e21087b7a6d3128ab4ba35310ba0e7628504` read the first; their depositors still redeem once it is stale ([tested](stale-prices.md)). |
| `ethereummergedadapterwithroundseurspkccnavv1-4b2c406f` | MultiATM 0xbd6ad96f and the oracle wrapper 0x87c4e3a0. MultiATM holds its operator's reserves; a user's swap pays in and out in one transaction. |
| `exampleredstoneshowroom-f5839a9e` | None found. |
| `lightweightstatev2-f3e24916` | QueryMTPValidatorOffChain 0xad2979dd; it checks identity proofs and holds no money. |
| `machine-66d53a24` | The vault's own depositor, redeemer and accounting contracts, such as 0xac9c5477; redeem prices shares from the stored total and doesn't ask for a fresh one. |
| `machine-e51638da` | The vault's own depositor, redeemer and accounting contracts, such as 0x76e53a34; redeem prices shares from the stored total (Machine.sol 437-462) and doesn't ask for a fresh one. |
| `mergedadapterwithoutroundsosethethv2-bf7d92af` | The osETH price feed 0x66ac817f until block 22,723,861; that feed was upgraded to another source then. |
| `mergedadapterwithoutroundspufstakingv1-f9dfbf71` | A keeper, 0xcd6bfda4; it writes daily numbers for a ticket pricer and holds no users' money. |
| `mergedadapterwithoutroundssfrxethethv1-8183e211` | None found. |
| `mergedadapterwithroundsethplusethv1-9cf19d28` | None found. |
| `noerrakmsrecoveryverifier-23a8425c` | Seven contracts hold its address: five Noerra agent accounts, such as 0xf9cfffb4, their registry 0xc661429b and 0xcc60427b. Each of the five has the owner's own timed withdrawal in its code (executeOwnerWithdrawal), without this verifier; the other two hold no USDC. |
| `noerrakmsrecoveryverifier-bc228567` | Noerra agent accounts, nine in all, such as 0x8a00591b; an account's owner takes the money out by its own timed withdrawal (executeOwnerWithdrawal), without this verifier. |
| `posalightclient-f46349a3` | DarwiniaMessageVerifier 0x16328222, for the lane 0x4e210866; the token bridge behind that lane has moved to a newer one. |
| `pricefeedsadapterangleethv2-5beefefe` | The price feed 0xe8482324. The feed keeps its last price, and its updates had already stopped, so a key's move changes nothing for a reader. |
| `pricefeedsadapterstaderethx-6e8e2afe` | None found. |
| `pricefeedsadapterstaderethxwithoutroundsv3-fcf1cbea` | The price feed 0x1ba0c3c2. The feed keeps its last price, and its updates had already stopped, so a key's move changes nothing for a reader. |
| `pricefeedsadapterstaderethxwithroundsv2-f3eb387a` | Three price feeds: 0x5a74cef7, 0x123a29f3 and 0x9ac25252. The feed keeps its last price, and its updates had already stopped, so a key's move changes nothing for a reader. |
| `pricefeedsadapterswellwithroundsv5-68ba9602` | The swETH price feed 0x061bb36f until block 22,582,039, and three older price feeds; that feed was upgraded to another source then. |
| `primarydemoexample-dc498aea` | None found. |
| `primaryprodexample-f8325847` | None found. |
| `printlanesource-1e6af43d` | None found. |
| `printlanesource-badee271` | None found. |
| `printlanesource-c2b17110` | None found. |
| `pulloracle-28aa1cd7` | None found. |
| `qxmpproofofreserve-49705fa0` | 0x9df7f7ba stores the address; it has never called it. |
| `redstonecoreoracle-fb8f0449` | `0x07307c7706ecffd2748353bbc661207cb3a3c1ee`, an oracle that uses it as its anchor. Euler's router `0xc8570fa08d87958c319212e5de2adedbc41d0190` names that oracle, and none of the 927 vaults of Euler's factory uses the router ([tested](stale-prices.md)). |
| `redstonemainnetpriceprovider-2e597e6c` | MainAndFallbackOracle 0xe0af15b4 holds the address in its code; no call to it was found. |
| `redstonemainnetpriceprovider-7efc392f` | None found. |
| `redstonepricefeed-341dd338` | A few direct callers until January 2025, such as 0x599f585d. The feed keeps its last price, and its updates had already stopped, so a key's move changes nothing for a reader. |
| `signedpriceadapter-15a5ae90` | Vault factories and price adapters of the time-limited trading vaults (MultiVault, MultiVaultTV); a vault pays out by sweep once its term ends, without this price. |
| `signedpriceadapter-3e4b3baf` | Vault factories and price adapters of the time-limited trading vaults (MultiVault, MultiVaultTV); a vault pays out by sweep once its term ends, without this price. |
| `signedpriceadapter-6ed48044` | Vault factories and price adapters of the time-limited trading vaults (MultiVault, MultiVaultTV); a vault pays out by sweep once its term ends, without this price. |
| `signedpriceadapter-6f8d9586` | Vault factories and price adapters of the time-limited trading vaults (MultiVault, MultiVaultTV); a vault pays out by sweep once its term ends, without this price. |
| `signedpriceadapter-738d0587` | Vault factories and price adapters of the time-limited trading vaults (MultiVault, MultiVaultTV); a vault pays out by sweep once its term ends, without this price. |
| `signedpriceadapter-bf1e2dc7` | Vault factories and price adapters of the time-limited trading vaults (MultiVault, MultiVaultTV); a vault pays out by sweep once its term ends, without this price. |
| `signedpriceadapter-ecedc5e0` | Vault factories and price adapters of the time-limited trading vaults (MultiVault, MultiVaultTV); a vault pays out by sweep once its term ends, without this price. |
| `trustedsignerpriceoracle-f4ca93c7` | Gyroscope's CheckedPriceOracle 0x2a18f596; it skips a stale source and has another. |
| `uniswapanchoredview-9ff795a1` | Compound's Comptroller, last in August 2021; it uses another price oracle now. |
| `validatormanagercontract-5d0c75fa` | None found. |
| `validatorsregistry-72965045` | Sonic's UpdateManager 0xb0becf0f, for the bridge deposit 0xa1e2481a; after 200 days without an update, users take their balances out by proof alone. |
| `validatorsregistry-bcba1f21` | UpdateManager 0x9a59b249, for the bridge 0xb903716b; the bridge counts as dead and users take their balances out by proof alone. |
| `verifier-b76a8c2d` | MetakitAdminProxy 0x178e380c; only its own owner has called it, in October 2022. |

## Cards rated by a reader that locks

| Card | Reader, and who can fix it | Rating |
|---|---|---|
| `mergedadapterwithroundspufethethv1-76a495b0` | 21 contracts hold it. Venus's pufETH market locks its depositors once the price is stale ([tested](stale-prices.md)); Venus's timelock can switch the oracle. | HIGH |
| `receiverimplementationhalf-3a2dd09b` | Both Pyth contracts, `0x4305fb66699c3b2702d4d05cf36551390a4c69c6` and `0x14b9932cc9ac8ee03301665a8644a753f46d8552`; 246 contracts have called those since block 18,000,000. Anvil's letters of credit can't be redeemed without a fresh price ([tested](stale-prices.md)); Anvil's timelock can switch the oracle. | HIGH |
| `nhifeed-014dabf6` | The imdUSD vault `0x0b69f8da8d8ce521d74ea69a7a3475b77302ef82` (1,317 calls, the last in block 26,726,662), OracleAsker `0x00856bd495941f3b95da5b7e374c76d822c9059e` and the relay `0x9aeb55c7a16c11b37dc96bd22a33906d1668e20b`. The vault holds the feed as an immutable: nobody can switch. | CRITICAL |
| `spotfeed-77e16844` | The same vault, asker and relay (the relay with 315 calls, the last in block 26,726,377). The vault holds the feed as an immutable: nobody can switch. | CRITICAL |
| `posalightclient-2802e5fa` | DarwiniaMessageVerifier `0x1829ee0c5e556d50cb4c11791777afd7ff00019a`, the lane `0x9bd2f907b33e25126cd4e4342a75de8f8eff76bf`, the endpoint `0xe420ae2e32bd218f240fd52176267e669c0622a4` and the token bridge `0xfbad806bdf9cec2943be281fb355da05068de925`, whose 2-of-3 multisig can name another endpoint. The last call to the light client was in block 19,437,738. | HIGH |
| `priceoracle-822b4c47` | Forward `0x856523801f13fb8ca62e597ac8b738d40d0df38e` stores it. Two contracts have called it: `0x2c4a657ca49f661db61578e1bf6921c2b6088aef` (15 times) and `0x070df28e9715d7ed1021164d2f5a30bfdb408330` (three times), the last in block 17,137,419. Forward's owner can switch with `updatePriceOracle`. | HIGH |
