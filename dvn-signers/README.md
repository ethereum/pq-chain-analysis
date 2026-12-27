# Which key signed for two LayerZero verifiers on Arbitrum

`recover.py` lists the `execute` calls sent to a verifier (Etherscan's API, chain 42161) and recovers the signer of each approval, as the verifier's `hashCallData` and `verifySignatures` do. It needs `ETHERSCAN_API_KEY`. Run on 2026-12-27.

| Verifier on Ethereum | Its counterpart on Arbitrum | Signer both name | What the approvals recover to |
|---|---|---|---|
| `0xf10ea2c0d43bc4973cfbcc94ebafc39d1d4af118` (Omnicat) | `0xd1c70192cc0eb9a89e3d9032b9facab259a0a1e9` | `0x01cfa8370321cf152aa764331f27d9510531193d` | The signer, in the only call: `0xe79f2d7d54079adb5fd5685baa2389b8d9fdf89d4ce61149855d8ccd6f339989` |
| `0xd42306df1a805d8053bc652ce0cd9f62bde80146` (Zenrock) | `0x3b65e87e2a4690f14cae0483014259ded8215adc` | `0xc242767d8a3d40330db0defec1da5c99bd6b43f4` | `0x3c5a0dc9021c524393e115047d0f1016d5baf1fd`, which is not a signer, in all 16 calls |
