# The owners' share of what each wallet holds today

For every wallet card of ours that says `mixed` or `operator`: the share of its holdings at block 26,738,500 that is the
owners' own, by three accountings. Made for the census's rulings on #6921 (8265867933, 8269181147) and #6677 (8269811141),
1 January 2027. The table for the census is on #6921, comment 8270434978.

- `shares.tsv`: one line per card. A `mixed` card needs more than 1% in every column.
- `held.py`: the replay. Each transfer in order, at the block's prices. Money that comes back keeps the share it left with.
  Validators' withdrawals, Aave debt and repayments, and USDC that the wallet itself moved between chains are followed.
- `rheld.py`: runs it per card. It reads transfer lists that aren't stored here.
- `former.py`: every owner a wallet ever removed, from its own events.
- `gasall.py`, `fundall.py`: who gave an owner more than half of its ETH at a run of the wallet, by two accountings. The
  idea and the first version are from another session of parithosh's (beea).
- `psafe.py`, `two.py`: a paying Safe under the same owners counts only by its own owners' share at each payment.
- `bw.py`: validators' withdrawals, which no transfer list shows. `more.py`: wallets that the first list missed.

Not covered: owners' money that had just come from someone else, and debts outside Aave. Where the script can't know who
an account is, the card was read by hand, so a low number here isn't a verdict: `avocado-1e1645f5`, `alicenetmultisigwallet-701e55cc`,
`gnosissafe-a8970a66`, `gnosissafe-57981b1e`, `multisigwallet-7da82c7a` and the two issuer wallets `multisign-d48ede10` and
`multisign-f8a1c5c0` are `operator` for reasons on their cards.

Added after the census's answer 8271534419: `hop.py` gives a payment's share at each account on the way, `passthru.py` lists
what had reached an owner in the week before it paid in, and `viaowner.py` keeps the outsiders' part in money that an owner
took out and put back. `shares.tsv` doesn't include that last step: `gnosissafe-dab45322` is 55% with it, `safe-b9f332ab` 11.4%, and 0% with the newest money first, so its `whose` is open (#7154).

## Inputs for four wallets

`inputs/` has what the replay read for `gnosissafe-1859c2ad`, `gnosissafe-fefa1c66`, `safe-2ec96c9a` and `safe-a9e38689`, so that another reader can check it (#7153):

- `0x…-tokentx.tsv`, `-txlistinternal.tsv`, `-txlist.tsv`: Etherscan's rows up to block 26,738,500, without the call data. Tokens without a price are named `unpriced`, because spam tokens carry web addresses in their names; the contract address is kept.
- `pages.tsv`: every page fetched, with its row count. None reached the cap of 1,000 rows.
- `inputs.json`: per wallet, its owners now and before with the blocks, who gave an owner more than half of its ETH at a run, the accounts tied in the end, the prices, the code sizes, and the replay's result.
- `protocols.json`: contracts that pay out from another address, and how the script tells a contract from a person's account.

`0xc9f5296e` appears among the funders of no wallet here, because the census ruled it out (8271534419): it has sent 509,452 transactions.

## Money that only passed through an owner

`shares.tsv` counts everything an owner paid in as the owner's. For five wallets part of it had reached the owner from an
outside account within the week before (50,400 blocks), and that account doesn't count as the owners' (#6921, #7102).
`throughown.py` runs them again with that part kept apart. `through-owners/shares.tsv` has the owners' share of what each
wallet holds today, in two ways: the first three columns count each payment by itself; the next three (`_2`) first count
what an owner had taken out of the wallet as coming back.

- `through-owners/inputs.json`: who passed money on, each payment that carries it with the amount, the accounts counted as
  the owners', the prices, and what was sent to protocols and isn't back, with its share.
- `through-owners/0x…tsv`: Etherscan's rows for each wallet up to block 26,738,500, without the call data.

`gnosissafe-7b852ebc`: $3.5M is in hand, and about $22.2M went into Liquity, Compound and Aave and isn't back. The owners'
share is 98.0 to 99.5% in each of those, so its loans don't change the picture: 1.6 to 1.8% of the whole is the outsiders'.
Its debts aren't taken off, and no side is charged with them.

`through-owners-b12be28a/` has the same for `gnosissafe-b12be28a`, where `0x240cda79` and `0x4a0027ee` passed $2.4M through
its owner. Run it with `PYTHONHASHSEED=0`: the order in which the script visits accounts moves this wallet's result by up
to half a percentage point.
