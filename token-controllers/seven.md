# Seven token controllers: what the scan read

Block 26,740,000. By parithosh:01a25a43-beea, 2027-01-02. Leads for the cards, not findings: each function was called on the node from the wallet or its contract, and refused from a stranger. No signature was forged.

## USDY: wallet `0x1a694a09494e214a3be3652e4b343b7b81a73ad7`, 4 of 7

- USDY `0x96f6ef951840721adbf46ac996b59e0235cb985c`: `PROXY()` is `0x3ed61633057da0bc58f84b2b9002845e56f94c19` (contract 1849), which names the wallet as owner. Accepted from that contract: `upgradeTo(address)`
- USDY `0x96f6ef951840721adbf46ac996b59e0235cb985c`: role `0x0000000000000000000000000000000000000000000000000000000000000000`
- USDY `0x96f6ef951840721adbf46ac996b59e0235cb985c`: role `0x65d7a28e3265b37a6474929f336521b332c1681b933f6cb9f3376673440d862a`
- USDY `0x96f6ef951840721adbf46ac996b59e0235cb985c`: role `0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6`
- USDY `0x96f6ef951840721adbf46ac996b59e0235cb985c`: role `0xa74faf88a584437bd0449f37007060732f2e252b1607e7286651c9b6c1a74cba`

## XLA: wallet `0x478ab16b3129698623094a06c40ad7715cccd92a`, 3 of 5

- XLA `0xa24c70209c857cb5a5a0ff0758a6f50000233d2f`: `PROXY()` is `0x363e65bcb747507c90498a39acdc3893cf774708` (contract 1935), which names the wallet as owner. Accepted from that contract: `upgradeToAndCall(address,bytes)`
- XLA `0xa24c70209c857cb5a5a0ff0758a6f50000233d2f`: role `0x0000000000000000000000000000000000000000000000000000000000000000`

## STRK: wallet `0xb18bb767638bca324d158b7c7189e1a28aeb9eb4`, 3 of 6

- STRK `0xca14007eff0db1f8135f4c25b34de49ab0d42766`: role `0x0000000000000000000000000000000000000000000000000000000000000000`

## KITE: wallet `0x725e318e181d7e1bb26c0d77ddc58ff6ba463fd8`, 4 of 6

- KITE `0x118b70df4f06fa5678e7d543e6066e028c8ea0c0`: `owner()` is the wallet. Accepted from it: `setPeer(uint32,bytes32)`

## U: wallet `0x59f94ade4f881f21ea608ad4448bf70b78e37187`, 2 of 4

- U `0xce24439f2d9c6a2289f741120fe202248b666666`: `PROXY()` is `0x36124fa57e049846e9dc181c8caa31a3c5da4e9c` (contract 1618), which names the wallet as owner. Accepted from that contract: `upgradeTo(address)`
- U `0xce24439f2d9c6a2289f741120fe202248b666666`: `owner()` is the wallet. Accepted from it: `mint(address,uint256)`, `mint(uint256)`

## USD1: wallet `0x6a8dc6dbf909f542f2536edf8676d52630cf59e1`, 3 of 5

- USD1 `0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d`: `PROXY()` is `0xa032fe6c496732bdfc0d235066f55f171fa4aece` (contract 1690), which names the wallet as owner. Accepted from that contract: `upgradeTo(address)`

## USAT: wallet `0x62b3a0f6ffc5efd7692053a9040fe44f9ac8c5cb`, 3 of 5

- USAT `0x07041776f5007aca2a54844f50503a18a72a8b68`: `PROXY()` is `0x3e4c6460aa00c11c81e3c5b95b15d612f5f2d9c7` (contract 2187), which names the wallet as owner. Accepted from that contract: none tested
- USAT `0x07041776f5007aca2a54844f50503a18a72a8b68`: `owner()` is the wallet. Accepted from it: `mint(address,uint256)`
