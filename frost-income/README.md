# What a forged group approval pays out of the income vault

Run on a fork of Ethereum at block 26,720,000 (`run.py`, output in `output.txt`), for #5792.

The approval of the 2-of-2 signing group is written into the approval contract `0x4e677e6d`, as a forged group
signature would leave it. The vault is `0x2e47dccd`.

| What the forger has | Result |
|---|---|
| The group's approval alone | Refused (`0x2ce87eeb`): the vault also asks for both custodians' acknowledgements |
| The approval and both custodians' acknowledgements, sent from their accounts | Accepted: the distribution of day 20,797 records a debt of the forger's choice to the forger |

After the distributions up to day 20,803, the first with income, the forger called `claimReimbursement` and received
190,550,000,000 units of the pool's shares, all the income of that day. The vault went from 340,550,000,000 to
150,000,000,000 units (18 decimals; the sums are far below a cent).

The two custodians are plain accounts that have sent transactions, so their public keys are known.
