# The author proposes: not-affected

This address is implementation code that was never initialized or used alone: initialized() is false, authorizedSigner(), creator() and collection() are unset, no claim is recorded and it holds no ETH. The EIP-1167 minimal proxy 0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411 runs its code with its own state: initialized true and authorized signer 0x240acf16b5401e2edb543b798aca6bc3041b948d. That proxy is the copy in use; not affected here.

# The author's checks, as run

- [ok] code-impl: the address holds contract code of 9,350 bytes
    {"code": "0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60", "is": "contract", "bytes": 9350}
    found: contract, 9,350 bytes
- [ok] uninit: this address was never initialized
    {"call": "0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60", "fn": "initialized()(bool)", "is": false}
    found: False
- [ok] init-slot: the initialized flag in storage slot 30 is zero at the block
    {"storage": "0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60", "slot": "0x1e", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-signer: no authorized signer is set at this address
    {"call": "0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60", "fn": "authorizedSigner()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-creator: no creator is set at this address
    {"call": "0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60", "fn": "creator()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-collection: no collection is set at this address
    {"call": "0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60", "fn": "collection()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] no-claimed: no claim is recorded at this address
    {"call": "0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60", "fn": "totalClaimed()(uint256)", "is": 0}
    found: 0
- [ok] no-pool: the pool balance at this address is zero
    {"call": "0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60", "fn": "poolBalance()(uint256)", "is": 0}
    found: 0
- [ok] no-eth: the address holds no ETH at the block
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x88a2259d5a1b21db47f2f3998870a2eb4d51cd60"], "is": 0}
    found: 0
- [ok] proxy-code: the account 0xbcb22864... holds 45-byte minimal proxy code
    {"code": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "is": "contract", "bytes": 45}
    found: contract, 45 bytes
- [ok] proxy-target: the proxy's code is the standard EIP-1167 form delegating to this address
    {"bytecode": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "has": "363d3d373d3d3d363d7388a2259d5a1b21db47f2f3998870a2eb4d51cd605af43d82803e903d91602b57fd5bf3"}
    found: present in 45 bytes
- [ok] proxy-init: the proxy has its own initialized state
    {"call": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "fn": "initialized()(bool)", "is": true}
    found: True
- [ok] proxy-signer: the proxy's own authorized signer is set
    {"call": "0xbcb228646474ef0e0c2d84d0bc4ec1ab04ddb411", "fn": "authorizedSigner()(address)", "is": "0x240acf16b5401e2edb543b798aca6bc3041b948d"}
    found: 0x240acf16b5401e2edb543b798aca6bc3041b948d
