# Ten investment pools that hold 400 UNI each: every way out (#209)

Run on a fork of block 26,733,000 (`anv.sh`). Paths are those of the machine the scripts ran on, and the node is a local gateway.

- `run.py`, `run.txt`: each function that takes no signature, from the pool's admin, the fixed key, an investor and a stranger, in the pool's state at the block. For the seven pools in state 0, again after the admin's `fail()`. No call moves the UNI.
- `sig.py`, `sig.txt`: the admin's call `0x1fb75dbf` with a co-signature. A test key stands in the code in place of `0xaa0afc85`, because the real key can't be used. From the admin all 400 UNI leave; from an investor or a stranger the call is refused, and so is a signature by another key than the constant.
- `ini.py`: the set-up function is refused on each pool, and passes on the same pool with its storage emptied, so the refusal is the pool's own guard.
- `uin.py`: finds the transaction that brought the 400 UNI to a pool. For all ten the sender is Uniswap's airdrop contract `0x090d4613`.

The functions that need the key's signature, `0x1fb75dbf` aside, were read in the bytecode and not run.
