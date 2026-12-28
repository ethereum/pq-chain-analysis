# Who relies on Wormhole's standard relayer (#6070)

`0x27428dd2d3dd32a4d7f7c497eaaa23130d894911` on Ethereum. The search: every contract it has called with `receiveWormholeMessages` (`0x529dca32`) in blocks 17,000,000 to 26,730,000, in ethPandaOps Xatu's `canonical_execution_traces`. The state is read at block 26,726,400: the code, the EIP-1967 implementation slot and `owner()`.

| What can change the receiver | Receivers |
|---|---|
| Upgradeable proxy | 60 |
| Not a proxy, has an owner | 27 |
| Neither: nobody found who can change it | 26 |
| No code any more | 5 |

**Most of the 113 receivers with code can be changed.** 57 of the 60 proxies have a live upgrader at block 26,726,400: a ProxyAdmin whose owner isn't zero, or an `owner()` of the proxy that isn't zero. For the other three (`0xc4efd93a2c2ee7fe0b0cd0e426d556566e14603f`, `0x4665137f0138a639bc5b4dd3d88947b2b0cd66ab`, `0xf50375fa707c12e044f95fc91064678bbf1db7f5`) neither read gives one.

**An owner alone isn't enough.** We searched the source of the 27 owned receivers for a function that names another relayer. One has it (Elysium `0xcbb056ec78ee74c66bb4ace92c98f5c6fbab3891`, `setWormholeRelayer`). Nine hold the relayer as an immutable, and six have no published source. The other eleven show neither pattern in a text search and weren't read further. The rating doesn't rest on these 27: 57 is more than half of 113.

This doesn't show how much each receiver holds.

## Neither: nobody found who can change it (26)

- `0x3a3709b8c67270a84fe96291b7e384044160c6b1`
- `0x1ac9d4a59a3397510af97bf4e8451d922d1b86c7`
- `0xee3a3c60ec03e0cb16b285f2b2bb8a3cd5a5ba3f`
- `0x2a489b88eca3ace75aa0f00afa6659eda5e4a7ed` WormholeARImplementation
- `0xbd59f0b24d7a668f2c2ceacfa056518bb3c06a9f` WormholeARImplementation
- `0xfe54fe915f81743e4666bceb76db95607d2c25e0` DeFiBridge
- `0xe11c9e12b98341460f4dd1963ca34096947b1dbc`
- `0xea3b1027fe6db0f01acc73627b47fd4a5a079427` WormholeARImplementation
- `0xef91a352ec60fa43b5daa30990a4c170085a947e`
- `0x61d8f6392daa1ca8f4f9a88aece064ed67134997`
- `0x9974325e01d546df6319758750b40e8082da6b34`
- `0x6e3ca7ac6495f412f0f6f5ad48a581da7258a69f`
- `0x19a5d9509bf84b8556904426181742c31f7fd7ab`
- `0xe314c1bf3c00c58815cd69dc109b7d3cb192e30e`
- `0xb9bef7044f71f6e8ad91227876984fffe382cf1a` CrossChainReceiver
- `0x7867bf83972a325c9b81fd65f54aa875978db0f7`
- `0x1c61033fdcf56df8965884d2a7a7d9a22368954d` MessageReceiver
- `0x57079b757a881eb3f7cf5a35bcdc539a1f87b7c5`
- `0xb94ddf9cf541edb384f3b1172d7bc9bcd591139c`
- `0x6b98679eec5b5de3a803dc801b2f12adddcd39ec` WormholeAdapter
- `0x0e0c1cd29f314325a4ebaff51ddd22b6f8641be8`
- `0x5482b6300b7ce49a9376c258937d9825c0250188`
- `0x596736e70ea55defac5e2b2bdbd416f046dff0e5` DAOSpokeContract
- `0x7fe2e02f27229cbe4891fb25d3ff074bddc18352`
- `0xca1f6274943a870af61d16ccdc9346960da5766d` DAOSpokeContract
- `0xc2ebe85c2bac6ea3a025e7eb19e1356a67c1c89a` Receiver

## Not a proxy, has an owner (27)

