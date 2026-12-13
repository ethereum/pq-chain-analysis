# The author proposes: not-affected

This address is a retired Compound III (USDC market) implementation, not in use at block 26,438,999. The USDC market proxy 0xc3d688b66703497daa19211eedff47f25384cdc3 ran it until block 23,639,001 and has run other implementations since; at the block it runs 0x0b07565a8ef48170e15918b251ebd95109b23255. This address's own storage was never initialized: lastAccrualTime and every total are zero (slots 0 and 1), and it holds no USDC and no ETH, so an allowBySig here would grant rights over nothing. The proxy, which holds the market, belongs to its own row.

# The author's checks, as run

- [ok] slot0: the packed interest and tracking indices of this address are zero: initializeStorage never ran here
    {"storage": "0xb5dcf2711cf76bbe9d99f687c59a5421ca2ce13b", "slot": 0, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] slot1: totalSupplyBase, totalBorrowBase, lastAccrualTime and pauseFlags of this address are zero: no supply, no borrow, never initialized
    {"storage": "0xb5dcf2711cf76bbe9d99f687c59a5421ca2ce13b", "slot": 1, "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] init: initializeStorage sets lastAccrualTime, so a zero lastAccrualTime means storage was never initialized
    {"source": "0xb5dcf2711cf76bbe9d99f687c59a5421ca2ce13b", "file": "contracts/CometWithExtendedAssetList.sol", "lines": [207, 211], "has": "lastAccrualTime = getNowInternal();"}
    found: contracts/CometWithExtendedAssetList.sol lines 207-211: function initializeStorage() override external { if (lastAccrualTime != 0) revert AlreadyInitialized(); // Initialize ag
- [ok] base: this implementation is built for the USDC market
    {"call": "0xb5dcf2711cf76bbe9d99f687c59a5421ca2ce13b", "fn": "baseToken()(address)", "is": "0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48"}
    found: 0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48
- [ok] usdc: this address holds no USDC
    {"call": "0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48", "fn": "balanceOf(address)(uint256)", "args": ["0xb5dcf2711cf76bbe9d99f687c59a5421ca2ce13b"], "is": 0}
    found: 0
- [ok] eth: this address holds no ETH
    {"call": "0xcA11bde05977b3631167028862bE2a173976CA11", "fn": "getEthBalance(address)(uint256)", "args": ["0xb5dcf2711cf76bbe9d99f687c59a5421ca2ce13b"], "is": 0}
    found: 0
- [ok] proxy-now: the live Compound III USDC proxy runs implementation 0x0b07565a…, not this address
    {"storage": "0xc3d688b66703497daa19211eedff47f25384cdc3", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0b07565a8ef48170e15918b251ebd95109b23255"}
    found: 0x0000000000000000000000000b07565a8ef48170e15918b251ebd95109b23255
- [ok] proxy-before: earlier the proxy ran yet another implementation, 0x63e74915…
    {"storage": "0xc3d688b66703497daa19211eedff47f25384cdc3", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "at": 26100000, "is": "0x63e749153baf1838f63ca22c275370bd2b1ceb15"}
    found: 0x00000000000000000000000063e749153baf1838f63ca22c275370bd2b1ceb15
- [ok] fallback: allowBySig is reached through the fallback's delegatecall to the extension, so it writes only this address's own (empty) storage
    {"source": "0xb5dcf2711cf76bbe9d99f687c59a5421ca2ce13b", "file": "contracts/CometWithExtendedAssetList.sol", "lines": [1242, 1246], "has": "delegatecall(gas(), delegate, 0, calldatasize(), 0, 0)"}
    found: contracts/CometWithExtendedAssetList.sol lines 1242-1246: fallback() external payable { address delegate = extensionDelegate; assembly { calldatacopy(0, 0, calldatasize()) let re
- [ok] proxy-then: the USDC market proxy ran this address until block 23,639,001
    {"storage": "0xc3d688b66703497daa19211eedff47f25384cdc3", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "at": 23639001, "is": "0x000000000000000000000000b5dcf2711cf76bbe9d99f687c59a5421ca2ce13b"}
    found: 0x000000000000000000000000b5dcf2711cf76bbe9d99f687c59a5421ca2ce13b
- [ok] proxy-switch: from block 23,639,002 the proxy ran another implementation: this address is retired
    {"storage": "0xc3d688b66703497daa19211eedff47f25384cdc3", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "at": 23639002, "is": "0x000000000000000000000000df2cd7552610e3b5cddd410ca89a172ac0ad444c"}
    found: 0x000000000000000000000000df2cd7552610e3b5cddd410ca89a172ac0ad444c
