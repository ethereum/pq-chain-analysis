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

## Named by a project, but not as its money

`0x0f575355d19f5056415e382ceeecffe0fe8433a9` is Reya's. [Reya's deployment settings](https://github.com/Reya-Labs/reya-deployments-public/blob/b677832a3eebc5b508a44cc9f336b6fcd0255fce/packages/tomls/src/collateral_oft/network/chains.toml#L126-L134) list it as `ethereumFinalAdmin`, `ethereumFinalFeeDeposit` and `ethereumFinalPauser1` of Reya's collateral bridge, and on chain it has the admin role on the bridge's five escrows on mainnet. That names who runs the Safe. It doesn't say that the $5.7M it holds is Reya's own, so the card's `whose` stays open.
