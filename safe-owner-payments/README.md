# Which Safes were paid by their own owners

For the Safes of #6610: whose money is it, by the census's test on #6632 (limbs 1 and 2)? Read on 2026-12-30, payments from block 10,000,000 to 26,738,500.

**Files**

- `limb1.txt`: Safe, then the payments by its owners that the card cites (owner, token, block). Together they are worth at least 90% of what the Safe holds net of its debt.
- `limb2.txt`: the same with a payer that isn't an owner but sent ETH to an owner who ran the Safe after that (the script checks the order of the blocks). The second column names payer, owner and the two transactions.
- `whose.py`: writes the checks into a card. It reads every payment again from a node and refuses a payer that isn't an owner at the block, or payments below 90%.

Addresses are shortened: the first 7 hex digits of a Safe, the first 6 of a payer, the first 4 of a token.

**How the payers were found**

1. Owners, past and present: Xatu's `canonical_execution_logs`, `SafeSetup` and `AddedOwner` of each Safe.
2. Payments: `canonical_execution_erc20_transfers` for 20 large tokens and `canonical_execution_transaction` for ETH, filtered on the first 7 digits of the receiver. Use `DISTINCT` on transaction and log index, since rows repeat, and `GLOBAL IN` for a subquery on another distributed table. All 290 Safes take about a minute.
3. Values at the prices of block 26,738,500, so an old payment counts at today's price.

**Left out by hand:** a Safe where plain accounts that meet no limb paid in more than its owners did.

**Limits**

- ETH sent through another contract and tokens outside the 20 don't show.
- A payment proves what came in, not that the same money is still there.
- `tx` checks stand in for ETH where the Safe logs nothing. The check tool reads only the receiver and the outcome; the sender and the amount were read when the check was written.
