# The author proposes: not-affected

This address is the shared implementation of Immutable's Sequence-based wallets, not a wallet. Its own image hash slot is empty and its nonce is 0, so no signer was ever set or used here. With no stored image hash, a signature is accepted only when the CREATE2 address built from the factory, the image hash and the wallet proxy's init code hash equals this address; that address would run the 52-byte wallet proxy, while this one runs the 15,883-byte module, so no image hash can be stored here and nothing signs for it. The signatures are checked in the wallets that delegate to this code (recoveries seen for this code run in their context), each with its own image hash: the wallets that factory 0x8fa5088d deployed, whose nonce of 3,566 counts them. The ones named here are the four that hold or were used most and two more read at the block; thousands of others run this code.

It rests on: not-in-use. Live addresses that run this code: 0x312174c16c7eccb7214bf5f2453165dfd2c497e5, 0x369948b846ae892c365fc7330ac70a705f0fdfff, 0xe101e4967e0aff04230fe649a42cec60a0dd82e8, 0x90322a937e55bfbb5796e855b034d756def9b0b6, 0xf69df15460d4ffd067733aadf171ee779450eba1, 0x58c20fe41c23e2034ff0a498076ac7dc3457f2c8.

# The author's checks, as run

- [ok] impl-img: no image hash (signer set) is stored at the implementation itself
    {"storage": "0xc2d54e4d795469f8616612cc343af078a892f36f", "slot": "0xad348b32c79cd46ad46d61aede26d38affaee58f9a122f91eb271e08720464bf", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] impl-nonce: the implementation never executed a signed transaction of its own
    {"call": "0xc2d54e4d795469f8616612cc343af078a892f36f", "fn": "nonce()(uint256)", "is": "0"}
    found: 0
- [ok] impl-code: the address runs the full wallet module, not the 52-byte wallet proxy the factory deploys
    {"code": "0xc2d54e4d795469f8616612cc343af078a892f36f", "is": "contract", "bytes": 15883}
    found: contract, 15,883 bytes
