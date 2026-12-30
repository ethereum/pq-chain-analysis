# The keys behind vaults that decide where depositors' money goes

Who can take the deposits of a Euler, Yearn V3 or BoringVault-style vault by forging the keys of the Safe that owns or governs it? Forks of block 26,738,500, for #209. Every test first shows that keys that aren't owners, and one forged key too few, are refused.

| Safe | Keys | What it controls | Way | Wait | Taken in the run | Output |
|---|---|---|---|---|---|---|
| `0xcea8039076e35a825854c5c2f85659430b06ec96` (ether.fi) | 4 of 6 | five Liquid vaults through a timelock; four vaults directly | opens the vault's `manage` to anyone, then sends its tokens out | 24 hours; none for the four | about $104M in tokens with a price, plus 101M ETHFI and 19.7M mGLO | `run-boring-etherfi-*.txt` |
| `0xfeb4acf3df3cdea7399794d0869ef76a6efaff52` (Yearn) | 6 of 9 | nine Yearn V3 vaults | adds a strategy of its own through a timelock, then lends it everything | 7 days | $44.4M | `run-yearn-governance.txt` |
| `0xb8fc49402df3ee4f8587268fb89fda4d621a8793` (cap USDC) | 3 of 5 | one Yearn V3 vault, as role manager | gives itself every role, adds a strategy of its own | none | $34.8M | `run-yearn-cap.txt` |
| `0xb7cb7131ffc18f87eec66991becd18f2ff70d2af` (Lombard BTC Vault) | 4 of 6 | one BoringVault through a timelock | as ether.fi's | 48 hours | 580 BTCoc, 1.0 LBTC, 0.4 cbBTC | `run-boring-lombard.txt` |
| `0x81ad394c0fa87e99ca46e1aca093bee020f203f4` (Euler's USD0 vault) | 6 of 11 | one Euler vault and its price router | sets a price for a worthless token, takes it as collateral, borrows all that isn't lent out | none | 13.35M USD0 | `run-euler-usd0.txt` |
| `0x418c1f1f83cf34c0ea8bcfce951c5d7531789754` (Kiln) | 3: of its four owners, three; one is a plain key, two are Safes that act on one key | the shared code of 109 active vaults (127 ever created), through one beacon | gives the vaults new code that sends their deposits out | none | from the twelve largest vaults: 176.0M aEthUSDT, 67.2M aEthUSDC, 22.4M cUSDCv3, 53.0M steakUSDT, 22.1M steakUSDC, 16.0M bbqUSDT, 3.9M gtusdtf, 1.7M gtUSDC | `run-kiln.txt` |
| `0x81698f87c6482bf1ce9bfcfc0f103c4a0adf0af0` (Mellow) | 5 of 8 | the upgrade admins of Mellow's vaults, stRATEGY and those behind Lido Earn among them | gives 19 contracts new code that sends their tokens out | none | 27,025 wstETH, 4,411 rsETH, 9.4M sUSDe, 3.5M USDe, 1,074 ETH and small amounts, about $76M; debts in Aave and Spark are left standing | `run-mellow.txt` |
| `0xf56d660138815fc5d7a06cd0e1630225e788293d` (WETH Mix, USDC Mix) | 3 of 7 | two Morpho V2 vaults with adapters of their own | a new owner calls the money back from the vaults' adapters and lends it through an adapter it wrote | none | 8,286,558 USDC and 5,685 WETH | `run-mix.txt` (`MorphoV2Adapters.t.sol`) |
| `0xa08a0dc480bd60d1d56c8eec6c722125eafea982` (Nest) | 3 of 6 | two BoringVaults through timelocks | as ether.fi's | 48 hours; `0xa042a627` (2 of 3) can cancel on the first | 792,450 USDC and 33.9M OALS2T, a token without a price on chain and, from three vaults of the second timelock (only the same Safe cancels), 7.39M nPRIME, 0.1M nAPRIME, 111,388 USDC and 322 USDT | `run-boring-nest.txt`, `run-boring-nest-2.txt` |
| `0xce1ce7c7f436dcc4e28bc8bf86115514d3dc34e8` (Maple's operational admin) | 3 of 5 | who may borrow from and run Maple's Syrup pools | names itself pool delegate and borrower, calls money back from an Aave strategy, lends the pools' cash to itself without collateral | none | $228.7M: 71.0M USDC, 63.6M USDT, 94.2M USDG | `run-maple.txt` |

Nobody reacts in the runs. Money that a vault has lent out or locked elsewhere isn't counted.

`subVaultLiquidETH` shares taken from Liquid ETH are not counted, because the run takes that vault's own weETH.
