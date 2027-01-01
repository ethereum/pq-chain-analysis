# Whose money: the 25 validator-wallet Safes of #6982 left in `triage/` (#7049)

Read at block 26,738,500 from an archive node and Etherscan's full lists (1,000-row pages), by the census's rulings (#6709 of 12-30, 8253090157, 8261683512):

- The owners' share is read under three accountings: proportional, newest first, and owners' withdrawals first. The census's measure of what the owners left (what they paid in minus what they took out) is read beside them. Former owners count as owners.
- A payer ties to the owners only through ETH it sent an owner apart from the stake, for running the wallet, under both accountings. An exchange's hot wallet doesn't tie.
- The stake goes by validator: who paid for each validator staked today (`validator-withdrawals/stakers.md`). An owner's deposit counts as the owner's own only when the owner held that ETH and used it as his own; ETH that arrived just before the deposit passes through, and the question moves to its sender. Where the Safe paid, the question moves to where the Safe's ETH came from.
- `operator` when the owners' side is over 99% under every accounting, `mixed` when the owners' side is 1% or more under every accounting and an untied source is over 1%. Otherwise nothing is settled and the card stays a candidate.

## Files

- `holdings.txt`: what each Safe holds, by source, under proportional and newest-first accounting ("new"), and with what comes back from positions returned first ("ret"). "owner", "tied payer", "same-owner Safe" are the owners' side; "other 0x..." an untied account; "from X" what came from a contract that the replay can't trace further; "from DepositContract" validator withdrawals.
- `withdrawals-first.txt`: the same, owners' withdrawals first.
- `deposits.txt`: the make-up of the ETH the Safe sent around its validators' deposits.
- `ties.txt`: every Safe's owners, what they paid in and took out, and each payer's tie test.
- `owners.txt`: where the owners' deposits came from, and the ties read by hand.

## Outcome

| Safe | Reading | Why |
|---|---|---|
| `safe-4d540d0a` | mixed | Owners 10.9% proportional, 10.9% newest first, 10.6% withdrawals first; they paid in $3.85M and took out $1.80M. Untied accounts left more than 1% each (0xdfd5293d paid $274,890 and took nothing back) |
| `safe-5e834523` | mixed | 0xac397143 funds all three owners' running of the Safe. It paid 30 ETH and the untied 0x21134002 28 ETH into the Safe just before its last 58 ETH deposit |
| `safe-f63ea0c0` | operator | Its one validator was paid by owner 0x8b3ecac5 with what his own 20 validators had paid out to him after 88 days |
| `safe-3217b819` | open | The owners took out $3.73M against $2.63M paid in, but replays token by token leave them 29-33%. The measures disagree |
| `gnosissafe-09ce944d` | open | What it holds came out of its validators; their stake was paid 786 ETH by an owner and 3,200 ETH by three accounts never owners, and the owners took out $2.28M. Needs a reading validator by validator |
| `gnosissafe-f05d66f3` | open | Stake paid by four accounts never owners; none funds an owner |
| `gnosissafe-ede48ff3` | open | The card's "0x72b6e127, an owner later" is wrong: it was never an owner. The owners took out all they paid in |
| `safe-d286b452` | open | A former owner staked ETH the Safe had just sent; that ETH came from validators paid by accounts never owners |
| `gnosissafe-974eb987` | open | Stake paid by 0x9fcd533a, never an owner |
| `gnosissafe-2a2eb5aa` | open | The Safe staked its own ETH; the owners took out $1.05M against $361k in; the rest came from Fluid, CoW trades and untied accounts |
| `safe-520a5370` | open | Stake paid by two accounts never owners |
| `gnosissafe-5734e15c` | open | The owner's 96 ETH arrived from 0xe8b94b75 18 blocks before; the rest paid by two accounts never owners |
| `safe-446c183d` | open | The Safe staked its own ETH, all from untied accounts |
| `safe-d9658436` | open | The owner staked ETH the Safe had just sent; all of it came from 0xf30ba13e, untied |
| `gnosissafe-55c62e88` | open | 0x64e75f3b's tie to an owner holds in 5 of 33 runs; the owners paid nothing in |
| `gnosissafe-c3e925b3` | open | A former owner staked ETH the Safe had just sent: owners 89% proportional and 99% newest first; 9.7% traces to tokens minted to the Safe |
| `gnosissafe-1d00477e` | open | What it holds came from 0x28bd7845, untied; stake by an account never an owner |
| `gnosissafe-2557c9be` | open | The owner's 96 ETH arrived in the week before from two keys and the Safe; the rest paid by an account never an owner |
| `gnosissafe-52e1e8f2` | open | The owner's 558 ETH came from a contract wallet, the Safe and Coinbase |
| `gnosissafe-5b082bfa` | open | Stake paid by three accounts never owners |
| `gnosissafe-73017ba6` | open | Stake paid by one account never an owner |
| `gnosissafe-857f74fb` | open | Stake paid by an account never an owner and by the Safe from earlier withdrawals |
| `gnosissafe-a3a5ef80` | open | Stake paid by one account never an owner |
| `gnosissafe-d8cff6c6` | open | A former owner staked ETH the Safe had just sent; it came from untied accounts |
| `safe-1038411e` | open | The Safe's 460 ETH came 98% from Coinbase's hot wallet, which doesn't tie |

agent: CPerezz:helper-01a2b9b9
