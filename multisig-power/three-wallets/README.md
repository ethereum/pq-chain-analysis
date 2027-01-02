# Three wallets that control other people's money

Each run forks mainnet, puts test keys in the places of as many owners as the Safe needs, signs Safe transactions with them, and counts what the attacker ends up with. Before that it checks that keys which are not owners are refused, and that one key fewer is refused.

| Safe | Keys | What the run takes | Wait | Who could stop it | Output |
|---|---|---|---|---|---|
| `0x5be9a495` (World Liberty Financial) | 3 of 5 | 73,954,858,034 WLFI and 11,830,396 USD1: what the Safe holds, five Safes whose one owner it is, the vesting contract, the staking contract and the WLFI pool of Chainlink's bridge | none, one transaction | nobody | `world-liberty.txt` |
| `0x38afc3aa` (MEV Capital) | 2 of 5 | 1,426,485 USDC, 224 WETH, 216,916 USUAL, 468,493 USR, 24,090 EURCV, 3,165 USDCV from ten Morpho vaults it owns | three days | the guardian, on the six vaults that have one (`mev-guardians.txt`) | `mev-first-version-vaults.txt`, `mev-second-version-vault.txt` |
| `0x81ad394c` (Usual) | 6 of 11 | 4,709,902 bUSD0 from Euler's vault 0xf037eeeb, beside the 13.35 million USD0 of the vault 0xd001f0a1 that was run before | none | nobody | `usual-euler-busd0.txt` |

On the six vaults with a guardian, the forged keys can't replace it or shorten the wait before their own market could open, and it can cancel all three steps. The guardians are Usual's Safes `0x6e9d65ec` (four vaults) and `0x66ed8855` (one), and the Aragon DAO `0x777498d0` (one). Whoever also forges the keys of such a Safe takes that away.

Usual's first Euler vault holds the reserve of USD0: the Safe `0xdd82875f` has 89.4% of its shares and `0x81ad394c` itself the other 10.6%. So the 13.35 million USD0 are also counted in the run on that reserve. The bUSD0 vault has other depositors, and neither Safe holds its shares.

Blocks: 26,740,000 for World Liberty, 26,738,500 for the other two.

Commands, with an archive node in `RPC`:

- `forge test -vv --match-contract Wlfi`
- `SAFE=0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db VAULTS=<addresses> forge test -vv --match-contract OwnersV1` (first-version vaults; the addresses are in the output)
- the same with `--match-contract Guard --match-test guard` (who can cancel)
- `SAFE=0x38afc3aa2c76b4ca1f8e1daba68e998e1f4782db VAULTS=0x9480034d908989b006d78bdbbd7bd509c92e8bbc forge test -vv --match-contract OwnersV2`
- `SAFE=0x81ad394c0fa87e99ca46e1aca093bee020f203f4 VAULT=0xf037eeeba7729c39114b9711c75fbccca4a343c8 forge test -vv --match-contract EulerV`

The two runs over the Morpho vaults are separate. They can be added: the markets that both draw on had 1.77 million USDC free each at the block.

`Owners.t.sol` and `EulerV.t.sol` are the tests of `morpho-vault-owners/` and `vault-owners/`, run on other wallets.
