# Safes that a project's own pages name as its money

For #6610. The chain shows who paid a Safe, not whose money it is. For these Safes the project itself names the address, in its own repository. The quotes were read on 2027-01-01 at the commits linked. The payments were read from Etherscan's full lists up to block 26,740,000; amounts in dollars are at that block's prices, so old payments show today's value.

A project's treasury, its team's budget, or money its governance hands out is its own money, so these cards say `operator` (the census on #6753: money that governance hands out counts as the operator's). It doesn't say that no user has a claim against the project.

| Safe | Project | What the project's page says | Source |
|---|---|---|---|
| `0x8b4334d4812c530574bd4f2763fcd22de94a969b` | Tokemak | "Treasury Address (Multisig)" | [README](https://github.com/Tokemak/tokemak-smart-contracts-public/blob/59315d3224825d884565b7d1b96b20c788be7129/README.md#L19) |
| `0xf525da0b267550e9912968732dccec188dc81b90` | district0x | "Project contributions are stored in a multisig wallet at a single address", over a link to this address | [transparency page](https://github.com/district0x/district0x-landing-page/blob/bf118350b5fbff3c0993f19e9cd329c2c7fe4033/transparency/index.html#L277) |
| `0xa063470cf557b89e88a0b032ea9446923f13100d` | Optimism | `l1_challenger_3`, in a list of the addresses of the Optimism Collective | [address list](https://github.com/ethereum-optimism/op-analytics/blob/dff6ff52a6256083d25d3122162d736c402eb33b/op_collective_economics/inputs/address_list.csv#L20) |
| `0x95b521b4f55a447db89f6a27f951713fc2035f3f` | Lido | "The Lido Labs BORG Foundation utilizes this multisig to hold and manage the Lido Labs BORG's operational budget", paid from the Lido DAO Treasury | [committees page](https://github.com/lidofinance/docs/blob/c8cfea69983d4f7cba1a405d0114e86fa5f9eefd/docs/multisigs/committees.md#L656) |
| `0x3bf3a9260fe18a1239767ac6f0f0bc7c1e5d1cbc` | Prysmatic Labs | "Add node operator named 'Prysmatic Labs' with reward address" this one (Lido's vote of 21 June 2022) | [vote script](https://github.com/lidofinance/scripts/blob/538a6d4d3ea27704e583782d6765d8a827232d27/archive/scripts/vote_2022_06_21_NOs_onb.py#L8) |
| `0x210cfcf53d1f9648c1c4dcaee677f0cb06914364` | Sky | `CORE_COUNCIL_BUDGET_MULTISIG`; "Send 4,055,326 USDS from the surplus buffer to the Core Council Buffer" | [executive spell](https://github.com/sky-ecosystem/spells-mainnet/blob/6ab3130b2e4e8cbbfde56dd6735288d8ebf08cee/src/DssSpell.sol#L144) |
| `0x797b010e0babb493b8dedd6f6ce5cc72778c2bf3` | Spark | `ALM_OPS_MULTISIG_2`, under "Operational Multisigs" | [address registry](https://github.com/sparkdotfi/spark-address-registry/blob/494f592c4522ec6571164416a1f1828f345b1a58/src/Ethereum.sol#L186) |
| `0xd6d4bcde6c816f17889f1dd3000af0261b03a196` | Maple | "Governor" | [README](https://github.com/maple-labs/maple-core/blob/4577df4ac7e9ffd6a23fe6550c1d6ef98c5185ea/README.md#L57) |

The Spark and Maple names say what the Safe is for, not that its money is the project's. Their payers decide that; each card says what was found.

## Safes of $1 million to $2 million

Read on 2027-01-01 for the Safes of the last band of #6610, the same way.

| Safe | Project | What the project's page says | Source |
|---|---|---|---|
| `0x752af2bf9dbbc1105a83d2ca1ee8f1046d85b702` | HOPR | "HOPR Association Gnosis Safe Mainnet" | [wallet list](https://github.com/hoprnet/hoprnet/blob/8dfe1ae6898799a48140ff6252492758c18aa347/.processes/wallets.md#L17) |
| `0x5e2fec3a3c4e63a422e45c1bb83edb3a5ad0543b` | Sky | "Send 1,000,000 USDS from the surplus buffer to the Demand Side Buffer" | [executive spell](https://github.com/sky-ecosystem/spells-mainnet/blob/6ab3130b2e4e8cbbfde56dd6735288d8ebf08cee/archive/2026-11-19-DssSpell/DssSpell.sol#L216) |
| `0x83e36aaa1c7b99e2d3d07789f7b70fce46f0d45e` | Sky | "Continuous Operation Multisig" of Protocol Engineering; "Payment of continuous operation lump-sum" | [executive spell](https://github.com/sky-ecosystem/spells-mainnet/blob/6ab3130b2e4e8cbbfde56dd6735288d8ebf08cee/archive/2021-04-26-DssSpell/DssSpell.sol#L36) |
| `0x56398b89d53e8731bca8c1b06886cfb14bd6b654` | IQ | `getIQBalanceFromBrainDao`, which takes this balance out of IQ's circulating supply | [supply script](https://github.com/IQIndustries/mindswap-api/blob/783bfc167bad4d97a0ee8349966b61269678f9bf/api/iq-circulating.js#L26-L28) |
| `0xd9496f2a3fd2a97d8a4531d92742f3c8f53183cb` | Compound | "Compound DAO will receive that revenue as part of the protocol fee. The fee recipient for SVR is set to Compound DAO multisig" | [proposal](https://github.com/compound-finance/comet/blob/f766f51583c23acc33b2a7824654ef2029a96804/deployments/mainnet/usdt/migrations/1735299664_upgrade_to_capo_price_feeds.ts#L276) |
| `0x0a6a0b60ffef196113b3530781df6e747ddc565e` | Develp | "Add node operator Develp GmbH with reward address" this one (Lido's vote of 3 October 2023) | [vote script](https://github.com/lidofinance/scripts/blob/538a6d4d3ea27704e583782d6765d8a827232d27/archive/scripts/vote_2023_10_03.py#L5) |

`0x488c053f07391dc78b12da7107eb22af77a255a1` has no page that says whose it is, but one payer only: Aave's Ecosystem Reserve, `0x25f2226b`. So it is money that Aave's governance hands out.

## Who paid in

### Tokemak, `0x8b4334d4`

3,964 token transfers read. The account `0x9e0bce7e`, which set up the token, paid in 100,003,590 TOKE, all of the first supply (the larger payment: block 12,961,624, `0xcf20db3e52…`). `0xc803737d`, which the same README names as Tokemak's sale contract ("Defi Contract", verified as DefiRound), paid in 14,239,871 USDC in block 12,975,258 (`0x20eec919ae…`): what buyers paid for TOKE. Plain accounts paid in smaller sums of USDC before the sale. In May 2022 the contract `0xa86e4121` sent 179.5M UST here. 174.5M of it was sold through `0x0067a788`, and the 65.4M USDC and 10.3M DAI that came back went on to `0xa86e4121` about a hundred blocks after the last part, so that money did not stay. What the Safe holds today, above all stETH and USDC, came through trades of these sums.

### district0x, `0xf525da0b`

district0x's sale contract `0xf8094e15` sent the buyers' ETH to the multisig `0xd20e4d85` in block 4,039,777; [district0x's token repository](https://github.com/district0x/district0x-network-token/blob/5d6dafd5b4f3cbceada3444e942695c1101693e4/README.md#L22) names that multisig. That multisig paid this Safe its first money: 1,457.88 ETH in block 12,768,319 (`0xaefc87ebf7…`). The plain account `0x09732c94` paid in nearly all of the rest: 180,000,000 DNT, 160 WBTC, 4,256 stETH and 100 cbBTC. It manages the same money: the sale's multisig sent it 11,000 ETH (6,000.01 in block 10,235,943, `0xc8b4b6be1c…`, and 5,000 in block 11,739,786, `0x963b8e7ecc…`) and 361,889,011 DNT, and this Safe sent it 904 ETH, 100 WBTC, 3,000 stETH and 25 cbBTC, mostly to trade. Nobody else paid in more than $1,000. The page calls the money "project contributions": what buyers of DNT paid for it, which was the project's from then on.

### Optimism, `0xa063470c`

The Safe `0xe6b0e1fc`, which had the same owners, paid in 10,000,000 USDC in block 19,975,540 (`0x8d749024e3…`). This Safe sent it on to the plain account `0xdbefb887` by block 20,020,992 (`0xc1338d53cb…`). In block 20,021,326, 334 blocks later, the plain account `0xdbf5e9c5` paid in 2,608.9075 ETH (`0xd73f89329e…`), worth about the same that day; it reads as a purchase, but the chain names no seller. That ETH is the whole balance, less 50 ETH sent to `0xd22d93fe`, which the same list names `l1_challenger_1`.

### Lido Labs, `0x95b521b4`

Lido's treasury contract `0x3e40d73e` (the DAO's Aragon Agent) paid in 36.2M USDC in 20 payments, 10.4M sUSDS, 10.3M USDT and 8.5M DAI. The other large amounts are swaps of this money: USDC and USDT into sUSDS and back. Payments out go to hundreds of accounts in small sums, as a budget's do. It holds sUSDS and USDT today.

### Prysmatic Labs, `0x3bf3a926`

It holds stETH and nothing else of value. Lido's registry of node operators, `0x55032650`, paid it 1,483 stETH in 1,324 payments, and 134 stETH more were minted to it: a node operator's share of staking rewards, paid for its work. The other incoming tokens are advertisements.

### Sky Core Council, `0x210cfcf5`

Its USDS is minted to it, 55.2M in 17 payments; the vote quoted above makes one such payment. 34.3M went on to `0xca5183fb`. Plain accounts paid in smaller sums. What it holds today is USDS and stETH.

### Spark operations, `0x797b010e`

It gets USDS from one payer only: `0x2e1b01ad`, which the same registry names `ALM_OPS_MULTISIG`, paid in 7.79M USDS in 10 payments. It spends them on SPK at the CoW exchange, 5,414 orders so far, and sends the SPK, 234.8M, to `0x2e1b01ad`. So this is Spark's own money for buying its token back. It holds 2.3M USDS today.

### Maple governor, `0xd6d4bcde`

Maple's treasury contract `0xa9466eab` (verified as MapleTreasury) is its largest payer: 344.0M SYRUP, 18.9M USDC, 3.5M USDT and 0.6M USDG. What the Safe holds today, SYRUP, USDC, USDT and USDG, are the four tokens the treasury sends. Before 2023 other accounts paid in USDC, the largest `0x7371da5a` with 10.6M; no page names them.

### HOPR, `0x752af2bf`

It holds USDC. The Safes that the co-founder of Gnosis lists as [GnosisDAO's treasury](https://github.com/koeppelmann/GnosisDAO_treasury/blob/0c6ace4a728acfaf602d8693ce2eeff77fdf68e0/README.md#L22-L30) paid in the largest sums: 2,700,000 USDC from `0x849d5231`, 2,400,000 from `0x2923c1b5` and 1,200,000 from `0xa5c629e0`, the last in block 26,188,740. 89,083,333 HOPR were minted to it.

### Sky's Demand Side Buffer, `0x5e2fec3a`

It holds USDS. 1,034,902 USDS were minted to it, 1,000,000 of them by the vote quoted above (block 26,478,347, `0x4babaf4be2…`). Before that `0xd6891d1d` paid in 1,044,608, `0x1e1d4278` 686,308 and Sky's Core Council Safe `0x210cfcf5` 300,000.

### Sky's continuous operation, `0x83e36aaa`

The vote quoted above minted 1,300,000 DAI to it (block 12,337,255). The Protocol Engineering multisig `0xe2c16c30`, named on the line before it, paid in 400,469 USDC and 200,000 DAI. The rest of what came in is trades of this money.

### IQ's BrainDAO, `0x56398b89`

2,753,317,671 IQ were minted to it. The account `0xaca39b18` paid in 30 WBTC, 4,051 sfrxETH and 18,065,811 FRAX in many payments, and 3,273,980,206 IQ. Exchange accounts paid in the rest of its IQ.

### Compound DAO, `0xd9496f2a`

All of its ETH, 723.67, came from the Safe `0x149b41b1` in 21 payments, the largest 308.99 ETH in block 26,629,636.

### Develp, `0x0a6a0b60`

It holds stETH. Lido's registry of node operators, `0x55032650`, paid it 842 stETH in 1,068 payments, and Lido's treasury contract `0x3e40d73e` paid 52 stETH in 11: a node operator's reward for its work.

### Aave's recipient, `0x488c053f`

Aave's Ecosystem Reserve paid in 11,867 AAVE in eight payments, the largest 3,083.4 in block 26,084,198. Nobody else paid in AAVE, the only thing of value it holds.

## Named by a project, but not as its money

`0x0f575355d19f5056415e382ceeecffe0fe8433a9` is Reya's. [Reya's deployment settings](https://github.com/Reya-Labs/reya-deployments-public/blob/b677832a3eebc5b508a44cc9f336b6fcd0255fce/packages/tomls/src/collateral_oft/network/chains.toml#L126-L134) list it as `ethereumFinalAdmin`, `ethereumFinalFeeDeposit` and `ethereumFinalPauser1` of Reya's collateral bridge, and on chain it has the admin role on the bridge's five escrows on mainnet. That names who runs the Safe. It doesn't say that the $5.7M it holds is Reya's own, so the card's `whose` stays open.

Three Safes of the $1 million to $2 million band are like it, and their `whose` stays open too:

- `0xa20864b193a8146de8c97f2a4cebea0305ca30f0`: `FOUNDATION_MULTISIG` in [Moonwell's address list](https://github.com/moonwell-fi/moonwell-contracts-v2/blob/555d69e1bc68329d40e8e66634e9dc08b56921cd/chains/1.json#L428-L430).
- `0xdf2c270f610dc35d8ffda5b453e74db5471e126b`: `safe.ops` in [Abracadabra's settings](https://github.com/Abracadabra-money/abracadabra-money-contracts/blob/46ad8622cfe620b85473b829ca39e2bfb53f858c/config/mainnet.json#L14). Its ETH came through trades and from Abracadabra's own pools; whose money those hold was not read.
- `0x8ac3b96d118288427055ae7f62e407fc7c482f57`: `brave_endeavors`, in [Origin's list](https://github.com/OriginProtocol/origin-squid/blob/1c12e491f4ff38e6de4b87b9bc6bc59072332dd1/src/utils/circulating-supply.ts#L21) of accounts whose OGN doesn't circulate.
