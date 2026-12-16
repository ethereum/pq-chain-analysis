# The author proposes: not-affected

The only signature check is redeemBounty's isValidMessage: it recovers the signer with ECDSA and compares it with the stored owner, a live account without code (0xee039c73f00a153963d6ac9a32657fe8922c0632), replaceable by transferOwnership. EIP-8151 would make that check fail if the owner's account took real code, but the payout path is closed for good at block 26,438,999: internalRedeem calls the AUC token's transfer, and the token refuses every transfer from this contract 0x936cf3e904b83b1d939c41475dc5f7c470419a3e because canTransfer(from) is false (tokenSaleIsFinished is false, and this contract is neither tokenSaleContract 0x29F01443384c39381040D6b10bBa6631868C760A nor preSaleDistributionContract 0x2cE4FAb9F313F1df0978869C5d302768F1bB471d). The owner-only forcedRedeem calls the same internalRedeem and also reverts; with tokenSaleIsFinished overridden to true, forcedRedeem succeeds, showing that flag is the only blocker. The flag can never become true: only setTokenSaleFinished can set it to true, only tokenSaleContract may call that, and its only call is in AuctusTokenSale.finish(), which can never pass saleCompletedSuccessfully (weiRaised is 0 against the 2,000 ETH soft cap; the fallback that raises weiRaised is closed because endTime 1522504800 has passed, even with the sale halt cleared, and setEndSaleTime and setSoftCap also revert at the block). The token address is fixed in the code and this contract is not a proxy, so no setter or upgrade can change this.

# The author's checks, as run

- [ok] owner-call: the stored owner at the block
    {"call": "0x936cf3e904b83b1d939c41475dc5f7c470419a3e", "fn": "owner()(address)", "is": "0xee039c73f00a153963d6ac9a32657fe8922c0632"}
    found: 0xee039c73f00a153963d6ac9a32657fe8922c0632
