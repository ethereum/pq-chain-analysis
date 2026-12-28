# Who relies on Wormhole's standard relayer (#6070)

`0x27428dd2d3dd32a4d7f7c497eaaa23130d894911` on Ethereum. The search: every contract it has called with `receiveWormholeMessages` (`0x529dca32`) in blocks 17,000,000 to 26,730,000, in ethPandaOps Xatu's `canonical_execution_traces`. The state is read at block 26,726,400: the code, the EIP-1967 implementation slot and `owner()`.

| What can change the receiver | Receivers |
|---|---|
| Upgradeable proxy | 60 |
| Not a proxy, has an owner | 27 |
| Neither: nobody found who can change it | 26 |
| No code any more | 5 |

**Most of the 113 receivers with code can be changed.** For 57 of the 60 proxies, an upgrade to the current implementation passes at block 26,726,400 from the account that may upgrade, and is refused to another account. Two proxies (`0xaafe766b966219c2f3f4271ab8d0ff1883147ab6`, `0x7c34962b4738bae5dbe8577d4fb05355e0ebbc26`) belong to a Safe whose only owner is the burn address, so nobody can upgrade them. For `0xc4efd93a2c2ee7fe0b0cd0e426d556566e14603f` nobody was found. The list below names each upgrader. For the ones that are contracts, only their owner or delay was read, not how they decide.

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

