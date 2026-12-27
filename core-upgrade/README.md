# Wormhole's guardians upgrade the core bridge, and its users follow

Wormhole's core bridge `0x98f3c9e6` checks 13 of 19 guardians' ECDSA signatures. This run asks whether its guardians can replace that check, and whether the change reaches contracts that nobody administers.

On a fork of block 26,700,000, test keys replace the 19 guardians' keys in storage, because we don't have the real ones. Everything else is real.

1. An upgrade message with 12 signatures is refused. With 13 it is accepted, and the core bridge runs new code that refuses ECDSA signatures.
2. All 32 contracts tested still call the core bridge at the same address, so they use the new code without any action of their own.
3. On 17 of them the test also ran a function that takes a message. Each refused a message signed by 13 guardians. On the other 15 no message function was run; the test only shows the address they call.

The new code is a stand-in, not a post-quantum check. A forger with 13 keys could send such an upgrade too, so it only helps before the keys can be forged.

Run it with an archive node: `RPC=<node> forge test -vv --threads 1`. `run.log` is our output.
