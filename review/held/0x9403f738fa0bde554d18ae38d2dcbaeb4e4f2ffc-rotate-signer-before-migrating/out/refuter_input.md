# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Owner loses its signed trading switch once its account takes real code

Contract: Token 0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc#code)

Why this severity: The owner loses only the signed way by moving to real code; it can still set swapEnabled directly and rotate its key.

What happens: Anyone can set the trading and swap flags with the owner's signature; the owner can call enableTrading. Both flags are off and it holds no ETH, so enableTrading reverts; updateSwapEnabled works for the owner. Real code at the owner's account stops the signed path; an EIP-7702 delegation keeps it.

What the team can do: Call updateSwapEnabled to set the swap flag, or use transferOwnership for a new owner key, before the owner's account takes real code.

Evidence:
- The [verified source](https://etherscan.io/address/0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc#code) recovers the signer with ecrecover, requires it to equal owner(), and sets both flags.
- [enableTrading](https://etherscan.io/address/0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc#code) sets the same flags for the owner directly but reverts at the block with no ETH held; updateSwapEnabled works for the owner.
- The [owner](https://etherscan.io/address/0x4ede879ff89348407fa6d14d8d4e0abf70e969ae) holds an EIP-7702 delegation, not real code; both flags read false at the block.

# Sentences of What happens

- what-1: Anyone can set the trading and swap flags with the owner's signature; the owner can call enableTrading.  (checks: sigfn, recover, sets, valid, direct-fn, direct-sets)
- what-2: Both flags are off and it holds no ETH, so enableTrading reverts; updateSwapEnabled works for the owner.  (checks: trading-off, swap-off, eth-zero, enable-liq, enable-reverts, update-fn, update-works)
- what-3: Real code at the owner's account stops the signed path; an EIP-7702 delegation keeps it.  (checks: recover, owner, owner-code, no-1271, no-1271-legacy)

# Other parts and their checks

- evidence-1: checks sigfn, recover, sets, valid, invalid
- evidence-2: checks direct-fn, direct-sets, enable-liq, eth-zero, enable-reverts, update-fn, update-works
- evidence-3: checks owner, owner-code, trading-off, swap-off
- justification: checks recover, owner-code, update-fn, update-works, rotate, ownable
- action: checks update-fn, update-works, rotate, ownable, owner, owner-code
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] sigfn: openTradingWithPermit is external and takes an ECDSA signature, with no caller check
    {"source": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "file": "contracts/ttt.sol", "line": 603, "has": "function openTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {"}
    found: contracts/ttt.sol lines 603-603: function openTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
- [ok] recover: the signer is recovered with ecrecover and must equal owner()
    {"source": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "file": "contracts/ttt.sol", "lines": [630, 631], "has": "address sender = ecrecover(digest, v, r, s); require(sender == owner(), \"Invalid signature\");"}
    found: contracts/ttt.sol lines 630-631: address sender = ecrecover(digest, v, r, s); require(sender == owner(), "Invalid signature");
- [ok] sets: a valid signature sets tradingActive and swapEnabled to true
    {"source": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "file": "contracts/ttt.sol", "lines": [633, 634], "has": "tradingActive = true; swapEnabled = true;"}
    found: contracts/ttt.sol lines 633-634: tradingActive = true; swapEnabled = true;
- [ok] valid: with the owner slot set to a test key, its signature is accepted
    {"call": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "fn": "openTradingWithPermit(uint8,bytes32,bytes32)()", "args": [27, "0x08128f8b051d8de6edfff90519ed11832a0031e535858e9ef483a1ecba99f9fc", "0x5f3337419d73e7f96e1919cf7e12d3ba2ad87dd38eb6ceca31d384758f2021e9"], "from": "0x0000000000000000000000000000000000000001", "override": {"0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000005": "0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"}}}, "is": []}
    found: 
