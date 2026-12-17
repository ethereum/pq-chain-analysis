# The author proposes: not-affected

Not used on its own; its proxy runs it. This address is ChargingGateway implementation code: its constructor disables initializers, its initialized slot holds the maximum value, and its signer, admin and owner are zero at the block, so initialize cannot set a key here. The ERC-1967 proxy 0xdb7722f2dc692857b92fe015d17aaa1dea94210c points its implementation slot at this address and holds its own signer (0xcedb448c9e342bbbc242ac666f3a7d3d728701c8), admin and owner (both 0xb10a89619b728a4fc907b5ed02d04584ed8df675); that proxy is reviewed under its own row of this issue.

# The author's checks, as run

- [ok] disable: the constructor disables initializers at the implementation address
    {"source": "0x810b37598f73b44a93ac25802072dc49244d098f", "file": "project/contracts/ChargingGateway.sol", "line": 161, "has": "_disableInitializers();"}
    found: project/contracts/ChargingGateway.sol lines 161-161: _disableInitializers();
- [ok] initslot: the OpenZeppelin initialized counter is at its maximum: initialize can never run here
    {"storage": "0x810b37598f73b44a93ac25802072dc49244d098f", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x000000000000000000000000000000000000000000000000ffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] nosigner: no signer key is set at the implementation address
    {"call": "0x810b37598f73b44a93ac25802072dc49244d098f", "fn": "signer()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] noadmin: no admin is set at the implementation address, so nobody can call setSigner here
    {"call": "0x810b37598f73b44a93ac25802072dc49244d098f", "fn": "admin()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] noowner: no owner is set at the implementation address
    {"call": "0x810b37598f73b44a93ac25802072dc49244d098f", "fn": "owner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] noinit: initialize reverts at the implementation address, so no key can be set here
    {"call": "0x810b37598f73b44a93ac25802072dc49244d098f", "fn": "initialize(address,address,address)()", "args": ["0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000001", "0x0000000000000000000000000000000000000001"], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0xf92ee8a9'})
- [ok] implslot: the ERC-1967 proxy 0xdb7722f2 runs this address's code
    {"storage": "0xdb7722f2dc692857b92fe015d17aaa1dea94210c", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x000000000000000000000000810b37598f73b44a93ac25802072dc49244d098f"}
    found: 0x000000000000000000000000810b37598f73b44a93ac25802072dc49244d098f
- [ok] proxysigner: the proxy holds its own signer key
    {"call": "0xdb7722f2dc692857b92fe015d17aaa1dea94210c", "fn": "signer()(address)", "is": "0xcEDB448C9E342bBbC242AC666F3A7D3D728701c8"}
    found: 0xcedb448c9e342bbbc242ac666f3a7d3d728701c8
- [ok] proxyadmin: the proxy holds its own admin, who can replace its signer
    {"call": "0xdb7722f2dc692857b92fe015d17aaa1dea94210c", "fn": "admin()(address)", "is": "0xB10a89619b728A4FC907b5eD02D04584ed8df675"}
    found: 0xb10a89619b728a4fc907b5ed02d04584ed8df675
- [ok] proxyowner: the proxy holds its own owner
    {"call": "0xdb7722f2dc692857b92fe015d17aaa1dea94210c", "fn": "owner()(address)", "is": "0xB10a89619b728A4FC907b5eD02D04584ed8df675"}
    found: 0xb10a89619b728a4fc907b5ed02d04584ed8df675
