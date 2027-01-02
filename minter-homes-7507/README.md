# Thirteen LayerZero minters of #7507: every route, both ways in, and where forged tokens can go

Ethereum was read at block 26,740,000. The other chains were read once at their latest state on 2027-01-02, over public endpoints.

- `routes.txt` (`rt.py`): each contract's routes, with the fewest keys of the verifiers each one asks for, and who may switch them (`D`) and owns the contract (`O`).
- `run.txt` (`M7507.t.sol`): the account that may switch the verifiers names itself and has an invented message mint, for all thirteen. For GLUE and COQ, also a forged message on the route that needs the fewest keys.

## The other ends

| Token | Other ends that mint and lock nothing | Ends that lock the original |
|---|---|---|
| DUMP | Base | none |
| BOOM | BNB Chain | none |
| YU | BNB Chain, Base, Solana | none |
| DEUS | Base, Peaq, Solana | none |
| GOD | Arbitrum, Arbitrum Nova, Base | none |
| GLUE | BNB Chain, Avalanche, Polygon, Arbitrum, OP Mainnet, Base | Glue's own chain did not answer, so its end isn't read |
| HARAMBE | BNB Chain, Arbitrum, Base | none |
| COQ | Mantle, Arbitrum, Base | Avalanche: 635,849,705.70 COQ |
| FreePavel | BNB Chain | none |
| SPICE | Arbitrum | none |
| stNIBI | Polygon, Arbitrum, Base | Nibiru: 2,076,246.22 stNIBI |
| TNT | BNB Chain | none |
| YALA | BNB Chain, Base | none |

Both locks pay out their whole balance when called as the endpoint with a message from the Ethereum contract. They refuse one unit more, another sender and another caller (`h2.py`: Avalanche block 104,669,838, Nibiru block 54,286,418). Those payouts were simulated as calls; the verifiers of those two chains were not forged.

## On Ethereum

- **YU:** Yala's PSM `0x0b4e03ec` would pay USDC for YU, and held 0.014195 USDC.
- **DUMP:** the dividends contract `0xbe24af48` held no ETH.
- **HARAMBE:** `redeem()` needs the whole supply in one hand, and the NFT it would give belonged to `0xccfdc6a4`, not to the contract.
- **SPICE:** `totalSupply()` answers with two old snapshots, 22,179. `localSupply()`, the tokens that exist on Ethereum, answers 2,218,938.78.
