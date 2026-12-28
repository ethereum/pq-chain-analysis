# Who holds a Qredo wallet's key

Read on 2026-12-28 for #6123, from Qredo's developer documentation, as the Internet Archive
kept it on [2024-11-05](https://web.archive.org/web/20241105035122/https://developers.qredo.com/concepts/protocol-key-concepts):

> Multi-Party Computation (MPC) nodes are distributed across the Qredo network, working together to manage the
> generation, storage, and usage of keys.

> It establishes an on-chain binding between a key generated in the MPC network and a user, identified via a BLS public
> key, and binds it with a set of rules that govern access to that key (Policy).

So the network makes and uses the wallet's ECDSA key. The client approves with a BLS key, which the wallet contract
can't check.

## On chain

- `QredoWalletImplementation` (`0x5825c125a20d233cf83d464b2047f8e81b5ac711`, verified) stores one owner at setup and has
  no function to replace it.
- One factory, `0xa7e616fb7b71dd90cb068839069373c5ec0484a9`, made its clones: 11,046 records of the clone's code hash
  in panda's Xatu table `canonical_execution_contracts`. The table can hold a contract twice, so this is an upper bound.
- In blocks 13,000,000 to 14,500,000 the factory set up 2,901 wallets, each with an owner of its own.
