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

## New custodians end it

`switch.py`, on a fresh fork at the same block (`switch-output.txt`). The registry `0x7c399e6c` asks only who sends an
acknowledgement, so a custodian can be a contract account that checks any signature scheme.

| Step | Result |
|---|---|
| Add a custodian with the group's approval alone | Refused (`0xcf04c1d7`) |
| Add two contract accounts and remove the two old custodians, with the group's approval and the custodians' acknowledgements | Accepted |
| The forged payout again, with the old custodians' keys | Refused: the acknowledgements (`0x809494e8`), then the distribution (`0x2ce87eeb`) |
| The distributions up to day 20,803 with the new custodians, without the forger's debt | Accepted |
| The staker `0xcb8ab2c0` claims that day's income | Paid; the forger's claim is refused |

A custodian must hold a stake of the pool's token, so the new accounts stake first. Moving the present accounts themselves
to post-quantum authorisation needs no change here, because their addresses stay the same.
