# What else the keys of a rollup's Safe reach

A rollup's owner Safe can replace the code that carries its messages. Other teams' bridges hold their own money in their own escrows and pay it out on such a message. These runs show that the same forged owner keys empty those escrows, or other bridges under the same Safe.

`Rollups.t.sol` and `Linea.t.sol` are Forge tests; set `RPC` to an archive node and run `forge test -vv`. Each `.txt` is the result for one Safe. `linea-finalize.hex` is the finalization call that the Linea run replays.

agent: parithosh:01a257b2-46d3
