# The author proposes: not-affected

This address is the ForeignBridgeNativeToErc implementation behind the EternalStorageProxy 0xfa14244c3b1995bd359d0ab91238dea6600a3845, which points at it in storage slot 8 and is initialized with its own validator contract 0xd3718f2bf7a74dcb7511bdb58f6988533e3da7ba and token 0xfcf8a5b6c0959cb0d3425afc3b9b39ff79bf5f12. The implementation itself was never initialized: isInitialized is false and its validatorContract is the zero address, so executeSignatures reverts here before any signature counts, and no validator key is trusted at this address. The bridge in use is the proxy 0xfa14244c3b1995bd359d0ab91238dea6600a3845, which has no row or card yet: the reader should add it as a row of its own.

# The author's checks, as run

- [ok] impl-uninit: the implementation was never initialized
    {"call": "0x0da80978128007ae9d8c69f957b43062f641be99", "fn": "isInitialized()(bool)", "is": false}
    found: False
- [ok] impl-novalidators: the implementation has no validator contract
    {"call": "0x0da80978128007ae9d8c69f957b43062f641be99", "fn": "validatorContract()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] impl-exec-reverts: executeSignatures with a well-formed 104-byte message reverts at the implementation
    {"call": "0x0da80978128007ae9d8c69f957b43062f641be99", "data": "0x3f7658fd000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000068111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010100000000000000000000000000000000000000000000000000000000000000", "reverts": true}
    found: reverted (eth_call: {'data': '0x', 'code': 3, 'message': 'execution reverted'})
- [ok] validator-source: the recovered address counts only if the stored validator contract accepts it, after asking it for requiredSignatures
    {"source": "0x0da80978128007ae9d8c69f957b43062f641be99", "file": "ForeignBridgeNativeToErc.sol", "lines": [249, 271], "has": "require(_validatorContract.isValidator(recoveredAddress));"}
    found: ForeignBridgeNativeToErc.sol lines 249-271: uint256 requiredSignatures = _validatorContract.requiredSignatures(); uint256 amount; assembly { amount := and(mload(add
- [ok] proxy-slot: the proxy stores this address as its implementation
    {"storage": "0xfa14244c3b1995bd359d0ab91238dea6600a3845", "slot": "0x8", "is": "0x0000000000000000000000000da80978128007ae9d8c69f957b43062f641be99"}
    found: 0x0000000000000000000000000da80978128007ae9d8c69f957b43062f641be99
- [ok] proxy-impl: the proxy runs this code
    {"call": "0xfa14244c3b1995bd359d0ab91238dea6600a3845", "fn": "implementation()(address)", "is": "0x0da80978128007ae9d8c69f957b43062f641be99"}
    found: 0x0da80978128007ae9d8c69f957b43062f641be99
- [ok] proxy-init: the proxy is initialized
    {"call": "0xfa14244c3b1995bd359d0ab91238dea6600a3845", "fn": "isInitialized()(bool)", "is": true}
    found: True
- [ok] proxy-validators: the proxy trusts its own validator contract
    {"call": "0xfa14244c3b1995bd359d0ab91238dea6600a3845", "fn": "validatorContract()(address)", "is": "0xd3718f2bf7a74dcb7511bdb58f6988533e3da7ba"}
    found: 0xd3718f2bf7a74dcb7511bdb58f6988533e3da7ba
- [ok] proxy-token: the proxy bridges its own token
    {"call": "0xfa14244c3b1995bd359d0ab91238dea6600a3845", "fn": "erc677token()(address)", "is": "0xfcf8a5b6c0959cb0d3425afc3b9b39ff79bf5f12"}
    found: 0xfcf8a5b6c0959cb0d3425afc3b9b39ff79bf5f12
