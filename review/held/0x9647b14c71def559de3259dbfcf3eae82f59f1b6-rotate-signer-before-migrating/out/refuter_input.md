# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
TelePay owner's signed trading shortcut stops once its account takes real code

Contract: TelePay 0x9647b14c71def559de3259dbfcf3eae82f59f1b6
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9647b14c71def559de3259dbfcf3eae82f59f1b6#code)

Why this severity: The signed shortcut stops for an owner account with real code; the direct call does the same, so nothing is locked.

What happens: TelePay is an ERC-20 token; its owner enables trading by direct call or by an ECDSA signature, and trading is already enabled at the block. Under EIP-8151 the signed path stops working once the owner account takes real code; the direct call still works, and an EIP-7702 delegation keeps working.

What the team can do: Call enableTrading directly if the owner account takes real code; the signed enableTradingWithPermit path then reverts.

Evidence:
- [enableTradingWithPermit](https://etherscan.io/address/0x9647b14c71def559de3259dbfcf3eae82f59f1b6#code) recovers the signer with ecrecover and requires it to equal the owner.
- [enableTrading](https://etherscan.io/address/0x9647b14c71def559de3259dbfcf3eae82f59f1b6#code) sets the same two flags and requires the caller to be the owner.

# Sentences of What happens

- what-1: TelePay is an ERC-20 token; its owner enables trading by direct call or by an ECDSA signature, and trading is already enabled at the block.  (checks: name, symbol, erc20, direct-enable, permit-body, recover, require, trading-active, swap-enabled)
- what-2: Under EIP-8151 the signed path stops working once the owner account takes real code; the direct call still works, and an EIP-7702 delegation keeps working.  (checks: recover, require, no-1271, no-1271-legacy, owner-code, direct-enable, onlyowner, eip)

# Other parts and their checks

- evidence-1: checks permit-body, recover, require, sel-permit
- evidence-2: checks direct-enable, onlyowner, permit-flags, sel-direct
- justification: checks recover, require, eip, direct-enable, onlyowner, trading-active, swap-enabled, owner-code
- action: checks direct-enable, onlyowner, recover, require, owner, owner-code, owner-nonce
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] name: the token's name is TelePay
    {"call": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "fn": "name()(string)", "is": "TelePay"}
    found: TelePay
- [ok] symbol: the token's symbol is PAY
    {"call": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "fn": "symbol()(string)", "is": "PAY"}
    found: PAY
- [ok] erc20: TelePay is an ERC-20 token with an Ownable owner
    {"source": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "file": "TelePay.sol", "line": 527, "has": "contract TelePay is ERC20, Ownable {"}
    found: TelePay.sol lines 527-527: contract TelePay is ERC20, Ownable {
- [ok] permit-body: the signed entry point exists and any caller may submit a signature
    {"source": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "file": "TelePay.sol", "lines": [638, 670], "has": "function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {"}
    found: TelePay.sol lines 638-670: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external { bytes32 domainHash = keccak256( abi.encode( k
- [ok] recover: enableTradingWithPermit recovers the signer with ecrecover
    {"source": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "file": "TelePay.sol", "line": 665, "has": "address sender = ecrecover(digest, v, r, s);"}
    found: TelePay.sol lines 665-665: address sender = ecrecover(digest, v, r, s);
- [ok] require: the recovered address must equal owner() or the call reverts
    {"source": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "file": "TelePay.sol", "line": 666, "has": "require(sender == owner(), \"Invalid signature\");"}
    found: TelePay.sol lines 666-666: require(sender == owner(), "Invalid signature");
- [ok] permit-flags: the signed path sets tradingActive and swapEnabled to true
    {"source": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "file": "TelePay.sol", "lines": [668, 669], "has": "tradingActive = true; swapEnabled = true;"}
    found: TelePay.sol lines 668-669: tradingActive = true; swapEnabled = true;
- [ok] direct-enable: enableTrading sets the same two flags and only the owner can call it
    {"source": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "file": "TelePay.sol", "lines": [633, 636], "has": "function enableTrading() external onlyOwner { tradingActive = true; swapEnabled = true; }"}
    found: TelePay.sol lines 633-636: function enableTrading() external onlyOwner { tradingActive = true; swapEnabled = true; }
- [ok] onlyowner: the onlyOwner modifier requires the caller to be the owner
    {"source": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "file": "TelePay.sol", "lines": [32, 35], "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: TelePay.sol lines 32-35: modifier onlyOwner() { require(owner() == _msgSender(), "Ownable: caller is not the owner"); _; }
- [ok] owner: owner() at the block is 0xbbf2D509df8e365858Cd683a15b8F9AD3608d8b5
    {"call": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "fn": "owner()(address)", "is": "0xbbf2D509df8e365858Cd683a15b8F9AD3608d8b5"}
    found: 0xbbf2d509df8e365858cd683a15b8f9ad3608d8b5
- [ok] owner-code: the owner account has no code at the block
    {"code": "0xbbf2d509df8e365858cd683a15b8f9ad3608d8b5", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner account has sent transactions
    {"nonce": "0xbbf2d509df8e365858cd683a15b8f9ad3608d8b5", "is": 13}
    found: 13
- [ok] trading-active: trading is already enabled at the block
    {"call": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "fn": "tradingActive()(bool)", "is": true}
    found: True
- [ok] swap-enabled: swap is already enabled at the block
    {"call": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "fn": "swapEnabled()(bool)", "is": true}
    found: True
- [ok] no-1271: the runtime code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "has": "1626ba7e", "absent": true}
    found: absent in 21,960 bytes
- [ok] no-1271-legacy: the runtime code holds no legacy isValidSignature selector
    {"bytecode": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "has": "20c13b0b", "absent": true}
    found: absent in 21,960 bytes
- [ok] code-size: this address holds contract code of 21,960 bytes
    {"code": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "is": "contract", "bytes": 21960}
    found: contract, 21,960 bytes
- [ok] proxy-slot: the EIP-1967 implementation slot is empty, so this address is not a proxy
    {"storage": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] sel-permit: the runtime code has the signed enableTradingWithPermit function
    {"selector": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "fn": "enableTradingWithPermit(uint8,bytes32,bytes32)"}
    found: 0xa90eab8c present
- [ok] sel-direct: the runtime code has the direct enableTrading function
    {"selector": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "fn": "enableTrading()"}
    found: 0x8a8c523c present
- [ok] update-swap: the owner can set swapEnabled false or true directly with updateSwapEnabled
    {"source": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "file": "TelePay.sol", "lines": [724, 726], "has": "function updateSwapEnabled(bool enabled) external onlyOwner { swapEnabled = enabled; }"}
    found: TelePay.sol lines 724-726: function updateSwapEnabled(bool enabled) external onlyOwner { swapEnabled = enabled; }
- [ok] direct-works: enableTrading succeeds from the owner at the block
    {"call": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "fn": "enableTrading()()", "from": "0xbbf2d509df8e365858cd683a15b8f9ad3608d8b5", "is": []}
    found: 
- [ok] sig-invalid: a signature that does not recover to the owner reverts with Invalid signature
    {"call": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "fn": "enableTradingWithPermit(uint8,bytes32,bytes32)()", "args": [0, "0x0000000000000000000000000000000000000000000000000000000000000000", "0x0000000000000000000000000000000000000000000000000000000000000000"], "reverts_with": "Invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [skip] eip: EIP-8151 makes ecrecover return nothing for an account with real code, except an EIP-7702 delegation
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] eth-balance: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9647b14c71def559de3259dbfcf3eae82f59f1b6"], "is": 0}
    found: 0
- [ok] held-self: the contract holds a balance of its own unpriced PAY token
    {"call": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "fn": "balanceOf(address)(uint256)", "args": ["0x9647b14c71def559de3259dbfcf3eae82f59f1b6"], "is": "192319999999999999999999"}
    found: 192319999999999999999999
- [ok] supply: the token's total supply is 1,000,000 PAY
    {"call": "0x9647b14c71def559de3259dbfcf3eae82f59f1b6", "fn": "totalSupply()(uint256)", "is": "1000000000000000000000000"}
    found: 1000000000000000000000000
