# The author proposes: not-affected

Not used on its own; its proxy runs it. The proxy 0xa1f42567559aba5ff0aac84cde1aaf1f9dbb888f holds this address in its EIP-1967 implementation slot at the block, and is reviewed under its own row of this issue. This address was never set up here: its Initializable slot is zero, signer() is the zero address, nextPacketId() is 0 and it holds no ETH.

# The author's checks, as run

- [ok] proxy: the proxy's EIP-1967 implementation slot points at this address
    {"storage": "0xa1f42567559aba5ff0aac84cde1aaf1f9dbb888f", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x00000000000000000000000085096a88bca1ebd94158afe3f256011a7d08543d"}
    found: 0x00000000000000000000000085096a88bca1ebd94158afe3f256011a7d08543d
- [ok] init: the Initializable slot is zero: never set up at this address
    {"storage": "0x85096a88bca1ebd94158afe3f256011a7d08543d", "slot": "0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] signer: no signer is set at this address
    {"call": "0x85096a88bca1ebd94158afe3f256011a7d08543d", "fn": "signer()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] packets: no red packet was ever created at this address
    {"call": "0x85096a88bca1ebd94158afe3f256011a7d08543d", "fn": "nextPacketId()(uint256)", "is": "0"}
    found: 0
- [ok] eth: the address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0x85096a88bca1ebd94158afe3f256011a7d08543d"], "is": "0"}
    found: 0
