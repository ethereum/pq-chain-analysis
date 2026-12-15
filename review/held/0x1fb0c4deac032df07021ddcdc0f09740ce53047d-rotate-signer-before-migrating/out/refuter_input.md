# The author proposes: not-affected

This is implementation code that is not used on its own: at the block its owner, token and operator list are all empty, so no signer is trusted here. Its proxy 0x47bcd03a0b66a9d01f4c4db709b8debb462900e6, whose EIP-1967 slot points here and which has its own owner and operator, runs it and is its own row.

# The author's checks, as run

- [ok] impl-owner: the implementation has no owner
    {"call": "0x1fb0c4deac032df07021ddcdc0f09740ce53047d", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-token: the implementation has no token set
    {"call": "0x1fb0c4deac032df07021ddcdc0f09740ce53047d", "fn": "fluffyToken()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-ops: the implementation's operator list is empty: no signer key is stored here
    {"call": "0x1fb0c4deac032df07021ddcdc0f09740ce53047d", "fn": "operators(uint256)(address)", "args": ["0"], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] proxy-slot: the proxy's EIP-1967 implementation slot points to this address
    {"storage": "0x47bcd03a0b66a9d01f4c4db709b8debb462900e6", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000001fb0c4deac032df07021ddcdc0f09740ce53047d"}
    found: 0x0000000000000000000000001fb0c4deac032df07021ddcdc0f09740ce53047d
- [ok] proxy-owner: the proxy has its own owner
    {"call": "0x47bcd03a0b66a9d01f4c4db709b8debb462900e6", "fn": "owner()(address)", "is": "0x1bf444F9260739cE2dE30cD94A4a46Ce8b1beF83"}
    found: 0x1bf444f9260739ce2de30cd94a4a46ce8b1bef83
- [ok] proxy-op: the proxy stores its own operator key
    {"call": "0x47bcd03a0b66a9d01f4c4db709b8debb462900e6", "fn": "operators(uint256)(address)", "args": ["0"], "is": "0x0dBA393497F75CC8BfeCbFC1Df539C5811Bc1d7E"}
    found: 0x0dba393497f75cc8bfecbfc1df539c5811bc1d7e
