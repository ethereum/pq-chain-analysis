# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Bridge validators must be replaced before their accounts move to real code

Contract: NativeBridge 0x0e4298bd81dd9d1779adb40fa140a987f645a5b2
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0e4298bd81dd9d1779adb40fa140a987f645a5b2#code)

Why this severity: Breaks only if a validator moves its account to real code; the owner can replace that validator first.

What happens: This bridge pays out ETH when 2 of its 3 validators each submit their own ECDSA signature of the transfer. A validator whose account moves to real code no longer counts; an EIP-7702 delegation keeps working. At the block it holds no ETH and 0.008 USDC, and it is not paused.

What the team can do: Replace a validator's key with removeValidator and addValidator before that validator's account moves to real code.

Evidence:
- [unLockTokenVL](https://etherscan.io/address/0x0e4298bd81dd9d1779adb40fa140a987f645a5b2#code) requires the calling validator's ECDSA signature and pays out at the threshold.
- The [owner](https://etherscan.io/address/0x2f7e48cac0e3ab2ae287847a5499beb077165d9d) can remove and add validators; the threshold is then reset to two thirds.

# Sentences of What happens

- what-1: This bridge pays out ETH when 2 of its 3 validators each submit their own ECDSA signature of the transfer.  (checks: unlock, compare, ecdsa, execute, threshold, v0, v1, v2, v3)
- what-2: A validator whose account moves to real code no longer counts; an EIP-7702 delegation keeps working.  (checks: ecdsa, compare)
- what-3: At the block it holds no ETH and 0.008 USDC, and it is not paused.  (checks: eth, usdc, paused)

# Other parts and their checks

- evidence-1: checks unlock, compare, ecdsa, execute
- evidence-2: checks add, remove, owner, recalc
- justification: checks ecdsa, compare, add, remove, owner, owner-live, c0, c1, c2
- action: checks add, remove, owner, owner-live, c0, c1, c2
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] unlock: unLockTokenVL requires a validator caller and that caller's own signature of the transfer key
    {"source": "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2", "file": "contracts/NativeBridge.sol", "lines": [328, 334], "has": "_verifySignature(payload.txKey, signature, msg.sender)"}
    found: contracts/NativeBridge.sol lines 328-334: require(_isValidator(msg.sender), "Not validator"); require(!signatures[payload.txKey][msg.sender], "Already signed"); r
- [ok] ecdsa: the signature is recovered with ecrecover
    {"source": "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2", "file": "contracts/NativeBridge.sol", "line": 437, "has": "return ecrecover(ethSignedMessageHash, v, r, s);"}
    found: contracts/NativeBridge.sol lines 437-437: return ecrecover(ethSignedMessageHash, v, r, s);
- [ok] compare: the recovered address must equal the validator; there is no other branch
    {"source": "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2", "file": "contracts/NativeBridge.sol", "line": 446, "has": "return recoverSigner(txKey, signature) == signer;"}
    found: contracts/NativeBridge.sol lines 446-446: return recoverSigner(txKey, signature) == signer;
- [ok] execute: at the threshold the stored amount of ETH is sent to the recipient
    {"source": "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2", "file": "contracts/NativeBridge.sol", "lines": [367, 386], "has": "payable(recipientAddr).call{value: data.amount}(\"\")"}
    found: contracts/NativeBridge.sol lines 367-386: if (signatureCount[payload.txKey] >= threshold) { _execute(payload.txKey); } } function _execute(bytes32 txKey) internal
- [ok] add: the owner adds a validator
    {"source": "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2", "file": "contracts/NativeBridge.sol", "lines": [198, 205], "has": "function addValidator(address validator) external onlyOwner {"}
    found: contracts/NativeBridge.sol lines 198-205: function addValidator(address validator) external onlyOwner { require(validator != address(0), "Invalid validator addres
- [ok] remove: the owner removes a validator
    {"source": "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2", "file": "contracts/NativeBridge.sol", "lines": [210, 218], "has": "function removeValidator(address validator) external onlyOwner {"}
    found: contracts/NativeBridge.sol lines 210-218: function removeValidator(address validator) external onlyOwner { require(_isValidator(validator), "Validator not found")
- [ok] recalc: adding or removing a validator resets the threshold to two thirds of the set, rounded up
    {"source": "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2", "file": "contracts/NativeBridge.sol", "line": 192, "has": "threshold = (validators.length * 2 + 2) / 3;"}
    found: contracts/NativeBridge.sol lines 192-192: threshold = (validators.length * 2 + 2) / 3;
- [ok] owner: the owner at the block
    {"call": "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2", "fn": "owner()(address)", "args": [], "is": "0x2f7e48cac0e3ab2ae287847a5499beb077165d9d"}
    found: 0x2f7e48cac0e3ab2ae287847a5499beb077165d9d
- [ok] owner-live: the owner account has sent 20 transactions: a live key
    {"nonce": "0x2f7e48cac0e3ab2ae287847a5499beb077165d9d", "min": 20}
    found: 20
- [ok] threshold: two validator signatures release a transfer
    {"call": "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2", "fn": "threshold()(uint256)", "args": [], "is": "2"}
    found: 2
- [ok] v0: the first validator is the owner
    {"call": "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2", "fn": "validators(uint256)(address)", "args": ["0"], "is": "0x2f7e48cac0e3ab2ae287847a5499beb077165d9d"}
    found: 0x2f7e48cac0e3ab2ae287847a5499beb077165d9d
- [ok] v1: the second validator
    {"call": "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2", "fn": "validators(uint256)(address)", "args": ["1"], "is": "0xbda83db19c92f5cd38095a241a3636ea58ee4b45"}
    found: 0xbda83db19c92f5cd38095a241a3636ea58ee4b45
- [ok] v2: the third validator
    {"call": "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2", "fn": "validators(uint256)(address)", "args": ["2"], "is": "0x0cf4499912cde9d833a0876653e41ff1a045ff25"}
    found: 0x0cf4499912cde9d833a0876653e41ff1a045ff25
- [ok] v3: there are exactly three validators
    {"call": "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2", "fn": "validators(uint256)(address)", "args": ["3"], "reverts": true}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x'})
- [ok] c0: the first validator has no code at the block
    {"code": "0x2f7e48cac0e3ab2ae287847a5499beb077165d9d", "is": "empty"}
    found: empty, 0 bytes
- [ok] c1: the second validator has no code at the block
    {"code": "0xbda83db19c92f5cd38095a241a3636ea58ee4b45", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: the third validator has no code at the block
    {"code": "0x0cf4499912cde9d833a0876653e41ff1a045ff25", "is": "empty"}
    found: empty, 0 bytes
- [ok] eth: the bridge holds no ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"], "is": "0"}
    found: 0
- [ok] usdc: the bridge holds 0.008 USDC
    {"call": "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48", "fn": "balanceOf(address)(uint256)", "args": ["0x0e4298bd81dd9d1779adb40fa140a987f645a5b2"], "is": "8000"}
    found: 8000
- [ok] paused: the bridge is not paused
    {"call": "0x0e4298bd81dd9d1779adb40fa140a987f645a5b2", "fn": "paused()(bool)", "args": [], "is": "false"}
    found: False
