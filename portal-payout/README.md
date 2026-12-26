# A false state on World Chain and BOB, run to its payout

What does a dispute won on a forged blob opening release? Runs on a mainnet fork (anvil) at block 26,700,000, every
contract running its real code and every call sent as the real account. The dispute itself was not played: the run posts a
false state as the chain's proposer, lets the clock run out unanswered, and withdraws against it.

| Step | World Chain (`op_wc.log`) | BOB (`op_bob.log`) |
|---|---|---|
| Another account posts a state | refused | refused |
| The proposer's key posts a false state | accepted | accepted |
| Settled for the proposer after the game's clock | 3.5 days | 12 hours |
| Withdrawal before the portal's delays are over | refused | refused |
| Withdrawal eight days later | 4,534.38 ETH, 824,115,062.52 WLD, 155.63 WBTC, 2,001 UNI, 4 USDC | 480.19 ETH, 9.34 WBTC, 129,562.63 USDT, 6,951.90 DAI, 1.93 rETH |
| The guardian blacklists the game first | withdrawal refused | withdrawal refused |
| The owner sets another game contract after the false state was posted | withdrawal still pays | withdrawal still pays |

`port3.py` reads the program hash (`absolutePrestate`) of the latest game of each chain on the two PreimageOracles, at
blocks 26,438,999 and 26,700,000. Mode, Zora and Metal (chains 34443, 7777777 and 1750) carry the placeholder
`0xdead0000…`, for which no program exists: a step from the program's start can't be proven there, so a blob opening
decides no dispute.

`port2.py` reads each portal's roles into `port.json`. Run: `op1.py "World Chain"` or `op1.py BOB`, fork port in `FP`.

## Boba and Zircuit (added for #5394)

The same run on two more chains whose games read the same PreimageOracle. `port4.py` reads their roles.

| Step | Boba (`op_boba.log`) | Zircuit (`op_zircuit.log`) |
|---|---|---|
| Another account posts a state | refused | refused |
| The proposer's key posts a false state | accepted | accepted |
| Settled for the proposer after the game's clock | 3.5 days | 3.5 days |
| Withdrawal eight days later | 1,164.01 ETH, 733,721.14 USDC, 6.92 WBTC, 134,707.76 DAI | 746.31 ETH, 2,834,130,028.89 ZRC, 186.59 weETH, 113,514.12 USDT, 1.98 WBTC |
| The guardian blacklists the game first | withdrawal refused | withdrawal refused |
| The owner sets another game contract after the false state was posted | withdrawal still pays | withdrawal still pays |