- [ok] dyn-check: with no stored image hash, a signature counts only if the CREATE2 address from the factory, the image hash and the proxy init code hash is this address
    {"source": "0xc2d54e4d795469f8616612cc343af078a892f36f", "file": "contracts/modules/commons/ModuleAuthDynamic.sol", "lines": [31, 46], "has": ") == address(this);"}
    found: contracts/modules/commons/ModuleAuthDynamic.sol lines 31-46 (the run's source cache): bytes32 storedImageHash = ModuleStorage.readBytes32(ImageHashKey.IMAGE_HASH_KEY); if (storedImageHash == 0) { // No imag
- [ok] self-only: updateImageHash can only be called by the wallet itself, after a valid signature
    {"source": "0xc2d54e4d795469f8616612cc343af078a892f36f", "file": "contracts/modules/commons/ModuleSelfAuth.sol", "line": 7, "has": "require(msg.sender == address(this)"}
    found: contracts/modules/commons/ModuleSelfAuth.sol lines 7-7 (the run's source cache): require(msg.sender == address(this), "ModuleSelfAuth#onlySelf: NOT_AUTHORIZED");
- [ok] w1-impl: this wallet proxy runs the code of 0xc2d54e4d
    {"storage": "0x312174c16c7eccb7214bf5f2453165dfd2c497e5", "slot": "0x000000000000000000000000312174c16c7eccb7214bf5f2453165dfd2c497e5", "is": "0x000000000000000000000000c2d54e4d795469f8616612cc343af078a892f36f"}
    found: 0x000000000000000000000000c2d54e4d795469f8616612cc343af078a892f36f
- [ok] w1-img: this wallet has its own signer set stored
    {"storage": "0x312174c16c7eccb7214bf5f2453165dfd2c497e5", "slot": "0xad348b32c79cd46ad46d61aede26d38affaee58f9a122f91eb271e08720464bf", "is": "0x83754eba148f7fbf221240f678a66316de8eb33978560c10bae267afac0f9d31"}
    found: 0x83754eba148f7fbf221240f678a66316de8eb33978560c10bae267afac0f9d31
- [ok] w1-code: the wallet is the small proxy that delegates to the stored implementation
    {"code": "0x312174c16c7eccb7214bf5f2453165dfd2c497e5", "is": "contract", "bytes": 52}
    found: contract, 52 bytes
- [ok] w2-impl: this wallet proxy runs the code of 0xc2d54e4d
    {"storage": "0x369948b846ae892c365fc7330ac70a705f0fdfff", "slot": "0x000000000000000000000000369948b846ae892c365fc7330ac70a705f0fdfff", "is": "0x000000000000000000000000c2d54e4d795469f8616612cc343af078a892f36f"}
    found: 0x000000000000000000000000c2d54e4d795469f8616612cc343af078a892f36f
- [ok] w2-img: this wallet has its own signer set stored
    {"storage": "0x369948b846ae892c365fc7330ac70a705f0fdfff", "slot": "0xad348b32c79cd46ad46d61aede26d38affaee58f9a122f91eb271e08720464bf", "is": "0x8053982d02a4ee7a8a6ad6d1c1b5df944c0f5714bf44c49d0762a02404b58247"}
    found: 0x8053982d02a4ee7a8a6ad6d1c1b5df944c0f5714bf44c49d0762a02404b58247
- [ok] w3-impl: this wallet proxy runs the code of 0xc2d54e4d
    {"storage": "0xe101e4967e0aff04230fe649a42cec60a0dd82e8", "slot": "0x000000000000000000000000e101e4967e0aff04230fe649a42cec60a0dd82e8", "is": "0x000000000000000000000000c2d54e4d795469f8616612cc343af078a892f36f"}
    found: 0x000000000000000000000000c2d54e4d795469f8616612cc343af078a892f36f
- [ok] w3-img: this wallet has its own signer set stored
    {"storage": "0xe101e4967e0aff04230fe649a42cec60a0dd82e8", "slot": "0xad348b32c79cd46ad46d61aede26d38affaee58f9a122f91eb271e08720464bf", "is": "0xab1bb4eec51e65440ecf17ab0a2be8f4c965eb6f0693948a06d42c362a106107"}
    found: 0xab1bb4eec51e65440ecf17ab0a2be8f4c965eb6f0693948a06d42c362a106107
- [ok] w4-impl: this wallet proxy runs the code of 0xc2d54e4d
    {"storage": "0x90322a937e55bfbb5796e855b034d756def9b0b6", "slot": "0x00000000000000000000000090322a937e55bfbb5796e855b034d756def9b0b6", "is": "0x000000000000000000000000c2d54e4d795469f8616612cc343af078a892f36f"}
    found: 0x000000000000000000000000c2d54e4d795469f8616612cc343af078a892f36f
- [ok] w4-img: this wallet has its own signer set stored
    {"storage": "0x90322a937e55bfbb5796e855b034d756def9b0b6", "slot": "0xad348b32c79cd46ad46d61aede26d38affaee58f9a122f91eb271e08720464bf", "is": "0x0f50945636d15e4a47c86cbad0872bbde5b51dee866989a8820833e53fa8fd2c"}
    found: 0x0f50945636d15e4a47c86cbad0872bbde5b51dee866989a8820833e53fa8fd2c
- [ok] fac-nonce: the wallet factory has created thousands of contracts
    {"nonce": "0x8fa5088df65855e0daf87fa6591659893b24871d", "min": 3000}
    found: 3566
- [ok] omit1-impl: wallet 0xf69df154 runs the code of 0xc2d54e4d
    {"storage": "0xf69df15460d4ffd067733aadf171ee779450eba1", "slot": "0x000000000000000000000000f69df15460d4ffd067733aadf171ee779450eba1", "is": "0x000000000000000000000000c2d54e4d795469f8616612cc343af078a892f36f"}
    found: 0x000000000000000000000000c2d54e4d795469f8616612cc343af078a892f36f
- [ok] omit1-img: wallet 0xf69df154 has its own signer set stored
    {"storage": "0xf69df15460d4ffd067733aadf171ee779450eba1", "slot": "0xad348b32c79cd46ad46d61aede26d38affaee58f9a122f91eb271e08720464bf", "is": "0xe88b7eef90930ff6af6855b51d0e4f64e73e47c9f59dd2a6bdeaddacbd21dc4f"}
    found: 0xe88b7eef90930ff6af6855b51d0e4f64e73e47c9f59dd2a6bdeaddacbd21dc4f
- [ok] omit2-impl: wallet 0x58c20fe4 runs the code of 0xc2d54e4d
    {"storage": "0x58c20fe41c23e2034ff0a498076ac7dc3457f2c8", "slot": "0x00000000000000000000000058c20fe41c23e2034ff0a498076ac7dc3457f2c8", "is": "0x000000000000000000000000c2d54e4d795469f8616612cc343af078a892f36f"}
    found: 0x000000000000000000000000c2d54e4d795469f8616612cc343af078a892f36f
- [ok] omit2-img: wallet 0x58c20fe4 has its own signer set stored
    {"storage": "0x58c20fe41c23e2034ff0a498076ac7dc3457f2c8", "slot": "0xad348b32c79cd46ad46d61aede26d38affaee58f9a122f91eb271e08720464bf", "is": "0x3bfcfd23df6247e1f218a8d91090ae20bc54ba345b35636e1ed5e08e5b8db082"}
    found: 0x3bfcfd23df6247e1f218a8d91090ae20bc54ba345b35636e1ed5e08e5b8db082
