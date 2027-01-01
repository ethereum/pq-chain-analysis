# What a pause of Derive's payouts stops

Run on a fork of mainnet at block 26,738,500 for `spotvault-2e7df4fa-sp1-proof-release` (ethereum/pq-chain-analysis#209). Derive's vault `0x2e7df4fa` pays only through the withdrawal outbox `0x7c743d79`, on orders of the app `0xd330145c`, which checks an SP1 proof. The card says that a forged proof pays the attacker "within a rate limit unless payouts are paused".

**The pause holds, and it doesn't cancel anything.**

| Step | Result |
|---|---|
| The guardian pauses | works |
| A stranger, the app or the guardian ends the pause | refused; only the owner can |
| A false proof for 60,000,000 USDC while paused | accepted into the queue, nothing paid |
| Anyone pays the queue while paused, also after 30 days | refused |
| The owner ends the pause | works |
| Anyone pays the queue then | 2,000,000 USDC leaves at once, 1,002,222 more an hour later |

The outbox has no function that removes a queued withdrawal, so the owner has to replace its code before he ends the pause. The owner is the Safe `0x62c004a8`.

**What stands for the forgery:** the run sends the order from the app's own address. It doesn't build a false proof. That the app passes on what a false proof names is read from its source (`VerifiableApp.submitBatch`).

Run it: `RPC=<archive node> python pause.py 0x57b03e14d409adc7fab6cfc44b5886cad2d5f02b`, with anvil and the Python packages eth-account, eth-abi and eth-utils. The output is `output.txt`.
