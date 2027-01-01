# Whose money: the #6980 and #6981 Safes left in `triage/` (#7039)

These are 49 validator withdrawal Safes, read at block 26,738,500 by the census's rulings: the stake goes by validator, and former owners count as owners.

- `operator`: the owners' side is over 99% under every accounting.
- `mixed`: the owners' side is at least 1% under every accounting, and a source nothing ties to an owner is over 1%.

Cards that are neither stay open on #6677, each with its reason.

## Files

- `bykey.txt`: today's validators (validator records at `19826af2`), matched by public key to the deposit transactions of the wallet and of its payers (`paid.tsv` at `9f6a6924`), with the wallet's EIP-7251 consolidation requests and where each merged key was deposited.
  - One key can have both a switch request and a merge request, so the split between "self switches" and "merged sources" can differ from run to run.
  - Neither count ever has a deposit that was not found.
- `dd3b1aa2.txt`: how `dd3b1aa2`'s stake came back and was staked again.
  - The Safe put 3,201 ETH into P2P's depositor `0xbbb56e071f33e020daeb0a1dd2249b8bbdb69fb8` at blocks 22,803,388 to 22,803,560.
  - P2P's fee distributor `0x56a080fb` paid 3,218 ETH back to the Safe in one transaction at block 23,479,187.
  - The Safe staked 3,201.5 ETH again at block 24,955,598. That deposit holds both validators it has today.
- `deposits.txt`: what each ETH payment out of a Safe was made of, in the window of its own deposits, under proportional and newest-first accounting (`dep7049.py`).
- `owners.txt`: where the owners that paid `2ef3e4bf`'s and `a09f3431`'s stake got the ETH, and the owners that the Safe which sent it shares with them.
- `ties.txt`: for each payer that is not an owner, the ETH between it and the wallet's owners and former owners, in both directions.

## Outcome

| Card | `whose` | Why |
|---|---|---|
| `a76145bd` | operator | All 98 validators were deposited by owner `0x1dd01835`, with ETH he had held for over a year |
| `dd3b1aa2` | operator | Both validators come from the Safe's deposit at 24,955,598, which was P2P stake the Safe had paid with owners' ETH |
| `3fd8462e` | mixed | The owner's 2,816 ETH plus the Safe's 288 ETH; `0xa80d0c69` gave 2.2% to 2.4% of the stake |
| `1f957b44` | mixed | All 100 validators were deposited by `0xcd60766e` and `0x7bff2ffd`, as the card says |
| the other 45 | open | Listed on #6677 with a reason each |
