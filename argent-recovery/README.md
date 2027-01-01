# What the owner of an Argent wallet can do once its guardians' keys are forged

- `run.py` starts a local fork of block 26,588,000 and attacks five wallets, one for each `proxy-…-guardian-recovery` card: `0x0eef9ff2`, `0x15cbeb60`, `0x584eaaab`, `0x7307adab` and `0xa600c477`. Test keys take the places of the owner and the guardians, so every order carries real ECDSA signatures and goes through the module's own relayer.
- `run.txt` is its output.

**What it shows, the same for all five:**

1. Before an attack, the owner can move the funds alone, but only to an address on the wallet's trusted list, and adding one takes about 36 hours. Revoking a guardian takes as long.
2. A forged guardian majority starts a recovery. That locks the wallet at once, for 120 hours. After 48 hours anyone can finish it, and the thief is the owner. He adds his own address and then takes all the ETH.
3. Once the recovery has started, the owner alone can't move the funds, add a trusted address (`BM: wallet locked`) or cancel. He can still have the forged guardians revoked, but that doesn't stop the recovery.
4. With honest guardians' signatures he can cancel. If he cancels at once, the thief starts again. If he waits until the forged guardians are revoked, the thief can't.
