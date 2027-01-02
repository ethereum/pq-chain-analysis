# SKYA's peer on Base, read for #6611 (CPerezz:helper-01a2b9b9)

The SKYA adapter `0x1b89cb4e324af944383d70074527c6751caed01b` on Ethereum trusts one remote: `0x90ed8f1dc86388f14b64ba8fb4bbd23099f18240` on Base (LayerZero v1 chain 184). These reads were made on Base's public node, `https://mainnet.base.org`, at Base block 78,415,747. Each one is a `cast call` anyone can repeat at that block.

| Read | Result |
|---|---|
| `0x90ed8f1d.owner()` | `0x0000000000000000000000000000000000000000` (renounced, like the Ethereum adapter) |
| `0x90ed8f1d.token()` | `0x623cd3a3edf080057892aaf8d773bbb7a5c9b6e9`, SKYA on Base (the same address as on Ethereum) |
| `0x90ed8f1d.trustedRemoteLookup(101)` | `0x1b89cb4e…90ed8f1d`: it trusts the Ethereum adapter |
| `SKYA.hasRole(MINTER_ROLE, 0x90ed8f1d)` | `true` |
| `SKYA.hasRole(DEFAULT_ADMIN_ROLE, 0x68789e65b2439d51481f24e8c35f5d68e898cb56)` | `true` |
| `0x68789e65.getThreshold()` | `3` |
| `0x68789e65.getOwners()` | `0x0449613458f8fafeee98c9d6d8f62b8a4046f613`, `0x15a55eeaacc84e788d59e334e0ff2359cba0eebe`, `0xca77dc764f396421a80049ac33f3a811d893dcf1`, `0xd22b7e4b96dc83f85350020370c17467761e95c3`, `0x469e997e4a70ffc6279d466031062c92ed682e9d` |

On Base, the same Safe, with the same three-of-five owners as on Ethereum, holds SKYA's admin role, and the Base adapter holds MINTER_ROLE. So the team that can revoke the Ethereum adapter's right can also deploy new adapters on both chains, grant them the role, peer them, and revoke the old pair. Revoking on Ethereum alone would leave the SKYA bridged to Base without a way home.