- [ok] owner-code: the owner account has no code at the block
    {"code": "0xee039c73f00a153963d6ac9a32657fe8922c0632", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner key has sent 23 transactions, so it is live
    {"nonce": "0xee039c73f00a153963d6ac9a32657fe8922c0632", "is": 23}
    found: 23
- [ok] sig-check: the signature check compares the ECDSA recovery with the stored owner
    {"source": "0x936cf3e904b83b1d939c41475dc5f7c470419a3e", "file": "AuctusBountyDistribution.sol", "lines": [48, 51], "has": "require(owner == ecrecover(keccak256(\"\\x19Ethereum Signed Message:\\n32\", keccak256(this, msg.sender, value, timelimit)), v, r, s));"}
    found: AuctusBountyDistribution.sol lines 48-51: modifier isValidMessage(uint256 value, uint256 timelimit, uint8 v, bytes32 r, bytes32 s) { require(owner == ecrecover(ke
- [ok] redeem: redeemBounty is the only function using the signature check and pays through internalRedeem
    {"source": "0x936cf3e904b83b1d939c41475dc5f7c470419a3e", "file": "AuctusBountyDistribution.sol", "lines": [64, 78], "has": "isValidMessage(value, timelimit, v, r, s)"}
    found: AuctusBountyDistribution.sol lines 64-78: function redeemBounty( uint256 value, uint256 timelimit, uint8 v, bytes32 r, bytes32 s ) isValidMessage(value, timelimit
- [ok] internal: internalRedeem sends the payout through the token's transfer
    {"source": "0x936cf3e904b83b1d939c41475dc5f7c470419a3e", "file": "AuctusBountyDistribution.sol", "lines": [84, 88], "has": "assert(AuctusToken(auctusTokenAddress).transfer(to, value));"}
    found: AuctusBountyDistribution.sol lines 84-88: function internalRedeem(address to, uint256 value) private { escrowedTokens = escrowedTokens.sub(value); assert(AuctusTo
- [ok] forced: forcedRedeem is the owner-only direct payout and also calls internalRedeem
    {"source": "0x936cf3e904b83b1d939c41475dc5f7c470419a3e", "file": "AuctusBountyDistribution.sol", "lines": [80, 82], "has": "function forcedRedeem(address to, uint256 value) onlyOwner public"}
    found: AuctusBountyDistribution.sol lines 80-82: function forcedRedeem(address to, uint256 value) onlyOwner public { internalRedeem(to, value); }
- [ok] token-decl: the payout token address is fixed in the code
    {"source": "0x936cf3e904b83b1d939c41475dc5f7c470419a3e", "file": "AuctusBountyDistribution.sol", "line": 31, "has": "address public auctusTokenAddress = 0xfD89de68b246eB3e21B06e9B65450AC28D222488;"}
    found: AuctusBountyDistribution.sol lines 31-31: address public auctusTokenAddress = 0xfD89de68b246eB3e21B06e9B65450AC28D222488;
- [ok] rotate-src: the owner can replace the stored key
    {"source": "0x936cf3e904b83b1d939c41475dc5f7c470419a3e", "file": "AuctusBountyDistribution.sol", "lines": [53, 56], "has": "function transferOwnership(address newOwner) onlyOwner public"}
    found: AuctusBountyDistribution.sol lines 53-56: function transferOwnership(address newOwner) onlyOwner public { require(newOwner != address(0)); owner = newOwner; }
- [ok] token-addr: the payout token is fixed at this address
    {"call": "0x936cf3e904b83b1d939c41475dc5f7c470419a3e", "fn": "auctusTokenAddress()(address)", "is": "0xfd89de68b246eb3e21b06e9b65450ac28d222488"}
    found: 0xfd89de68b246eb3e21b06e9b65450ac28d222488
- [ok] tok-finished: the token's sale-finished flag is false at the block
    {"call": "0xfd89de68b246eb3e21b06e9b65450ac28d222488", "fn": "tokenSaleIsFinished()(bool)", "is": false}
    found: False
- [ok] tok-sale: the token's sale contract
    {"call": "0xfd89de68b246eb3e21b06e9b65450ac28d222488", "fn": "tokenSaleContract()(address)", "is": "0x29f01443384c39381040d6b10bba6631868c760a"}
    found: 0x29f01443384c39381040d6b10bba6631868c760a
- [ok] tok-presale: the token's pre-sale distribution contract
    {"call": "0xfd89de68b246eb3e21b06e9b65450ac28d222488", "fn": "preSaleDistributionContract()(address)", "is": "0x2ce4fab9f313f1df0978869c5d302768f1bb471d"}
    found: 0x2ce4fab9f313f1df0978869c5d302768f1bb471d
- [ok] can-transfer: transfers are allowed only when the sale is finished or from the sale or pre-sale distribution contract
    {"source": "0xfd89de68b246eb3e21b06e9b65450ac28d222488", "file": "AuctusToken.sol", "lines": [191, 193], "has": "return (tokenSaleIsFinished || from == tokenSaleContract || from == preSaleDistributionContract);"}
    found: AuctusToken.sol lines 191-193: function canTransfer(address from) private view returns (bool) { return (tokenSaleIsFinished || from == tokenSaleContrac
- [ok] internal-transfer: every transfer checks canTransfer(from)
    {"source": "0xfd89de68b246eb3e21b06e9b65450ac28d222488", "file": "AuctusToken.sol", "lines": [175, 179], "has": "require(canTransfer(from));"}
    found: AuctusToken.sol lines 175-179: function internalTransfer(address from, address to, uint256 value) private { require(canTransfer(from)); balances[from] 
- [ok] tok-transfer-reverts: a token transfer from this contract reverts at the block
    {"call": "0xfd89de68b246eb3e21b06e9b65450ac28d222488", "from": "0x936cf3e904b83b1d939c41475dc5f7c470419a3e", "data": "0xa9059cbb000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] forced-reverts: the owner-only payout that skips the signature also reverts at the block
    {"call": "0x936cf3e904b83b1d939c41475dc5f7c470419a3e", "from": "0xee039c73f00a153963d6ac9a32657fe8922c0632", "data": "0xd5364231000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] forced-override-ok: with the token's sale-finished flag set, forcedRedeem succeeds, so that flag is the only blocker
    {"call": "0x936cf3e904b83b1d939c41475dc5f7c470419a3e", "from": "0xee039c73f00a153963d6ac9a32657fe8922c0632", "data": "0xd5364231000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001", "override": {"0xfd89de68b246eb3e21b06e9b65450ac28d222488": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000006": "0x0000000000000000000000012ce4fab9f313f1df0978869c5d302768f1bb471d"}}}, "is": "0x"}
    found: 0x
- [ok] set-finished-src: only the token's sale contract can set the finished flag
    {"source": "0xfd89de68b246eb3e21b06e9b65450ac28d222488", "file": "AuctusToken.sol", "lines": [162, 165], "has": "require(msg.sender == tokenSaleContract);"}
    found: AuctusToken.sol lines 162-165: function setTokenSaleFinished() public { require(msg.sender == tokenSaleContract); tokenSaleIsFinished = true; }
- [ok] set-finished-other-reverts: any other caller cannot set the finished flag
    {"call": "0xfd89de68b246eb3e21b06e9b65450ac28d222488", "from": "0x000000000000000000000000000000000000dead", "data": "0xe6197f41", "reverts": true}
    found: reverted (eth_call: {'message': 'execution reverted', 'data': '0x', 'code': 3})
- [ok] set-finished-sale-ok: the token accepts the setter call from the sale contract
    {"call": "0xfd89de68b246eb3e21b06e9b65450ac28d222488", "from": "0x29f01443384c39381040d6b10bba6631868c760a", "data": "0xe6197f41", "is": "0x"}
    found: 0x
- [ok] set-token-sale-src: the token's sale contract address can be set only once and is already set
    {"source": "0xfd89de68b246eb3e21b06e9b65450ac28d222488", "file": "AuctusToken.sol", "lines": [151, 160], "has": "require(tokenSaleContract == address(0));"}
    found: AuctusToken.sol lines 151-160: function setTokenSale(address tokenSale, address preSaleDistribution, uint256 maximumSupply) onlyOwner public { require(
- [ok] finish-src: the sale contract calls setTokenSaleFinished only in finish()
    {"source": "0x29f01443384c39381040d6b10bba6631868c760a", "file": "AuctusTokenSale.sol", "lines": [156, 174], "has": "token.setTokenSaleFinished();"}
    found: AuctusTokenSale.sol lines 156-174: function finish() onlyOwner saleCompletedSuccessfully public { //40% of the ethers are unvested uint256 freeEthers = add
- [ok] sale-success-src: finish() requires weiRaised >= softCap and the sale ended or no tokens remain
    {"source": "0x29f01443384c39381040d6b10bba6631868c760a", "file": "AuctusTokenSale.sol", "lines": [87, 90], "has": "require(weiRaised >= softCap && (now > endTime || remainingTokens == 0));"}
    found: AuctusTokenSale.sol lines 87-90: modifier saleCompletedSuccessfully() { require(weiRaised >= softCap && (now > endTime || remainingTokens == 0)); _; }
- [ok] wei-raised: no ETH was raised
    {"call": "0x29f01443384c39381040d6b10bba6631868c760a", "fn": "weiRaised()(uint256)", "is": 0}
    found: 0
- [ok] soft-cap: the soft cap is 2,000 ETH
    {"call": "0x29f01443384c39381040d6b10bba6631868c760a", "fn": "softCap()(uint256)", "is": 2000000000000000000000}
    found: 2000000000000000000000
- [ok] end-time: the sale end time
    {"call": "0x29f01443384c39381040d6b10bba6631868c760a", "fn": "endTime()(uint256)", "is": 1522504800}
    found: 1522504800
- [ok] start-time: the sale start time
    {"call": "0x29f01443384c39381040d6b10bba6631868c760a", "fn": "startTime()(uint256)", "is": 1522159200}
    found: 1522159200
- [ok] remaining: tokens remain, so the sale did not sell out
    {"call": "0x29f01443384c39381040d6b10bba6631868c760a", "fn": "remainingTokens()(uint256)", "is": 48692692442992670031710000}
    found: 48692692442992670031710000
- [ok] halted: the sale is halted
    {"call": "0x29f01443384c39381040d6b10bba6631868c760a", "fn": "tokenSaleHalted()(bool)", "is": true}
    found: True
- [ok] was-set: the sale was set up
    {"call": "0x29f01443384c39381040d6b10bba6631868c760a", "fn": "saleWasSet()(bool)", "is": true}
    found: True
- [ok] sale-owner: the sale owner
    {"call": "0x29f01443384c39381040d6b10bba6631868c760a", "fn": "owner()(address)", "is": "0xd1b10607921c78d9a00529294c4b99f1bd250e1c"}
    found: 0xd1b10607921c78d9a00529294c4b99f1bd250e1c
- [ok] open-sale-src: the payable fallback that raises weiRaised is allowed only during the sale window
    {"source": "0x29f01443384c39381040d6b10bba6631868c760a", "file": "AuctusTokenSale.sol", "lines": [82, 85], "has": "require(saleWasSet && !tokenSaleHalted && now >= startTime && now <= endTime && remainingTokens > 0);"}
    found: AuctusTokenSale.sol lines 82-85: modifier openSale() { require(saleWasSet && !tokenSaleHalted && now >= startTime && now <= endTime && remainingTokens > 
- [ok] set-end-src: endTime can be changed only before the end time
    {"source": "0x29f01443384c39381040d6b10bba6631868c760a", "file": "AuctusTokenSale.sol", "lines": [111, 114], "has": "require(now < endTime);"}
    found: AuctusTokenSale.sol lines 111-114: function setEndSaleTime(uint256 endSaleTime) onlyOwner public { require(now < endTime); endTime = endSaleTime; }
- [ok] set-soft-src: the soft cap can be changed only before the start time
    {"source": "0x29f01443384c39381040d6b10bba6631868c760a", "file": "AuctusTokenSale.sol", "lines": [106, 109], "has": "require(now < startTime);"}
    found: AuctusTokenSale.sol lines 106-109: function setSoftCap(uint256 minimumCap) onlyOwner public { require(now < startTime); softCap = minimumCap; }
- [ok] finish-reverts: finish() reverts at the block
    {"call": "0x29f01443384c39381040d6b10bba6631868c760a", "from": "0xd1b10607921c78d9a00529294c4b99f1bd250e1c", "data": "0xd56b2889", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] set-end-reverts: the sale owner cannot extend endTime at the block
    {"call": "0x29f01443384c39381040d6b10bba6631868c760a", "from": "0xd1b10607921c78d9a00529294c4b99f1bd250e1c", "data": "0x6f68fffd00000000000000000000000000000000000000000000000000000002540be3ff", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] set-soft-reverts: the sale owner cannot lower the soft cap at the block
    {"call": "0x29f01443384c39381040d6b10bba6631868c760a", "from": "0xd1b10607921c78d9a00529294c4b99f1bd250e1c", "data": "0xd5cf5c720000000000000000000000000000000000000000000000000000000000000001", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] fallback-reverts: the payable fallback is closed at the block
    {"call": "0x29f01443384c39381040d6b10bba6631868c760a", "data": "0x", "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] fallback-halt-off-reverts: the payable fallback still reverts with the sale halt cleared, because the sale window has ended
    {"call": "0x29f01443384c39381040d6b10bba6631868c760a", "data": "0x", "override": {"0x29f01443384c39381040d6b10bba6631868c760a": {"stateDiff": {"0x000000000000000000000000000000000000000000000000000000000000000a": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] eth-bal: the contract holds no ETH
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x936cf3e904b83b1d939c41475dc5f7c470419a3e"], "is": 0}
    found: 0
- [ok] auc-bal: the contract holds 2,120,000 AUC
    {"call": "0xfd89de68b246eb3e21b06e9b65450ac28d222488", "fn": "balanceOf(address)(uint256)", "args": ["0x936cf3e904b83b1d939c41475dc5f7c470419a3e"], "is": 2120000000000000000000000}
    found: 2120000000000000000000000
- [ok] escrowed: its recorded escrow is 2,120,000 AUC
    {"call": "0x936cf3e904b83b1d939c41475dc5f7c470419a3e", "fn": "escrowedTokens()(uint256)", "is": 2120000000000000000000000}
    found: 2120000000000000000000000
- [ok] tok-symbol: the token symbol is AUC
    {"call": "0xfd89de68b246eb3e21b06e9b65450ac28d222488", "fn": "symbol()(string)", "is": "AUC"}
    found: AUC
- [ok] tok-decimals: the token has 18 decimals
    {"call": "0xfd89de68b246eb3e21b06e9b65450ac28d222488", "fn": "decimals()(uint8)", "is": 18}
    found: 18
- [ok] impl-slot: the EIP-1967 implementation slot is empty, so the contract is not a proxy
    {"storage": "0x936cf3e904b83b1d939c41475dc5f7c470419a3e", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] tok-impl-slot: the token's EIP-1967 implementation slot is empty, so the token is not a proxy
    {"storage": "0xfd89de68b246eb3e21b06e9b65450ac28d222488", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
