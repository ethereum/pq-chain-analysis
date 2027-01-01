# Multisigs that can upgrade or drain contracts holding $10M or more

State at block 26,740,000. Every "power that ran" is an `eth_call` at that block, made from the multisig (or from its timelock, where one stands on the way) with the state unchanged except that Multicall3's code stood at the caller for runs of several calls. An upgrade run sets the implementation the proxy already has. `run.json` holds the single-call runs; `tl.py` schedules on the timelocks; `hand.py`, `h3.py`, `h4.py`, `h6.py` and `h9.py` make the others and need the local graph data behind `walk.py`.

| | Multisig | Keys | What it reaches | $M | Power that ran | Wait | Card of what it reaches |
|--:|---|---|---|--:|---|---|---|
| 1 | [`3b0aaf6e`](https://etherscan.io/address/0x3b0aaf6e6fcd4a7ceef8c92c32dfea9e64dc1862) | 5 of 10 | Ethena: USDe bridge adapter, sUSDe, mint contract | 3,214 | owner through its timelock: new bridge peer, moves holders’ sUSDe, new custodian | 24 h with the key of the guard’s listed sender; else 48 h, then 24 h | does not say it |
| 2 | [`4dff9b5b`](https://etherscan.io/address/0x4dff9b5b0143e642a3f63a5bcf2d1c328e600bf8) | 3 of 5 | USDT0: USDT bridge adapter | 2,907 | upgrade | none | does not say it |
| 3 | [`fa7d2a99`](https://etherscan.io/address/0xfa7d2a996ac6350f4b56c043112da0366a59b74c) | 5 of 9 | Polygon: ether and token bridge | 1,639 | gives itself the role that pays exits | none | does not say it |
| 4 | [`7bb41c30`](https://etherscan.io/address/0x7bb41c3008b3f03fe483b28b8db90e19cf07595c) | 2 of 2 (11 keys) | Base: portal, token bridge | 1,361 | upgrade | none | none |
| 5 | [`8baccca3`](https://etherscan.io/address/0x8baccca3e83843555867b3865d7689d099406567) | 5 of 8 | Compound: USDC, USDT and WETH markets, two v2 markets | 814 | upgrade (three markets), admin (two) | 24 h, then 48 h | does not say it |
| 6 | [`5a0aae59`](https://etherscan.io/address/0x5a0aae59d09fccbddb6c6cceb07b7279367c3d2a) | 2 of 2 (15 keys) | Optimism and one more chain: ETH lockboxes, token bridge | 746 | upgrade | none | none |
| 7 | [`187aae17`](https://etherscan.io/address/0x187aae17d4931310b3fc75743e7f16bdc9ed77e9) | 5 of 8 | Aave V4: four hubs | 603 | upgrade | none | none |
| 8 | [`97a90ec9`](https://etherscan.io/address/0x97a90ec950b6bcd9b190b566525b2bb92a2c03a2) | 3 of 5 | Lighter: exchange escrow | 534 | upgrade | 3 weeks; none with four keys of its security council | does not say it |
| 9 | [`cdd57d11`](https://etherscan.io/address/0xcdd57d11476c22d265722f68390b036f3da48c21) | 6 of 10 | ether.fi: bridge adapter | 519 | upgrade | 240 h | does not say it |
| 10 | [`4e59e778`](https://etherscan.io/address/0x4e59e778a0fb77fbb305637435c62faed9aed40f) | 6 of 14 | Mantle: portal, token bridge | 253 | upgrade | none | does not say it |
| 11 | [`eb009215`](https://etherscan.io/address/0xeb0092150dde7348bf577277af30d92ddc940130) and 4 more Safes with the same owners | 3 of 4 | KuCoin: five vaults (`44f1b02d`, `bee64116`, `5b234aaa`, `6d6cc65e`, `651f1d41`) | 235 | upgrade; or gives an account the roles to pay and be paid | none | none |
| 12 | [`a4fb12d1`](https://etherscan.io/address/0xa4fb12d15eb85dc9284a7df0adbc8b696edbbf1d) | 3 of 6 | World Chain: token bridge | 204 | upgrade | none | none |
| 13 | [`8d358b8a`](https://etherscan.io/address/0x8d358b8ae881f8ea92c3d07783abca21727c6309) | 4 of 7 | Hastra PRIME | 161 | upgrade | 24 h | none |
| 14 | [`1fe3fe2d`](https://etherscan.io/address/0x1fe3fe2ddd19ab58b0c56054a5af217afb27ecea) | 4 of 7 | Aster: vault | 160 | gives itself the roles that set validators and the hourly limit | none | does not say it |
| 15 | [`ca302172`](https://etherscan.io/address/0xca30217205742ecdc440b736aa65e0d28bd823c2) | 3 of 4 | Custody wallet `b203e117` | 132 | upgrade | none | says it: the same keys own the wallet |
| 16 | [`33333333`](https://etherscan.io/address/0x33333333bd7045f1a601a1e289d7ab21036fb5ef) | 3 of 5 | USD3 (about $10M can leave at once, the rest is lent out) | 115 | upgrade | 168 h | none |
| 17 | [`369e6f59`](https://etherscan.io/address/0x369e6f597e22eab55ffb173c6d9cd234bd699111) | 1 of 2 (3 keys, or 9) | EigenLayer: stETH strategy | 112 | upgrade | 10 days with 3 keys, none with 9 | none |
| 18 | [`b3696a81`](https://etherscan.io/address/0xb3696a817d01c8623e66d156b6798291fa10a46d) | 6 of 10 | Kelp: deposit pool | 95 | upgrade | 240 h | none |
| 19 | [`62c004a8`](https://etherscan.io/address/0x62c004a89edbd7becbdf54e14779b7e7f5b390f7) | 1 of 2 (3 keys) | Derive: spot vault | 88 | upgrade | one day with 3 keys, none with 6 | does not say it |
| 20 | [`42f38ec5`](https://etherscan.io/address/0x42f38ec5a75accec50054671233dfac9c0e7a3f6) | 8 of 15 | Gnosis: xDAI bridge, Omnibridge | 77 | upgrade | none | does not say it |
| 21 | [`d1e66263`](https://etherscan.io/address/0xd1e6626310fd54eceb5b9a51da2ec329d6d4b68a) | 3 of 5 | Renzo: withdraw queue | 65 | upgrade | 168 h | none |
| 22 | [`76a07f14`](https://etherscan.io/address/0x76a07f14b53a205000d010af6cf96d4a41638629) | 4 of 7 | Compound: institutional USDC market | 55 | upgrade | none | does not say it |
| 23 | [`892bb7ee`](https://etherscan.io/address/0x892bb7eed71efb060ab90140e7825d8127991dd3) | 5 of 9 | Linea: rollup | 31 | gives itself the roles that send the ether to a yield manager of its choice | none | does not say it |
| 24 | [`a4e99d8d`](https://etherscan.io/address/0xa4e99d8dbf3accc7adb7b6d090181f5ae0460a18) | 3 of 5 | USDT0: second USDT adapter | 26 | new bridge peer | none | does not say it |
| 25 | [`24686038`](https://etherscan.io/address/0x2468603819bf09ed3fb6f3efeff24b1955f3cde1) | 3 of 5 | OmniBridge (NEAR) | 23 | upgrade | none | does not say it |
| 26 | [`f92f14a0`](https://etherscan.io/address/0xf92f14a0853199dff4f06740be3d8c279f8a91dd) | 3 of 4 | Custody wallet `e47e5335` | 20 | upgrade | none | none |
| 27 | [`60589964`](https://etherscan.io/address/0x60589964b3aaa034541ce314a70b2c94b9df220b) | 3 of 4 | Custody wallet `26a59bae` | 20 | upgrade | none | says it: the same keys own the wallet |
| 28 | [`52acc443`](https://etherscan.io/address/0x52acc44323b11edc1877ce10e08b087e41845f77) | 3 of 4 | Custody wallet `b5b4da2c` | 20 | upgrade | none | none |
| 29 | [`242dae44`](https://etherscan.io/address/0x242dae44f5d8fb54b198d03a94da45b5a4413e21) | 5 of 9 | Polygon: Agglayer bridge | 18 | upgrade | 72 h | does not say it |
| 30 | [`26b2ec4e`](https://etherscan.io/address/0x26b2ec4e02ebe2f54583af25b647b1d619e67bbf) | 6 of 9 | f(x): pool manager | 18 | gives itself the role that moves assets | 72 h | none |
| 31 | [`2bb6304c`](https://etherscan.io/address/0x2bb6304c9b7c96c41be6286cd586538caec104a5) | 2 of 2 (6 keys) | ETH vault `19449f0f`, owner unknown | 16 | upgrade | none | none |
| 32 | [`3c46c05c`](https://etherscan.io/address/0x3c46c05c2eba8edd0b0f0c8b1d2fbf9fc53ea01e) | 5 of 7 | An OP-stack portal, `9168765e` | 13 | upgrade | none | none |
| 33 | [`4a496227`](https://etherscan.io/address/0x4a4962275df8c60a80d3a25faec5aa7de116a746) | 4 of 11 | An OP-stack token bridge, `4082c964` | 12 | upgrade | none | none |
| 34 | [`cca54b09`](https://etherscan.io/address/0xcca54b0916cee2186b47e9709bedcb7041a8f761) | 3 of 5 | Scroll: messenger | 11 | upgrade | none | does not say it |
| 35 | [`08ae0946`](https://etherscan.io/address/0x08ae09467ff962af105c23775b9bc8eaa175d27f) | 3 of 6 | Moolah lending market (Lista) | 10 | upgrade | 24 h | none |

Values are prices of the holder scan of 30 December; Hastra PRIME and USD3 were read by a second session. "Keys" in brackets is the smallest number of plain keys when some owners are Safes themselves.

**Five groups I had left out do have the power**, found when every target was read again for all its controllers and not only for who can replace its code (`fork/second-doors.txt`, `fork/etherfi-owner.txt`):

| Safe | Keys | Reaches | $M | Power | Wait |
|---|---|---|--:|---|---|
| `2aca7102` | 4 of 7 | ether.fi: weETH bridge | 518 | names the trusted sender | 48 h |
| `4f05f11c` | 3 of 4 | Compound: wstETH market `207158a2` | 55 | approves an account to move its tokens | none |
| `c2a61fe7` | 3 of 4 | two custody vaults, owner unknown | 28 | replaces the code of the multisig that owns them | none |
| `482baa3f` | 2 of 2 (6 keys) | ETH vault `19449f0f` | 16 | sends its ETH | none |
| `7e10a625` | 5 of 9 | Chainlink: operator staking pool | 13 | names a slasher that pays itself | 31 days |

Left out, no power to take funds found: Morpho Blue's owner (sets fees), StakeWise `fd8100aa` (only registered versions), a Symbiotic vault's `5721ce64` and `9c729226` (a new version needs the vault owner, which is unset), a post-quantum vault `7d37fff7`, and Linea's `b8f5524d` (it can only schedule).

Below $10 million (`below.py`, `low.json`): 103 more multisigs reach only contracts under that amount, 118 of them holding $343M. Whether each can take the funds isn't tested yet.

## Three runs from keys to emptied contracts (`fork/`)

An anvil fork at the same block. Each owner approves the transaction hash from its own account, which stands for a forged owner signature; an unrelated account then calls the Safe's `execTransaction`. With one approval short every Safe answers `GS020`; with the last signature by a key that is no owner, `GS026`.

- `poly.py`, `polygon.txt`: Polygon's Safe `fa7d2a99`, five keys.
- `vaults.py`, `kucoin-vaults.txt`: KuCoin's five vaults, three keys each. The team is named by [its proof of reserves](https://assets.staticimg.com/cms/media/mMNDYiZPnS2HdnBYksGU5tppWNqq0F2cXPhmBrL7B.pdf), which lists all five vaults.
- `aster.py`, `aster.txt`: Aster's Safe `1fe3fe2d`, four keys.

## The other 32 rows, from keys to emptied contracts (`fork/`)

`run.py`, `special.py`, `ethena.py` and `short.py` on the same fork. Outputs: `no-wait.txt`, `with-wait.txt`, `ethena.txt`, `usd3.txt`, `one-key-short.txt`. In an upgrade run the new code sends every priced token and all ether to a test account (`D.sol`). Every contract ended with nothing left of its priced tokens and ether (stETH leaves one wei), with two exceptions:

- sUSDe: the run takes the shares of its five largest holders found, 59.8% of all shares, and redeems them for 473.7M of 792.5M USDe. Each further holder needs one more pair of calls in the same batch.
- USD3: of 114.9M USDC in assets, 10.4M can leave at once. The rest is lent out.

Where a timelock stands, execution before the wait was refused. With one owner key short every Safe answers `GS020`; the four older wallets record the transaction and don't execute it.

- `ethena.txt`: the Safe's guard `0x74abe780` accepts only a listed sender, a plain account (`0x352040dc`), and no owner is listed. Run A uses five owner keys and that account's key. Run B uses five owner keys alone: they schedule the guard's removal, wait 48 hours, remove it, and then go through the 24-hour timelock.
- Derive's Safe has a guard, `0xe5e3114d`, which lets it act only in a block that one listed builder has marked. The registry it asks lets calls with a gas price of 0 pass, and the runs in `no-wait.txt` and `ten-largest.txt` used 0, so they didn't meet it. `derive.py` and `derive.txt` use a real gas price: the six keys are refused in an unmarked block, pass in a marked one, and remove the guard themselves after seven days.
- Derive's Safe has a second owner, a timelock. The 3-of-5 Safe `0x169a99b9` orders there, and each of its five owners may execute. `derive-timelock.txt`: three keys place the order in a marked block, wait a day, and empty the vault in another marked block. Two keys are refused.
- EigenLayer's Safe `369e6f59` has a timelock as second owner too. The 3-of-5 Safe `0x461854d8` both orders and runs there. `eigen-timelock.txt`: three keys empty the stETH strategy after ten days; two are refused.
- Scroll's Safe `cca54b09` controls two timelocks. `with-wait.txt` used the one with a three-day wait. The other, `0x0cd4c0f2`, has no wait and already holds the role that upgrades the messenger. `scroll-no-wait.txt`: three keys order and run at once, and all 7,072 ETH leaves.
- ether.fi's adapter `cd2eb13d` has a second route that the count missed, because it read only who can replace the code. Its owner is a timelock of two days, `0xcd425f44`, ordered by the 4-of-7 Safe `0x2aca7102`. `etherfi-owner.txt`: four keys name a new trusted sender and lift the rate limit, and one message of that sender takes all 302,655 weETH.
- The first Ethena attempts in `with-wait.txt` failed on the guard; `ethena.txt` replaces them. The World run in `no-wait.txt` missed WLD; `with-wait.txt` has the full one. The first USD3 run there upgraded and took nothing; `usd3.txt` replaces it.
- USDT0's second adapter and Ethena's adapter: the run delivers the message of the new peer from the LayerZero endpoint's address, which stands for a true message from the attacker's own contract on another chain.
- Lighter: `startPreparation` was refused before the three weeks, and the upgrade went through after them. The security council `0x92b12c9d` (4 of 7, all plain keys, none shared with the Safe) can end the wait: with its four keys too, the escrow was emptied without waiting (`cut.py`, `lighter-cut.txt`).
- Compound: 24 hours in the first timelock and 48 in the second, 72 in all.
- f(x): the assets go to a strategy contract of the attacker's choice.

`owner-keys.py` and `owner-keys.json`: for the ten largest rows, the transaction in which an owner's signature shows its public key. For each Safe of those rows, and each Safe behind them that a run used, at least as many plain owners as its threshold have shown their key this way or by a transaction of their own. Not every owner has: Mantle's Safe has nine known keys of fourteen, ether.fi's eight of nine.

`fork/ten-largest.txt` repeats the runs of the ten largest rows with every token that `tools/tokens.json` prices, such as Base's 100,950 cbETH, which the first runs didn't move; `polygon.txt` does the same for Polygon. `val.json` holds the balances and prices. `gen.py` and `rows.py` wrote the ten cards.

`fork/kucoin-owner-keys.json`: KuCoin's five Safes and their four owners have never sent a transaction, so these Safes show no key. The same four keys also sign for the five Safes that pay from the vaults (4 of 7), and their signatures there show all four public keys.

## The 187 contracts of $10M or more without a controller (`none.py`, `cls.py`, `cls.json`)

$190.1 billion at block 26,740,000, sorted by code, roles and events. "Voting" means the last account on the way up is the executor of Aave's governance or the pause proxy of Sky's; both were read from the role and `Rely` events, not from names.

| What it is | Contracts | $M |
|---|--:|--:|
| Can't be changed, and nobody but users moves the money (ETH deposit contract, WETH, wstETH, Uniswap, Curve and Pancake pools, Liquity, old refunds, two Tornado pools, Distribution, a Symbiotic collateral, and five Parity wallets whose library `863df6bf` has no code) | 43 | 159,650 |
| Voting: Aave v2, v3 and Spark tokens, Sky's joins, vaults and proxies, a crvUSD market | 40 | 17,965 |
| Accounts and escrows that have a card already, or a card for the contract that rules them | 89 | 11,267 |
| Four copies of BitGo wallets whose cards wait for their parents | 4 | 50 |
| A wallet with its own key holders and no card, `7da82c7a` | 1 | 16 |
| Ruled by one plain key | 4 | 111 |
| Ruled by a multisig: run below | 4 | 841 |
| Voting, with a multisig that can only order: Grove's pocket `2cd29609` (`fork/grove.txt`) | 1 | 100 |
| Not established: Morpho's Midnight `471686c4` | 1 | 68 |

`fork/third-doors.txt`, with a gas price above zero:

| Contract | Holds | Keys | Wait |
|---|---|---|---|
| ether.fi's restaker `1b7a4c37` | 501,844 stETH ($773M) | 6 of 10, Safe `cdd57d11` | 10 days |
| Starknet ETH bridge `ae0ee0a6` | 16,822 ETH ($26M) | 2 of 6, Safe `83c0a700` | 8 days |
| the same | the same | 9 of 12, Safe `15e8c684` | none |
| Treehouse's strategy `60d2d94a` | 14,999 weETH ($26M) | 5 of 7, Safe `22261b4d` | 5 days |
| Starknet token bridge `e3cbe3a6` (USDC) | 16.4M USDC | 3 of 4, Safe `ff57a3bb` | none |

`plain-keys.md` has the 18 contracts that lead to a plain key. The first figure given for them, 34, counted storage slots read one or two bytes off.

Grove's pocket: the 2-of-4 Safe `9184ddbc` can order any role in Grove's exchange, and after seven days that order would let a stranger name a pocket of his own and take all 100 million USDS. Only Grove's proxy `1369f7b2` may run the order, and that proxy obeys Sky's pause proxy. The Safe, its owners and a stranger were refused.

No proxy among the 187 points at code that is gone, except the five Parity wallets.

## Multisig wallets of $10M or more without a card (`uncarded-wallets.tsv`, `uncarded-wallets.json`, `w103.py`)

136 multisig wallets held $10M or more at block 26,740,000. 103 of them, with $5,657M, are the address of no card in `findings/`, `triage/` or `fixed/` on main of 31 December. None is in `results/`, in a lane of `review/`, or in the file names of an open pull request. All libraries have code. 95 are Safes. Eight are older wallets whose owners confirm by their own transactions; the four with verified source have no `ecrecover`.

## The 25 multisigs that reach only contracts below $10M, $5M or more each (`fork/five-million.txt`)

Nineteen can take what they reach, one short of the threshold refused each time. Four have no such power alone: Rain's `eb0566b1` (it can only allow a function that the 4-of-7 Safe `6454cf01` then calls; with both sets of keys, six in all, the four contracts are empty at once: `fork/rain-two-safes.txt`. Three keys do it as well: the credit line's borrower is one ECDSA key, and by accepting a loan that falls due at once it lets `eb0566b1` name itself operator. Once any loan is overdue, `eb0566b1`'s two keys are enough, and once the loan is repaid, `6454cf01`'s four: `fork/rain-line.txt`), Morph's `b822319a` (it orders in a timelock that only `f101f7f5` may run), a Symbiotic vault's `9f46cf0a`, and Juicebox's `af28bcb4` (it sets a fee of at most the code's cap and lists new terminals). For the Symbiotic and Juicebox contracts the owner's functions were only read; nothing was run. `8b884f80` and `81698f87` have cards. `4e59e778`, already carded for Mantle, also reaches Mantle's staking contracts.

The KuCoin team's four keys open four more vaults: the owners of `9545fdbd`, `15c363bf`, `2c753c40` and `1213099d` are the owners of KuCoin's five Safes. KuCoin's list of 30 November doesn't name these vaults.

## Second escrows under the same Safe

Some of these Safes can also empty an escrow that the runs above didn't try. `fork/second-escrows.py` runs the same test for each: one key too few is refused, then the forged owners put new code in and every token leaves. It lists tokens by address and also moves tokens that `tools/tokens.json` has no price for. Output: `fork/second-escrows.txt`, at block 26,740,000.
