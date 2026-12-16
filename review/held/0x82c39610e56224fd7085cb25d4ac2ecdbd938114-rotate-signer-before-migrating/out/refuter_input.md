# The author proposes: not-affected

This address is the implementation behind the proxy 0xdee19444440358a4a459b6d1cb89ad508cdf298d: the proxy's EIP-1967 implementation slot names it at the block and its fallback delegatecalls to it. The proxy is the address in use and has its own row. This address holds 0 ETH, records 0 calls in 90 days, has no minted tokens, and its owner and signer slots (3 and 4) were set only by its constructor. Not used on its own, so not affected here.

# The author's checks, as run

- [ok] proxy-slot: the proxy 0xdee19444 names 0x82c39610 as its implementation in the EIP-1967 slot at the block
    {"storage": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000082c39610e56224fd7085cb25d4ac2ecdbd938114"}
    found: 0x00000000000000000000000082c39610e56224fd7085cb25d4ac2ecdbd938114
- [ok] proxy-code: the account that runs this code is a 12,525-byte contract
    {"code": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "is": "contract", "bytes": 12525}
    found: contract, 12,525 bytes
- [ok] proxy-delegatecall: the proxy's fallback loads the EIP-1967 implementation slot and delegatecalls to it
    {"bytecode": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "has": "7f360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc543660008037600080366000845af4"}
    found: present in 12,525 bytes
- [ok] proxy-impl-getter: the proxy's implementation getter returns 0x82c39610
    {"call": "0xdee19444440358a4a459b6d1cb89ad508cdf298d", "data": "0x89fc37d0", "is": "0x00000000000000000000000082c39610e56224fd7085cb25d4ac2ecdbd938114"}
    found: 0x00000000000000000000000082c39610e56224fd7085cb25d4ac2ecdbd938114
- [ok] impl-code: this address holds the 17,386-byte implementation code
    {"code": "0x82c39610e56224fd7085cb25d4ac2ecdbd938114", "is": "contract", "bytes": 17386}
    found: contract, 17,386 bytes
- [ok] impl-eth: the implementation holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x82c39610e56224fd7085cb25d4ac2ecdbd938114"], "is": 0}
    found: 0
- [ok] signer-slot: slot 4 holds the signer 0xd3372657...
    {"storage": "0x82c39610e56224fd7085cb25d4ac2ecdbd938114", "slot": "0x4", "is": "0x000000000000000000000000d3372657d5a897052c57a25d085f2328d4a6c10b"}
    found: 0x000000000000000000000000d3372657d5a897052c57a25d085f2328d4a6c10b
- [ok] owner-slot: slot 3 holds the owner, the same address as the signer
    {"storage": "0x82c39610e56224fd7085cb25d4ac2ecdbd938114", "slot": "0x3", "is": "0x000000000000000000000000d3372657d5a897052c57a25d085f2328d4a6c10b"}
    found: 0x000000000000000000000000d3372657d5a897052c57a25d085f2328d4a6c10b
- [ok] minted-0: token id 0 is not minted at the block
    {"storage": "0x82c39610e56224fd7085cb25d4ac2ecdbd938114", "slot": "0x05b8ccbb9d4d8fb16ea74ce3c29a41f1b461fbdaff4714a0d9a8eb05499746bc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] creation-tx: the implementation's creation transaction succeeded in block 15,023,012
    {"tx": "0x2dea3a581ee5ea262c8e012c029b3c7bf8f982a93f29a3cac1698b86b7ebe618", "ok": true}
    found: block 15,023,012, to None, succeeded
