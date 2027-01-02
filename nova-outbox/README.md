# Fork run for #6611: what a confirmed false state releases on Arbitrum Nova (CPerezz:helper-01a2b9b9)

`NovaMinters.t.sol` forks mainnet at block 26,740,000. `run-1.txt` is its output.

Run: `RPC=<archive node> forge test -vv --match-contract NovaMinters` with `via_ir = true`, `optimizer = true` and `evm_version = "cancun"`.

Nova's outbox `0xd4b80c3d` executes an L2-to-L1 message once the message's merkle root is one the rollup confirmed. The rollup writes that root into `Outbox.roots` (slot 3) when it confirms a state. The test stands in for a confirmed false state by writing one root into that mapping: the root of a tree holding one message, at an index past every real withdrawal (the outbox marks spent messages per index).

- `test_65d3eb6a`: the message comes from MOON's L2 gateway `0xa430a792` and asks the L1 gateway `0x65d3eb6a` to finalize a withdrawal to a stranger. The gateway mints MOON's whole L1 supply, 22,955,752 MOON, again.
- `test_bridge_eth`: a plain withdrawal of the bridge's ETH pays the stranger all 3,428 ETH the bridge `0xc1ebd02f` holds.
- In both tests, the same message with no confirmed root is refused (`UnknownRoot`).

How a false state gets confirmed, which is what the written root stands in for, is read on the two cards this run backs. It is not executed here.
