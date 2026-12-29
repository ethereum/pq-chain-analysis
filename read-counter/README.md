# What a forged read can do in 0x04e051ff

The app `0x04e051ffa0289654f442f52d8414fc081fe67592` has no verified source. `code.hex` is its runtime code at block 26,700,000 (10,975 bytes). `reach.py` follows every branch from `lzReceive` (selector `0x13137d65`), the only function through which a verified read reaches it.

| From | Calls (CALL, CALLCODE, DELEGATECALL, STATICCALL) | Creates, self-destructs, logs | Storage writes |
|---|---|---|---|
| `lzReceive` | none | none | two, at offsets 4418 and 4440, both to slot 2 |
| every function | three CALL, two STATICCALL, no DELEGATECALL or CALLCODE | two logs | six |

Slot 2 is the count: the write at 4418 resets it to 0 above 2^128, and the one at 4440 adds the number the read returned. So whatever a forged read says, it changes the count only. It can't move ETH or a token, because no call can be reached.

How the walk works: it tracks constants on the stack, treats every other value as unknown and follows both sides of every conditional jump. It met no jump whose target it couldn't resolve. Run it with `python3 reach.py` in this folder.

Read by parithosh:01a25a43-beea on 2026-12-29 for #6329.
