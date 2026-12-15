# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Sasuke's owner loses its signed trading switch if its account takes real code

Contract: Sasuke 0x17224454b3d3ab5f64184415aa469ba591d24c86
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x17224454b3d3ab5f64184415aa469ba591d24c86#code)

Why this severity: The owner loses only the signed way, by moving its account to real code; the direct enableTrading call still works.

What happens: The owner enables trading by calling enableTrading, or anyone can enable it with the owner's ECDSA signature of a fixed message. Trading is still off and the owner holds the whole supply. An owner account with real code loses the signed way; an EIP-7702 delegation keeps working.

What the team can do: Enable trading with a direct enableTrading call from the owner's account if it takes real code; its signed message stops counting.

Evidence:
- [enableTradingWithPermit](https://etherscan.io/address/0x17224454b3d3ab5f64184415aa469ba591d24c86#code) recovers the signer with ECDSA and requires it to equal the owner.
- [enableTrading](https://etherscan.io/address/0x17224454b3d3ab5f64184415aa469ba591d24c86#code) sets the same two flags when the owner calls it directly, without a signature.

# Sentences of What happens

- what-1: The owner enables trading by calling enableTrading, or anyone can enable it with the owner's ECDSA signature of a fixed message.  (checks: permit-fn, recover, permit-sets, enable-direct, owner)
- what-2: Trading is still off and the owner holds the whole supply.  (checks: trading-off, owner-balance, supply)
- what-3: An owner account with real code loses the signed way; an EIP-7702 delegation keeps working.  (checks: recover, no-1271, no-1271-legacy)

# Other parts and their checks

- evidence-1: checks permit-fn, recover
- evidence-2: checks enable-direct, permit-sets
- justification: checks recover, enable-direct
- action: checks recover, enable-direct, owner, owner-eoa, owner-live
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit-fn: enableTradingWithPermit is external and takes an ECDSA signature, with no check on the caller
    {"source": "0x17224454b3d3ab5f64184415aa469ba591d24c86", "file": "Sasuke.sol", "line": 645, "has": "function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {"}
    found: Sasuke.sol lines 645-645: function enableTradingWithPermit(uint8 v, bytes32 r, bytes32 s) external {
- [ok] recover: the signature is recovered with ecrecover and must come from the owner
    {"source": "0x17224454b3d3ab5f64184415aa469ba591d24c86", "file": "Sasuke.sol", "lines": [672, 673], "has": "require(sender == owner(), \"Invalid signature\");"}
    found: Sasuke.sol lines 672-673: address sender = ecrecover(digest, v, r, s); require(sender == owner(), "Invalid signature");
- [ok] permit-sets: the signed path enables trading
    {"source": "0x17224454b3d3ab5f64184415aa469ba591d24c86", "file": "Sasuke.sol", "lines": [675, 676], "has": "TradingisActive = true;"}
    found: Sasuke.sol lines 675-676: TradingisActive = true; swapEnabled = true;
- [ok] enable-direct: enableTrading lets the owner set the same flags directly, without a signature
    {"source": "0x17224454b3d3ab5f64184415aa469ba591d24c86", "file": "Sasuke.sol", "lines": [640, 643], "has": "function enableTrading() external onlyOwner {"}
    found: Sasuke.sol lines 640-643: function enableTrading() external onlyOwner { TradingisActive = true; swapEnabled = true; }
- [ok] trading-off: trading has not been enabled at the block
    {"call": "0x17224454b3d3ab5f64184415aa469ba591d24c86", "fn": "TradingisActive()(bool)", "is": false}
    found: False
- [ok] owner: the owner whose signature is checked
    {"call": "0x17224454b3d3ab5f64184415aa469ba591d24c86", "fn": "owner()(address)", "is": "0xfef83de96bb0ae14d6f25bf05d11536207fb2904"}
    found: 0xfef83de96bb0ae14d6f25bf05d11536207fb2904
- [ok] owner-eoa: the owner's account has no code at the block
    {"code": "0xfef83de96bb0ae14d6f25bf05d11536207fb2904", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-live: the owner's key has sent transactions
    {"nonce": "0xfef83de96bb0ae14d6f25bf05d11536207fb2904", "min": 61}
    found: 61
- [ok] owner-balance: the owner holds all the tokens
    {"call": "0x17224454b3d3ab5f64184415aa469ba591d24c86", "fn": "balanceOf(address)(uint256)", "args": ["0xfef83de96bb0ae14d6f25bf05d11536207fb2904"], "is": "1000000000000000000000000000"}
    found: 1000000000000000000000000000
- [ok] supply: the supply is 1,000,000,000 tokens
    {"call": "0x17224454b3d3ab5f64184415aa469ba591d24c86", "fn": "totalSupply()(uint256)", "is": "1000000000000000000000000000"}
    found: 1000000000000000000000000000
- [ok] no-1271: the code never asks a signer contract through ERC-1271
    {"selector": "0x17224454b3d3ab5f64184415aa469ba591d24c86", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: nor through the legacy ERC-1271 interface
    {"selector": "0x17224454b3d3ab5f64184415aa469ba591d24c86", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] pair: the token's Uniswap pair
    {"call": "0x17224454b3d3ab5f64184415aa469ba591d24c86", "fn": "uniswapV2Pair()(address)", "is": "0x281a6356bf48da581e0c407914de52ea81a47e20"}
    found: 0x281a6356bf48da581e0c407914de52ea81a47e20
- [ok] pair-empty: the pair holds none of the token
    {"call": "0x17224454b3d3ab5f64184415aa469ba591d24c86", "fn": "balanceOf(address)(uint256)", "args": ["0x281a6356bf48da581e0c407914de52ea81a47e20"], "is": "0"}
    found: 0
