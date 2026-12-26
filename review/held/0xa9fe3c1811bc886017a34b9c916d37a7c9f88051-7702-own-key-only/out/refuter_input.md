# The author proposes: not-affected

The code's only signature recovery is in a signed initializer that accepts only the running account's own key and only when that account is an EIP-7702 delegation to this code. At this address, the delegate itself, the code is real (15,043 bytes, not a 23-byte delegation), the initializers are disabled for good (the initializer slot holds the maximum version) and the signed call reverts with InvalidInitialization. Nobody relies on a signature here; the notice belongs to accounts that delegate to this code, and none does at the block.

It rests on: not-in-use. Live addresses that run this code: none.

# The author's checks, as run

- [ok] code: the address holds 15,043 bytes of real code, not an EIP-7702 delegation
    {"code": "0xa9fe3c1811bc886017a34b9c916d37a7c9f88051", "is": "contract", "bytes": 15043}
    found: contract, 15,043 bytes
- [ok] recover-self: the code calls ecrecover and reverts unless the recovered address is nonzero and equals the address the code runs at
    {"bytecode": "0xa9fe3c1811bc886017a34b9c916d37a7c9f88051", "has": "60015afa15610560575f516001600160a01b03168015611b16573003611b1657"}
    found: present in 15,043 bytes
- [ok] self-delegation: the signed initializer first requires the running account's code to be 23 bytes starting with 0xef, an EIP-7702 delegation
    {"bytecode": "0xa9fe3c1811bc886017a34b9c916d37a7c9f88051", "has": "60178151036115fc5760ef60f81b"}
    found: present in 15,043 bytes
- [ok] init-disabled: the initializers of this address are disabled for good (version set to the maximum)
    {"storage": "0xa9fe3c1811bc886017a34b9c916d37a7c9f88051", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x000000000000000000000000000000000000000000000000ffffffffffffffff"}
    found: 0x000000000000000000000000000000000000000000000000ffffffffffffffff
- [ok] init-reverts: the signed initializer called at this address reverts with InvalidInitialization before any signature is read
    {"call": "0xa9fe3c1811bc886017a34b9c916d37a7c9f88051", "data": "0xfa7b71ab0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000003000000000000000000000000000000000000000000000000000000174876e7ff0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "0xf92ee8a9"}
    found: reverted (eth_call: {'data': '0xf92ee8a9', 'code': 3, 'message': 'execution reverted'})
