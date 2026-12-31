# What five keys of Rocket Pool's oracle committee reach

- `committee-run.txt` (`committee-run.py`, `RP.sol`): on a fork of block 26,740,000, four votes are refused and five put new code in place for the minipools, the megapools, the deposit pool and the node staking contract. The run then mints rETH, takes the vault's RPL and has real minipools and megapools order a validator to merge and to exit.
- `minipools.tsv`: the 10,571 minipools at block 26,740,000 whose status is Staking, that aren't finalised and hold less than 8 ETH, so their validator hasn't been paid back. 9,624 always run the newest code. The ETH is counted at 32 for each. On the beacon chain at epoch 499,359 (block 26,738,500), 10,467 minipools have a validator that is active and not exiting, with 334,770 ETH of effective balance; 60 are exiting and 39 wait to be paid. That is Xatu's `canonical_beacon_validators`, joined to the credentials and to every `MinipoolCreated` event.

The 56 megapools with their ETH are in `../validator-withdrawals/contracts.tsv` (code hash `0xe8d97189...`).
