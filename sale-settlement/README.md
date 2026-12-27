# Sale contract `0xba14e918`: is the signed settlement live?

For `contract-ba14e918-rotate-signer-before-migrating` (#1160). `ba3.py` runs entry `0x5043d3ea` on a local fork at block 26,718,400, called by the contract's saleSigner, with a stand-in key's address in the saleSigner slot. Output: `run.txt`, for message number 380.

The entry settles a LayerZero token transfer addressed to the contract. The transfer in the run is of the token `0x6434e57e`, which has a stored sale record, from its peer on Base.

| Signature | The transfer in LayerZero's endpoint | Result |
|---|---|---|
| another key | not sent | refused, `Unauthorized` (`0x82b42900`) |
| the sale key | not sent | refused by LayerZero, `LZ_ULN_Verifying` |
| the sale key | marked as verified by the run | passes: the tokens arrive, are sold on Uniswap v4, and the caller is paid |
| another key | marked as verified by the run | refused, `Unauthorized` |

No such transfer has been sent to the contract up to that block. Run with `NONCE=380`.