- [ok] invalid: the same signature is refused at the block, where the owner is another address
    {"call": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "fn": "openTradingWithPermit(uint8,bytes32,bytes32)()", "args": [27, "0x08128f8b051d8de6edfff90519ed11832a0031e535858e9ef483a1ecba99f9fc", "0x5f3337419d73e7f96e1919cf7e12d3ba2ad87dd38eb6ceca31d384758f2021e9"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "Invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] direct-fn: enableTrading is the owner-only direct call
    {"source": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "file": "contracts/ttt.sol", "lines": [591, 597], "has": "function enableTrading() external onlyOwner {"}
    found: contracts/ttt.sol lines 591-597: function enableTrading() external onlyOwner { require(!tradingActive,"trading is already open"); uniswapRouter.addLiquid
- [ok] enable-liq: enableTrading adds liquidity with the contract's ETH balance before setting the flags
    {"source": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "file": "contracts/ttt.sol", "line": 593, "has": "uniswapRouter.addLiquidityETH{value: address(this).balance}(address(this),balanceOf(address(this)),0,0,owner(),block.timestamp);"}
    found: contracts/ttt.sol lines 593-593: uniswapRouter.addLiquidityETH{value: address(this).balance}(address(this),balanceOf(address(this)),0,0,owner(),block.tim
- [ok] direct-sets: enableTrading sets the same two flags
    {"source": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "file": "contracts/ttt.sol", "lines": [595, 596], "has": "tradingActive = true; swapEnabled = true;"}
    found: contracts/ttt.sol lines 595-596: tradingActive = true; swapEnabled = true;
- [ok] enable-reverts: the owner's enableTrading call reverts at the block
    {"call": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "fn": "enableTrading()()", "from": "0x4ede879ff89348407fa6d14d8d4e0abf70e969ae", "reverts_with": "ds-math-sub-underflow"}
    found: reverted (eth_call: {'message': 'execution reverted: ds-math-sub-underflow', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000000)
- [ok] eth-zero: the contract holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc"], "is": "0"}
    found: 0
- [ok] update-fn: updateSwapEnabled is owner-only and sets swapEnabled directly
    {"source": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "file": "contracts/ttt.sol", "lines": [655, 657], "has": "function updateSwapEnabled(bool enabled) external onlyOwner { swapEnabled = enabled; }"}
    found: contracts/ttt.sol lines 655-657: function updateSwapEnabled(bool enabled) external onlyOwner { swapEnabled = enabled; }
- [ok] update-works: the owner's updateSwapEnabled(true) call succeeds at the block
    {"call": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "fn": "updateSwapEnabled(bool)()", "args": [true], "from": "0x4ede879ff89348407fa6d14d8d4e0abf70e969ae", "is": []}
    found: 
- [ok] trading-off: tradingActive reads false at the block
    {"call": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "fn": "tradingActive()(bool)", "is": false}
    found: False
- [ok] swap-off: swapEnabled reads false at the block
    {"call": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "fn": "swapEnabled()(bool)", "is": false}
    found: False
- [ok] owner: the owner whose signature the permit accepts at the block
    {"call": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "fn": "owner()(address)", "is": "0x4ede879ff89348407fa6d14d8d4e0abf70e969ae"}
    found: 0x4ede879ff89348407fa6d14d8d4e0abf70e969ae
- [ok] owner-slot: slot 5 holds the owner the signature is compared with
    {"storage": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "slot": 5, "is": "0x0000000000000000000000004ede879ff89348407fa6d14d8d4e0abf70e969ae"}
    found: 0x0000000000000000000000004ede879ff89348407fa6d14d8d4e0abf70e969ae
- [ok] owner-code: the owner's account holds an EIP-7702 delegation, not real code
    {"code": "0x4ede879ff89348407fa6d14d8d4e0abf70e969ae", "is": "delegation", "target": "0x08bf3aa11cf3063ae49c9383e74eb72b3329aa24"}
    found: delegation, 23 bytes, delegated to 0x08bf3aa11cf3063ae49c9383e74eb72b3329aa24
- [ok] owner-nonce: the owner's account has sent 210 transactions
    {"nonce": "0x4ede879ff89348407fa6d14d8d4e0abf70e969ae", "is": 210}
    found: 210
- [ok] rotate: transferOwnership replaces the owner and is owner-only
    {"source": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "file": "contracts/ttt.sol", "lines": [37, 40], "has": "function transferOwnership(address newOwner) public virtual onlyOwner {"}
    found: contracts/ttt.sol lines 37-40: function transferOwnership(address newOwner) public virtual onlyOwner { require(newOwner != address(0), "Ownable: new ow
- [ok] ownable: onlyOwner admits only the current owner
    {"source": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "file": "contracts/ttt.sol", "lines": [28, 31], "has": "modifier onlyOwner() { require(owner() == _msgSender(), \"Ownable: caller is not the owner\"); _; }"}
    found: contracts/ttt.sol lines 28-31: modifier onlyOwner() { require(owner() == _msgSender(), "Ownable: caller is not the owner"); _; }
- [ok] no-1271: the runtime code has no final ERC-1271 selector
    {"selector": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the runtime code has no legacy ERC-1271 selector
    {"selector": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] limits-off: limitsInEffect reads false at the block
    {"call": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "fn": "limitsInEffect()(bool)", "is": false}
    found: False
- [ok] limits-src: _removeLimits sets limitsInEffect to false
    {"source": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "file": "contracts/ttt.sol", "lines": [651, 653], "has": "function _removeLimits() private { limitsInEffect = false; }"}
    found: contracts/ttt.sol lines 651-653: function _removeLimits() private { limitsInEffect = false; }
- [ok] limits-init: the constructor calls _removeLimits
    {"source": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "file": "contracts/ttt.sol", "line": 579, "has": "_removeLimits();"}
    found: contracts/ttt.sol lines 579-579: _removeLimits();
- [ok] limits-use: the tradingActive check sits inside the limitsInEffect block
    {"source": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "file": "contracts/ttt.sol", "lines": [765, 772], "has": "if (limitsInEffect) { if (from != owner() && to != owner() && to != address(0) && to != address(0xdead) && !swapping) { if (!tradingActive) {"}
    found: contracts/ttt.sol lines 765-772: if (limitsInEffect) { if (from != owner() && to != owner() && to != address(0) && to != address(0xdead) && !swapping) { 
- [ok] swap-use: swapEnabled only gates the swapBack call in _transfer
    {"source": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "file": "contracts/ttt.sol", "lines": [792, 797], "has": "if (canSwap && swapEnabled && !swapping && !ammPairs[from] && !isExcludedFromFees[from] && !isExcludedFromFees[to]) {"}
    found: contracts/ttt.sol lines 792-797: if (canSwap && swapEnabled && !swapping && !ammPairs[from] && !isExcludedFromFees[from] && !isExcludedFromFees[to]) {
- [ok] swapback: swapBack returns early while tokensForMarket and tokensForDev are zero
    {"source": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "file": "contracts/ttt.sol", "lines": [696, 700], "has": "uint256 totalTokensToSwap = tokensForMarket + tokensForDev; bool success; if (contractBalance == 0 || totalTokensToSwap == 0) return;"}
    found: contracts/ttt.sol lines 696-700: uint256 totalTokensToSwap = tokensForMarket + tokensForDev; bool success; if (contractBalance == 0 || totalTokensToSwap 
- [ok] takefee: fees are never taken, so the swap buckets stay zero
    {"source": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "file": "contracts/ttt.sol", "lines": [808, 810], "has": "uint256 fee = 0; takeFee = false; if (takeFee) {"}
    found: contracts/ttt.sol lines 808-810: uint256 fee = 0; takeFee = false; if (takeFee) {
- [ok] total-supply: the total supply is 1e18 base units
    {"call": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "fn": "totalSupply()(uint256)", "is": "1000000000000000000"}
    found: 1000000000000000000
- [ok] held: the contract holds the whole 1e18 supply
    {"call": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "fn": "balanceOf(address)(uint256)", "args": ["0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc"], "is": "1000000000000000000"}
    found: 1000000000000000000
- [ok] pair-bal: the Uniswap pair holds no tokens
    {"call": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "fn": "balanceOf(address)(uint256)", "args": ["0x458531e08729fa81eba6abca6af8935acd2857c5"], "is": "0"}
    found: 0
- [ok] pair-reserves: the Uniswap pair has no reserves
    {"call": "0x458531e08729fa81eba6abca6af8935acd2857c5", "fn": "getReserves()(uint112,uint112,uint32)", "is": [0, 0, 0]}
    found: 0, 0, 0
- [ok] receive: the contract can receive ETH
    {"source": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "file": "contracts/ttt.sol", "line": 583, "has": "receive() external payable {}"}
    found: contracts/ttt.sol lines 583-583: receive() external payable {}
- [ok] no-upgrade: the runtime code has no upgradeTo selector
    {"selector": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] no-upgrade-call: the runtime code has no upgradeToAndCall selector
    {"selector": "0x9403f738fa0bde554d18ae38d2dcbaeb4e4f2ffc", "fn": "upgradeToAndCall(address,bytes)", "absent": true}
    found: 0x4f1ef286 absent