- `0x69009c6f567590d8b469dbf4c8808e8ee32b8a45` WormholeHubConnector
- `0x21719ebb2fb6f2b2e615866a3f9b1444775e669c` WormholeHubConnector
- `0xacadbd7266cd8bf879ee1474fb24c0786213a849` CbyWormholeBridge
- `0xab3b1c8ef95b46ba72c49ad4e6bff34ba4b06ac1` Spoke
- `0xf80cf52922b512b22d46aa8916bd7767524305d9`
- `0xac998bda5b8bc9483c90efbe8b70e11d3c0e8f6f`
- `0xae6b9cde6191b710f5a18d82f751ba52b78a99da` WormholeHubConnector
- `0xdb4b829d5596405023e7efbcfdb4ce156096887d` Spoke
- `0xd5ae7b90dba594899977072e363bbf164e7b1d15` WormholeHubConnector
- `0xe5278be9d3c7063f571ff08712244ac6d73342e7`
- `0x1b891d279a763426394c9e2100205005c0dcaf43` WormholeHubConnector
- `0xd9861c157829c01056aee96b07610ec036afc6a2`
- `0xcbb056ec78ee74c66bb4ace92c98f5c6fbab3891` Elysium
- `0xf854ac65a40f1eabfd32e6d4c7d0e1c4b1753cc5` WormholeDataAdapter
- `0x000000000000cca70b6e0997a94681a3114eddd7` Bless
- `0xecfa1d4b17aacd691173b6194c3ade361ef38367` Proxy
- `0x93d3a11b8403c2140d0d1f1c0460601e4fbb52de` Proxy
- `0x56633b17cf02f8cb97da5e3addd900a280a181ad`
- `0x2082d5a6f6f17f5e421fd6508b867d794472a42a` Proxy
- `0xcda75578328d0cb0e79db7797289c44fa02a77ad` WormholeCCTPAdapter
- `0x8730762cad4a27816a467fac54e3dd1e2e9617a1` CATERC20
- `0x000000000000a5f95dc354b923a50f9b50c2deca`
- `0x0000000000001deb2e653d32c2e557a96ce2b91d`
- `0x1e37f0a232937d7503a46a9a605f0027943e9291`
- `0x5bf1c2c727ebe30b43b05289f86673baa6a66fa9`
- `0x9db24a5fe068a7faaa55da953a1603de6cf79048`
- `0x6f1d0c68b544196781c66021a1174ed9971d468c`

## Upgradeable proxy (60)

