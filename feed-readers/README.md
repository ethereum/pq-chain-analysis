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
| `daverifierecdsa-12b2e560` | Phylax's StateOracle 0x9255dc50, behind 0xb5e1b586; it checks assertions, and neither holds any ETH. |
| `daverifierecdsa-eedd9c29` | Phylax's 0xbfbc833f, and 0xcd5fd8b8, which holds the address in its code; they check assertions, and neither holds any ETH. |
| `erc7412redstonefeed-993b33f7` | None found. |
| `ethereumalphagrowthmultifeedadapterwithoutroundsv2-5232974b` | Two price feeds, 0xd308867e (PAXG) and 0xa908a8a0 (USDC/USDT); a lending market's adapter 0xebe2a245 reads the first; borrowers can repay and leave, and lenders can withdraw, without this price. |
| `ethereummergedadapterwithroundseurspkccnavv1-4b2c406f` | MultiATM 0xbd6ad96f and the oracle wrapper 0x87c4e3a0. MultiATM holds its operator's reserves; a user's swap pays in and out in one transaction. |
| `exampleredstoneshowroom-f5839a9e` | None found. |
| `lightweightstatev2-f3e24916` | QueryMTPValidatorOffChain 0xad2979dd; it checks identity proofs and holds no money. |
| `machine-66d53a24` | The vault's own depositor, redeemer and accounting contracts, such as 0xac9c5477; redeem prices shares from the stored total and doesn't ask for a fresh one. |
| `machine-e51638da` | The vault's own depositor, redeemer and accounting contracts, such as 0x76e53a34; redeem prices shares from the stored total (Machine.sol 437-462) and doesn't ask for a fresh one. |
| `mergedadapterwithoutroundsosethethv2-bf7d92af` | The osETH price feed 0x66ac817f until block 22,723,861; that feed was upgraded to another source then. |
| `mergedadapterwithoutroundspufstakingv1-f9dfbf71` | A keeper, 0xcd6bfda4; it writes daily numbers for a ticket pricer and holds no users' money. |
| `mergedadapterwithoutroundssfrxethethv1-8183e211` | None found. It has never stored a price, so nothing can rely on one. |
| `mergedadapterwithroundsethplusethv1-9cf19d28` | None found. It has never stored a price, so nothing can rely on one. |
| `mergedadapterwithroundspufethethv1-76a495b0` | Two Morpho oracles (0x7a5628d0, 0x0bc6fae2), Venus's price oracle 0x0fc8001b and 18 other price contracts; borrowers can repay and leave, and lenders can withdraw, without this price. |
| `noerrakmsrecoveryverifier-23a8425c` | Seven contracts hold its address: five Noerra agent accounts, such as 0xf9cfffb4, their registry 0xc661429b and 0xcc60427b. Each of the five has the owner's own timed withdrawal in its code (executeOwnerWithdrawal), without this verifier; the other two hold no USDC. |
| `noerrakmsrecoveryverifier-bc228567` | Noerra agent accounts, nine in all, such as 0x8a00591b; an account's owner takes the money out by its own timed withdrawal (executeOwnerWithdrawal), without this verifier. |
| `posalightclient-f46349a3` | DarwiniaMessageVerifier 0x16328222, for the lane 0x4e210866; the token bridge behind that lane has moved to a newer one. |
| `pricefeedsadapterangleethv2-5beefefe` | The price feed 0xe8482324. The feed keeps its last price, and its updates had already stopped, so a key's move changes nothing for a reader. |
| `pricefeedsadapterstaderethx-6e8e2afe` | None found. It has never stored a price, so nothing can rely on one. |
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
| `receiverimplementationhalf-3a2dd09b` | Both Pyth contracts, 0x4305fb66 and 0x14b9932c, which hold nothing; 246 contracts have called those since block 18,000,000, mostly price adapters and accounts that push updates; where such an adapter serves a lending market, borrowers can repay and leave, and lenders can withdraw, without this price. One reader needs a price before users can withdraw: the USDN protocol 0x656cb8c6, whose admin can set another price source. |
| `redstonecoreoracle-fb8f0449` | 0x07307c77 holds the address in its code. It has never stored a price, so nothing can rely on one. |
| `redstonemainnetpriceprovider-2e597e6c` | MainAndFallbackOracle 0xe0af15b4 holds the address in its code; no call to it was found. |
| `redstonemainnetpriceprovider-7efc392f` | None found. It has never stored a price, so nothing can rely on one. |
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
