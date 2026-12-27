# Five ENS resolvers: a forged gateway answer, and the fix

Each resolver answers names from an off-chain gateway and trusts whatever a key on its list signed. The tests run on a fork of block 26,717,100.

| Resolver | Names | Who sets the ENS record |
|---|---|---|
| `0x1934fc75` | cb.id | `0xe11d762c`, a plain key |
| `0x532cbe81` | uni.eth | `0xfc435825`, a 2-of-5 Safe |
| `0xde904963` | base.eth | `0x14536667`, a 3-of-12 Safe |
| `0x407418e8` | det0x.eth, landsid.eth | `0xa88a2bb3`, `0xa2a88a77`, plain keys |
| `0xe8c5abb1` | nodl.eth, clk.eth | `0xd8b9b76c`, a 2-of-4 Safe |

1. **The attack.** A test key joins the signer list and stands in for the forged gateway key. An answer it signs is accepted and returned unchanged. The same answer signed by any other key is refused.
2. **The fix.** The name's owner points the ENS record at a new resolver. The Safes do it through their own `execTransaction` with the threshold's number of approvals; one approval short, it fails. None of the Safes has a guard. A call from any other address is refused.

cb.id's resolver is also a proxy. Its 3-of-7 Safe `0x4f3a7420` upgrades it the same way; one approval short, that fails too.

A sixth resolver, `0xab09f8c3` for Celo names, has no name we know of. Its Safe added the test key, and the resolver then accepted and refused the same two answers.

The new resolver in the tests is an empty stand-in, not a post-quantum resolver.

Run it with an archive node: `RPC=<node> forge test -vv --threads 1`. `run.log` is our output.