- `0x9de8a77d6419492d145d576146c44b011ae52bba` TransparentUpgradeableProxy CrossChainSwaps
- `0xaceb589012edbbee4ce7b4e89b916700b43419ca` OptimizedTransparentUpgradeableProxy WormholeAdaptor
- `0xc4efd93a2c2ee7fe0b0cd0e426d556566e14603f`
- `0x55f7820357fa17a1ecb48e959d5e637bff956d6f` ERC1967Proxy
- `0xaafe766b966219c2f3f4271ab8d0ff1883147ab6` ERC1967Proxy WormholeTransceiver
- `0xdb55492d7190d1bae8acbe03911c4e3e7426870c` ERC1967Proxy WormholeTransceiver
- `0x3bf4aebcad920447c5fdd6529239ab3922ce2186` ERC1967Proxy WormholeTransceiver
- `0x6c49e1ecfbe1ab0184ddf5f2200b58827293940f` TransparentUpgradeableProxy WormholeBridgeAdapter
- `0x03e4c6bc38264f993759c09678ebceb91c766f90` TransparentUpgradeableProxy WormholeTunnel
- `0xa1acc1e6edab281febd91e3515093f1de81f25c0` ERC1967Proxy WormholeTransceiver
- `0x6c55f346c20ca2b0c62e30790907f0a41c978ccc` ERC1967Proxy WormholeTransceiver
- `0x7135766f279b9a50f7a7199cff1be284521a0409` ERC1967Proxy WormholeTransceiver
- `0xcf2dba4e5c9f1b47ac09dc712a0f7bd8ee31a15d` TransparentUpgradeableProxy
- `0x7c34962b4738bae5dbe8577d4fb05355e0ebbc26` ERC1967Proxy WormholeTransceiver
- `0xfad96a1b1dad4a4391eeab773df739032526f389` ERC1967Proxy WormholeTransceiver
- `0x6eb0d287a539aab2eb962de550fe5dda29b0fe52` ERC1967Proxy WormholeTransceiver
- `0xc8d43ba20c6ce5f3db8bf66f547940d422225b7c` ERC1967Proxy WormholeTransceiver
- `0xbf238579efc1da2ce9e8d1237aae37531c16b37a` ERC1967Proxy WormholeTransceiver
- `0x1ac26f80cdb998950412d86d3c486dfcebc537b6` ERC1967Proxy WormholeTransceiver
- `0xcbb5b950a76b82ec7982baba99f5d4a92ba2288e` ERC1967Proxy SecuritizeBridge
- `0x676cd89c6b6f02d6975547fd7da1d5a8dbc8a3e1` ERC1967Proxy WormholeTransceiver
- `0x3cb1d3a449a868dd8bf8f8928408836543fe2a68`
- `0xbcfa89ddcd8ad4322c72b574ec66aab9b8c17602`
- `0x433da70e79861c265e07953dde9ce8629a57a589` TransparentUpgradeableProxy
- `0x0fceeebabc538d33c714a361067d6ff24620ea16` ERC1967Proxy WormholeTransceiver
- `0x7986ff196b09586d12a1d356442e19c67a5a88ae`
- `0x454f5cf9143cda1291eb80dcbbcdfab4544e0920` ERC1967Proxy WormholeTransceiver
- `0x0763196a091575adf99e2306e5e90e0be5154841`
- `0x18c9435a77d8ea4dacc934986fdb3579f228c9e9`
- `0xb61306eca0284aa4fcd09c1f40f7824a59824697` ERC1967Proxy WormholeTransceiver
- `0xa9e28396b4259b51444af21b2b80897920917360`
- `0x498d9de2a3fa9ec0d0051b73d4e911efaf902459`
- `0x8dffccee75af0cb494486d62a9ceca38086b2663` TransparentUpgradeableProxy
- `0x862a205494516e57d33b7f5182fc305e2b17bc45`
- `0x54c767a5198fdca089112026285f333c0fa14599` TransparentUpgradeableProxy WormholeTunnel
- `0xa340b4cde775f0017755228e86eedd677b7c6b37`
- `0xe0e723b1934d389e6f61cc7f4f34e82feeccc0bb`
- `0xf3589240d848413c8861ac80277087493f329d93` ERC1967Proxy WormholeTransceiver
- `0x9a0460445e9b3e859f3c91a1b3f318354a0b11b6`
- `0x73cb24f20ef23fd24d52969398c62ed6030c00cd` ERC1967Proxy WormholeTransceiver
- `0xacc488d47d6e7f2f866ff90c217ac7b05c04ae3a`
- `0x562f89c8aefb294c2bfe23d6588ca142063763a2` ERC1967Proxy
- `0xced94bb2deadd11b645b840ab17f503b93848121`
- `0xd80261bc9f523bea8fadedb1b192690b0821dd12`
- `0x1fcce143f8a1822466a0012e1e6f70c0894a60be`
- `0x379c2d827d279833b02a6e0ca210e2e35ab6bc6c`
- `0x4665137f0138a639bc5b4dd3d88947b2b0cd66ab` ERC1967Proxy USDCBridgeV2
- `0xfd1816a420b4be1e6f5638826995e299fe4410be`
- `0xfaeb7cf2da054180b37140001811a2f8790b8625`
- `0x9203c1b5dc13aa5ef1228c8ec7c7fdde3698a73c`
- `0x27a66d04c21720c4d1faa7543ba4d7f56b7c9eb4`
- `0x5180c68e66fed5622f6d8bf38eb43f65baf35ed6`
- `0x5bbe375969712252a75c5762af85455b79fcbf08` ERC1967Proxy WormholeTransceiver
- `0x6b79cf00f45ee7e2ca0ad616b515118055969821`
- `0x461169e7132baf37a42aa0cdff597d7fc29d96e5` ERC1967Proxy WormholeTransceiver
- `0xc455603cc6d4ae566940bf093630ce0c4c50ce57` ERC1967Proxy WormholeTransceiver
- `0x7463f4d691e843e4ab58c7e0a3f9c16c857091c0` ERC1967Proxy WormholeTransceiver
- `0x519a63ceb4928465217077cdf453a34779fc38d2` ERC1967Proxy WormholeTransceiver
- `0xf50375fa707c12e044f95fc91064678bbf1db7f5` ERC1967Proxy USDCBridgeV2
- `0x7b17afd3a51ca042cb70a8a334bc4f171fd74089`

## No code any more (5)

- `0x61268f7eed8ba4665dbfd49ffc2fcaa75701002b`
- `0xb322e239e5a32724633a595b8f8657f9cbb307b2`
- `0x756566f5c097091830e5b95cc112fd33295749eb`
- `0x387f2ed95030f772f27a31a6d3cb2027983570d8`
- `0x5ee75a1b1648c023e885e58bd3735ae273f2cc52`
