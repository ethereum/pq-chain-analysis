# StakeWise vaults: what six forged oracle keys take from each

Forks of Ethereum at block 26,700,000, one per vault, for the 43 `ethvault-…-forgeable-rewards-root` entries. `run.txt` names each vault before its numbers (the names were added to the output afterwards, in the order of the list in the test).

The Keeper's owner adds six test keys as oracles, which stand for six forged ones. Two rewards roots, one Keeper delay apart, do the rest. The first reports almost the whole vault as lost, so shares cost almost nothing and a deposit buys nearly all of them. The second reports the assets back. The attacker's exit is paid from the ETH the vault has free; what is left stays queued and is paid as validators withdraw. In every run, the same root signed by six keys that are not oracles is refused.

The deposit is a tenth of the vault's assets, but at least 1 ETH and at most 100.

- In 42 vaults the attacker gains, counting what is queued.
- `0xdbae7490` takes all of its gain as the operator's fee. The attacker gains nothing there; the stakers' earlier shares fall to 0.05% of the assets, and the fee recipient holds the rest.
- Fifteen of the vaults hold no more than a gwei or two. They show that the code behaves the same, not that anything is at stake.

Run: `RPC=<archive node> FROM=0 TO=43 forge test -vv`.
