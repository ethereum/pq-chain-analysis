# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bettensor's owner loses its signed trading switch if it moves to real code

Contract: Bettensor 0x38adc7ced500391e10e55180090173977c0481d1
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x38adc7ced500391e10e55180090173977c0481d1#code)

Why this severity: Nothing is locked: the owner keeps direct calls that do the same; only the signed shortcut stops.

What happens: Bettensor's owner turns trading and swaps on by a direct call, or by an ECDSA signature anyone can submit. If the owner's account takes real code, the signed call fails; the direct calls still work, and an EIP-7702 delegation still signs. Trading and swaps are already on.

What the team can do: Use enableTrading or updateSwapEnabled from the owner account, not the signed call, once that account has real code.

Evidence:
- [enableTradingWithPermit](https://etherscan.io/address/0x38adc7ced500391e10e55180090173977c0481d1#code) recovers the signer with ecrecover and requires it to be the owner.
- [enableTrading and updateSwapEnabled](https://etherscan.io/address/0x38adc7ced500391e10e55180090173977c0481d1#code) let the owner set the same flags by a direct call.

# Sentences of What happens

- what-1: Bettensor's owner turns trading and swaps on by a direct call, or by an ECDSA signature anyone can submit.  (checks: permit, guard, direct)
- what-2: If the owner's account takes real code, the signed call fails; the direct calls still work, and an EIP-7702 delegation still signs.  (checks: guard, direct, swapset)
- what-3: Trading and swaps are already on.  (checks: trading, swap)

# Other parts and their checks

- evidence-1: checks permit, guard
- evidence-2: checks direct, swapset
- justification: checks permit, guard, direct, swapset
- action: checks direct, swapset, owner
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit: the signed call recovers the signer with ecrecover
    {"source": "0x38adc7ced500391e10e55180090173977c0481d1", "file": "Bettensor.sol", "line": 677, "has": "address sender = ecrecover(digest, v, r, s);"}
    found: Bettensor.sol lines 677-677: address sender = ecrecover(digest, v, r, s);
- [ok] guard: the recovered address must be the owner, and the call then sets tradingActive and swapEnabled
    {"source": "0x38adc7ced500391e10e55180090173977c0481d1", "file": "Bettensor.sol", "lines": [678, 681], "has": "require(sender == owner(), \"Invalid signature\");"}
    found: Bettensor.sol lines 678-681: require(sender == owner(), "Invalid signature"); tradingActive = true; swapEnabled = true;
- [ok] direct: the owner sets the same two flags by a direct call
    {"source": "0x38adc7ced500391e10e55180090173977c0481d1", "file": "Bettensor.sol", "lines": [645, 648], "has": "function enableTrading() external onlyOwner {"}
    found: Bettensor.sol lines 645-648: function enableTrading() external onlyOwner { tradingActive = true; swapEnabled = true; }
- [ok] swapset: the owner sets swapEnabled directly
    {"source": "0x38adc7ced500391e10e55180090173977c0481d1", "file": "Bettensor.sol", "lines": [738, 740], "has": "function updateSwapEnabled(bool enabled) external onlyOwner {"}
    found: Bettensor.sol lines 738-740: function updateSwapEnabled(bool enabled) external onlyOwner { swapEnabled = enabled; }
- [ok] owner: the owner at the block
    {"call": "0x38adc7ced500391e10e55180090173977c0481d1", "fn": "owner()(address)", "args": [], "is": "0xa3e9ff68fa4991c37d49b3dbf3dc71bd8df806f5"}
    found: 0xa3e9ff68fa4991c37d49b3dbf3dc71bd8df806f5
- [ok] ownercode: the owner account has no code at the block
    {"code": "0xa3e9ff68fa4991c37d49b3dbf3dc71bd8df806f5", "is": "empty"}
    found: empty, 0 bytes
- [ok] trading: trading is on at the block
    {"call": "0x38adc7ced500391e10e55180090173977c0481d1", "fn": "tradingActive()(bool)", "args": [], "is": true}
    found: True
- [ok] swap: swaps are on at the block
    {"call": "0x38adc7ced500391e10e55180090173977c0481d1", "fn": "swapEnabled()(bool)", "args": [], "is": true}
    found: True