- `0x9de8a77d6419492d145d576146c44b011ae52bba` TransparentUpgradeableProxy CrossChainSwaps: 0x96e8b85699d8b51d6e14fb52d239367a20e9ecc2 (plain account)
- `0xaceb589012edbbee4ce7b4e89b916700b43419ca` OptimizedTransparentUpgradeableProxy WormholeAdaptor: 0x5781b4fe4fadb61ea2483eedd9498388f9b353b1 (Safe, 4 of 7)
- `0xc4efd93a2c2ee7fe0b0cd0e426d556566e14603f`: nobody found
- `0x55f7820357fa17a1ecb48e959d5e637bff956d6f` ERC1967Proxy: 0xfdefcd1d1cd700cb9ee3c37cb8a2013a3f417e8c (plain account)
- `0xaafe766b966219c2f3f4271ab8d0ff1883147ab6` ERC1967Proxy WormholeTransceiver: 0x144a98cb1cdbb23610501fe6108858d9b7d24934 (Safe, 1 of 1): **the burn address is its only owner, so nobody can upgrade**
- `0xdb55492d7190d1bae8acbe03911c4e3e7426870c` ERC1967Proxy WormholeTransceiver: 0x23fea5514dfc9821479fbe18ba1d7e1a61f6ffcf (contract)
- `0x3bf4aebcad920447c5fdd6529239ab3922ce2186` ERC1967Proxy WormholeTransceiver: 0x2aca71020de61bb532008049e1bd41e451ae8adc (Safe, 4 of 7)
- `0x6c49e1ecfbe1ab0184ddf5f2200b58827293940f` TransparentUpgradeableProxy WormholeBridgeAdapter: 0xa6830f8f02903b66900b61b887e31d5f9b691f55 (Safe, 2 of 2)
- `0x03e4c6bc38264f993759c09678ebceb91c766f90` TransparentUpgradeableProxy WormholeTunnel: 0xae9b88a94832c700fcc115111bd6fe0666e9be57 (Safe, 2 of 4)
- `0xa1acc1e6edab281febd91e3515093f1de81f25c0` ERC1967Proxy WormholeTransceiver: 0x3e40d73eb977dc6a537af587d48316fee66e9c8c (contract)
- `0x6c55f346c20ca2b0c62e30790907f0a41c978ccc` ERC1967Proxy WormholeTransceiver: 0xbbd75391d0054ce80be31908b9b3b38187a0f0cd (Safe, 3 of 5)
- `0x7135766f279b9a50f7a7199cff1be284521a0409` ERC1967Proxy WormholeTransceiver: 0x0885acf471ece3dbfeb5804749d2a0e8cf39cf58 (Safe, 2 of 4)
- `0xcf2dba4e5c9f1b47ac09dc712a0f7bd8ee31a15d` TransparentUpgradeableProxy: 0x17b45dc664304eb44a0bd3bceec46f9d9543afcb (Safe, 3 of 3)
- `0x7c34962b4738bae5dbe8577d4fb05355e0ebbc26` ERC1967Proxy WormholeTransceiver: 0x144a98cb1cdbb23610501fe6108858d9b7d24934 (Safe, 1 of 1): **the burn address is its only owner, so nobody can upgrade**
- `0xfad96a1b1dad4a4391eeab773df739032526f389` ERC1967Proxy WormholeTransceiver: 0x7f2f87b0efc66fea0b7c30c61654e53c37993666 (Safe, 4 of 6)
- `0x6eb0d287a539aab2eb962de550fe5dda29b0fe52` ERC1967Proxy WormholeTransceiver: 0x38c77bfda4c235f97246ecdb3483fd13874115d5 (Safe, 2 of 3)
- `0xc8d43ba20c6ce5f3db8bf66f547940d422225b7c` ERC1967Proxy WormholeTransceiver: 0xeca37f68c9ca7964fc0b3a7ab4f0d6e964f8fd68 (Safe, 2 of 3)
- `0xbf238579efc1da2ce9e8d1237aae37531c16b37a` ERC1967Proxy WormholeTransceiver: 0x2c3b135cd7dc6c673b358bef214843dab3464278 (plain account)
- `0x1ac26f80cdb998950412d86d3c486dfcebc537b6` ERC1967Proxy WormholeTransceiver: 0xc5f14ff9ef4cc915e420a64316b5c87f91a09069 (plain account)
- `0xcbb5b950a76b82ec7982baba99f5d4a92ba2288e` ERC1967Proxy SecuritizeBridge: 0xe01605f6b6dc593b7d2917f4a0940db2a625b09e (plain account)
- `0x676cd89c6b6f02d6975547fd7da1d5a8dbc8a3e1` ERC1967Proxy WormholeTransceiver: 0xe57a09c3fdfb6bd2b8ebc46e0ff884876fae60fd (Safe, 3 of 6)
- `0x3cb1d3a449a868dd8bf8f8928408836543fe2a68`: 0x398a2749487b2a91f2f543c01f7afd19aee4b6b0 (Safe, 5 of 7)
- `0xbcfa89ddcd8ad4322c72b574ec66aab9b8c17602`: 0x1741ec2915ab71fc03492715b5640133da69420b (plain account)
- `0x433da70e79861c265e07953dde9ce8629a57a589` TransparentUpgradeableProxy: 0x17b45dc664304eb44a0bd3bceec46f9d9543afcb (Safe, 3 of 3)
- `0x0fceeebabc538d33c714a361067d6ff24620ea16` ERC1967Proxy WormholeTransceiver: 0xee7c757a8756ec315f1c09797a02861bfe111f96 (plain account)
- `0x7986ff196b09586d12a1d356442e19c67a5a88ae`: 0x20a476941b9ee935b74af5a3d494bf3fb950531f (contract, owned by 0xeb1d1be2fe7291e1ae0404fbf0405618e20ebe37)
- `0x454f5cf9143cda1291eb80dcbbcdfab4544e0920` ERC1967Proxy WormholeTransceiver: 0xee7c757a8756ec315f1c09797a02861bfe111f96 (plain account)
- `0x0763196a091575adf99e2306e5e90e0be5154841`: 0xb7a9b5f301ef3bad36c2b4964e82931dd7fb989c (Safe, 3 of 10)
- `0x18c9435a77d8ea4dacc934986fdb3579f228c9e9`: 0x5754e3ef8c88ec7a5ddc0eed1803da1c991ab397 (Safe, 3 of 5)
- `0xb61306eca0284aa4fcd09c1f40f7824a59824697` ERC1967Proxy WormholeTransceiver: 0x8f5e4ca276021387ff6385053692f31efe946f49 (plain account)
- `0xa9e28396b4259b51444af21b2b80897920917360`: 0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9 (Safe, 3 of 7)
- `0x498d9de2a3fa9ec0d0051b73d4e911efaf902459`: 0x10265927b54c01c75764c51b1fdd2e58e8c5a458 (contract, owned by 0x5e58aa950700f862abcb894e1c61a62d41f100f9)
- `0x8dffccee75af0cb494486d62a9ceca38086b2663` TransparentUpgradeableProxy: 0xb2d95451282130f890642ac65222a491969df99e (Safe, 2 of 4)
- `0x862a205494516e57d33b7f5182fc305e2b17bc45`: 0x9e2b6378ee8ad2a4a95fe481d63caba8fb0ebbf9 (Safe, 3 of 7)
- `0x54c767a5198fdca089112026285f333c0fa14599` TransparentUpgradeableProxy WormholeTunnel: 0xae9b88a94832c700fcc115111bd6fe0666e9be57 (Safe, 2 of 4)
- `0xa340b4cde775f0017755228e86eedd677b7c6b37`: 0x39930dd5914c9e9d3ae9e1988e661aa2f600ae29 (contract, owned by 0x14de97853e84f7a034be106adcf0eef08e720a2b)
- `0xe0e723b1934d389e6f61cc7f4f34e82feeccc0bb`: 0x44919df970e6b226c27cc0ee003b3291f1fc2c47 (plain account)
- `0xf3589240d848413c8861ac80277087493f329d93` ERC1967Proxy WormholeTransceiver: 0x1ae34abd6af3b0e9168376137c546671675a766b (contract, timelock of 4 days)
- `0x9a0460445e9b3e859f3c91a1b3f318354a0b11b6`: 0x59c1eacec450c57dcb9b8725d0f96635c2b676ee (plain account)
- `0x73cb24f20ef23fd24d52969398c62ed6030c00cd` ERC1967Proxy WormholeTransceiver: 0x95058f3d4c69f14f6125ad4602e925845bd5d6a4 (plain account)
- `0xacc488d47d6e7f2f866ff90c217ac7b05c04ae3a`: 0x44919df970e6b226c27cc0ee003b3291f1fc2c47 (plain account)
- `0x562f89c8aefb294c2bfe23d6588ca142063763a2` ERC1967Proxy: 0xecb7ff2892b343cb6f9bf71d0e50bd0521ba82da (contract, owned by 0xe9b4a352497598c896842e0180c742d0bc1877e2)
- `0xced94bb2deadd11b645b840ab17f503b93848121`: 0x84bcefd5306f1729aed590410df4f8e7ee0c6890 (Safe, 4 of 6)
- `0xd80261bc9f523bea8fadedb1b192690b0821dd12`: 0x55f388e55eb85330721f159204be6f1ce6b5a6b8 (contract, owned by 0xab6e29393eaf7dff02785df3ada0cc30682a3b10)
- `0x1fcce143f8a1822466a0012e1e6f70c0894a60be`: 0x59c1eacec450c57dcb9b8725d0f96635c2b676ee (plain account)
- `0x379c2d827d279833b02a6e0ca210e2e35ab6bc6c`: 0xa5b931c6ccb5f4b1f11d714128207e462d92d9f9 (contract, owned by 0x36109a141917f69a62ead4f9e9fa72c34f35c90d)
- `0x4665137f0138a639bc5b4dd3d88947b2b0cd66ab` ERC1967Proxy USDCBridgeV2: 0x59c1eacec450c57dcb9b8725d0f96635c2b676ee (plain account, default admin role)
- `0xfd1816a420b4be1e6f5638826995e299fe4410be`: 0x68e9aef58197db16546397f7136af393511481cf (plain account)
- `0xfaeb7cf2da054180b37140001811a2f8790b8625`: 0x68e9aef58197db16546397f7136af393511481cf (plain account)
- `0x9203c1b5dc13aa5ef1228c8ec7c7fdde3698a73c`: 0x083261ecc1e0b57bd34391f58509f83d40d9cbc9 (plain account)
- `0x27a66d04c21720c4d1faa7543ba4d7f56b7c9eb4`: 0x59c1eacec450c57dcb9b8725d0f96635c2b676ee (plain account)
- `0x5180c68e66fed5622f6d8bf38eb43f65baf35ed6`: 0xc900c90f10570d39c5ca5f573fab788efb044d64 (plain account)
- `0x5bbe375969712252a75c5762af85455b79fcbf08` ERC1967Proxy WormholeTransceiver: 0x8e0ddfc61c633af75413dc997cc430733730de58 (contract, owned by 0x62244c74e1d09b3d86ef7342d354b5d7770bde10)
- `0x6b79cf00f45ee7e2ca0ad616b515118055969821`: 0x2e7510be627e10d9cd1b5efdce68920366a4303c (contract, owned by 0x387f01eed9bcffd1809e95655ffe90f95776a5f1)
- `0x461169e7132baf37a42aa0cdff597d7fc29d96e5` ERC1967Proxy WormholeTransceiver: 0xdee7fe9d8e7a18a9d6a3d90a31da44f7ab31f7a8 (Safe, 2 of 4)
- `0xc455603cc6d4ae566940bf093630ce0c4c50ce57` ERC1967Proxy WormholeTransceiver: 0x0a08a4de7f3e06d050ccc451c6a051f8069c1f7c (contract, owned by 0xd1b55f30a1d6eeb67310ba70e32d310d51c1725c)
- `0x7463f4d691e843e4ab58c7e0a3f9c16c857091c0` ERC1967Proxy WormholeTransceiver: 0x408eebb4b16f0547f47a066afac0afeeb05ff81e (contract, owned by 0x62244c74e1d09b3d86ef7342d354b5d7770bde10)
- `0x519a63ceb4928465217077cdf453a34779fc38d2` ERC1967Proxy WormholeTransceiver: 0x83a8414b55974708db0f15b302e13867df5d1204 (contract, owned by 0x62244c74e1d09b3d86ef7342d354b5d7770bde10)
- `0xf50375fa707c12e044f95fc91064678bbf1db7f5` ERC1967Proxy USDCBridgeV2: 0xd69fefe5df62373dcbde3e1f9625cf334a2dae78 (plain account, default admin role)
- `0x7b17afd3a51ca042cb70a8a334bc4f171fd74089`: 0x395886e76217ae8ac89340a51083667582d68722 (contract, owned by 0x863c8754c298d3efec3863f2a46f1c71a355ce6c)

## No code any more (5)

- `0x61268f7eed8ba4665dbfd49ffc2fcaa75701002b`
- `0xb322e239e5a32724633a595b8f8657f9cbb307b2`
- `0x756566f5c097091830e5b95cc112fd33295749eb`
- `0x387f2ed95030f772f27a31a6d3cb2027983570d8`
- `0x5ee75a1b1648c023e885e58bd3735ae273f2cc52`
