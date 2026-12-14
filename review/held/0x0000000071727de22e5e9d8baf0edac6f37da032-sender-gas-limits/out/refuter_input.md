# The card, as a reader sees it

[LOW] Breaks when EIP-8151 goes live · candidate  (as of 2026-11-18)
A bundle sent to this entry point with 686 gas to spare reverts under EIP-8151

Contract: EntryPoint 0x0000000071727de22e5e9d8baf0edac6f37da032
Found by: eip-8151-impact · A transaction or signed operation with a tight gas limit runs out of gas once each signature check costs more.
Holds in ETH and priced tokens: $110,972, whose funds not established
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x0000000071727de22e5e9d8baf0edac6f37da032#code)

Why this severity: 686 gas of spare at its inner-call gas check, under the 3,100 a cold recovery adds; the sender can raise the limit.

What happens: The entry point reverts a bundle when 63/64 of the gas left cannot cover the call limit, paymaster post-op limit and 10,000; this one had 686 to spare. Its account validates by a cold recovery of a key with no code; EIP-8151 adds 3,100, so the bundle fails, and more gas from its sender fixes it.

What the team can do: Have the bundler that sent this bundle, 0xfA0e...6072, and other bundlers re-estimate handleOps gas limits under EIP-8151.

Evidence:
- [The bundle](https://etherscan.io/tx/0xd28c2eeec57c334227d47fe8e2371628b54eeba4ac4d1dbb81ea6fa0fc02a032) was sent with 996,442 gas, 686 above the 995,756 it needs at the entry point's inner-call gas check; 995,755 reverts AA95.
- [EntryPoint.sol](https://etherscan.io/address/0x0000000071727de22e5e9d8baf0edac6f37da032#code) requires 63/64 of the gas left to cover the signed call limit, the paymaster's post-op limit and 10,000 (lines 327-330), else reverts AA95 (line 126).
- [K1MeeValidator.sol](https://etherscan.io/address/0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4#code) recovers the account's owner key (line 169, then EcdsaHelperLib line 34); that key, 0x6bde...c650, has no code.

# Sentences of What happens

- what-1: The entry point reverts a bundle when 63/64 of the gas left cannot cover the call limit, paymaster post-op limit and 10,000; this one had 686 to spare.  (checks: check-gas, overhead, aa95, tx)
- what-2: Its account validates by a cold recovery of a key with no code; EIP-8151 adds 3,100, so the bundle fails, and more gas from its sender fixes it.  (checks: sender-log, validator, k1-owner, ecdsa, owner, owner-code, eip, forwards)

# Other parts and their checks

- evidence-1: checks tx
- evidence-2: checks check-gas, overhead, aa95
- evidence-3: checks k1-owner, ecdsa, owner, owner-code
- justification: checks tx, eip
- action: checks forwards, tx
- pattern PQ-18, severity LOW, impact liveness, evidence level executed
- facts the author states beside the tool's: {"upgradeable": "no"}

# The author's checks, as run

- [ok] tx: handleOps from 0xfA0e...6072: limit 996,442, least that passes 995,756 at the block before, 995,755 reverts AA95
    {"tx": "0xd28c2eeec57c334227d47fe8e2371628b54eeba4ac4d1dbb81ea6fa0fc02a032", "to": "0x0000000071727de22e5e9d8baf0edac6f37da032", "ok": true}
    found: block 26,343,435, to 0x0000000071727de22e5e9d8baf0edac6f37da032, succeeded
- [ok] aa95: too little gas for the inner call reverts the whole bundle with AA95
    {"source": "0x0000000071727de22e5e9d8baf0edac6f37da032", "file": "contracts/core/EntryPoint.sol", "line": 126, "has": "revert FailedOp(opIndex, \"AA95 out of gas\");"}
    found: contracts/core/EntryPoint.sol lines 126-126: revert FailedOp(opIndex, "AA95 out of gas");
- [ok] check-gas: 63/64 of the gas left must cover the signed call limit, the paymaster post-op limit and 10,000
    {"source": "0x0000000071727de22e5e9d8baf0edac6f37da032", "file": "contracts/core/EntryPoint.sol", "lines": [327, 330], "has": "gasleft() * 63 / 64 < callGasLimit + mUserOp.paymasterPostOpGasLimit + INNER_GAS_OVERHEAD"}
    found: contracts/core/EntryPoint.sol lines 327-330: gasleft() * 63 / 64 < callGasLimit + mUserOp.paymasterPostOpGasLimit + INNER_GAS_OVERHEAD
- [ok] overhead: the constant added to the signed limits in that check is 10,000 gas
    {"source": "0x0000000071727de22e5e9d8baf0edac6f37da032", "file": "contracts/core/EntryPoint.sol", "line": 39, "has": "uint256 private constant INNER_GAS_OVERHEAD = 10000;"}
    found: contracts/core/EntryPoint.sol lines 39-39: uint256 private constant INNER_GAS_OVERHEAD = 10000;
- [ok] forwards: the inner call gets all the gas left, so only the sender's limit decides
    {"source": "0x0000000071727de22e5e9d8baf0edac6f37da032", "file": "contracts/core/EntryPoint.sol", "line": 109, "has": "success := call(gas(), address(), 0, add(innerCall, 0x20), mload(innerCall), 0, 32)"}
    found: contracts/core/EntryPoint.sol lines 109-109: success := call(gas(), address(), 0, add(innerCall, 0x20), mload(innerCall), 0, 32)
- [ok] nexus: the account validates the operation through a validator module it looks up
    {"source": "0x54f220e4f0deab58be26153df5a674668b9d7fb2", "file": "contracts/nexus/Nexus.sol", "lines": [138, 140], "has": "validator = _handleValidator(op.nonce.getValidator());"}
    found: contracts/nexus/Nexus.sol lines 138-140: validator = _handleValidator(op.nonce.getValidator()); (userOpHash, userOp.signature) = _withPreValidationHook(userOpHas
- [ok] sender-log: the event of this bundle's operation, from the account that validates with that recovery
    {"logs": "0x0000000071727de22e5e9d8baf0edac6f37da032", "topic": "0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f", "topics": ["0x90c4853b03488c2b1aeda8e254c4afce2b32bb309e3d3a2c86acb4842eaf7cac", "0x00000000000000000000000086f8c5821f6c61b2296bba9cd2526415a385bc13"], "from": 26343435, "to": 26343435, "count": 1}
    found: 1 logs in blocks 26,343,435 to 26,343,435, the last in block 26,343,435
- [ok] validator: the account's default validator is the K1MeeValidator module
    {"call": "0x86f8c5821f6c61b2296bba9cd2526415a385bc13", "fn": "getDefaultValidator()(address)", "is": "0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4"}
    found: 0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4
- [ok] k1-owner: the validator recovers the account's owner key from the signature
    {"source": "0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4", "file": "contracts/validators/stx-validator/K1MeeValidator.sol", "line": 169, "has": "address owner = getOwner(userOp.sender);"}
    found: contracts/validators/stx-validator/K1MeeValidator.sol lines 169-169: address owner = getOwner(userOp.sender);
- [ok] ecdsa: the validation is one ecrecover of the hash, compared with the owner
    {"source": "0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4", "file": "contracts/lib/util/EcdsaHelperLib.sol", "line": 34, "has": "if (hash.tryRecover(signature) == expectedSigner) return true;"}
    found: contracts/lib/util/EcdsaHelperLib.sol lines 34-34: if (hash.tryRecover(signature) == expectedSigner) return true;
- [ok] owner: the key the account's validation recovers
    {"call": "0x1cdae7dcc3f32551865efe3d77ac2b88ee2905b4", "fn": "getOwner(address)(address)", "args": ["0x86f8c5821f6c61b2296bba9cd2526415a385bc13"], "is": "0x6bde484220396d170b814f0348fa04e38771c650"}
    found: 0x6bde484220396d170b814f0348fa04e38771c650
- [ok] owner-code: the recovered key's account has no code, so the recovery still returns it
    {"code": "0x6bde484220396d170b814f0348fa04e38771c650", "is": "empty", "at": 26343435}
    found: empty, 0 bytes
- [skip] eip: a cold recovery costs 3,100 more under EIP-8151, a warm one 200
    {"ref": "https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md"}
    found: a written record, not re-run
- [ok] no-upgrade: the entry point's implementation slot is empty, so it is not a proxy
    {"storage": "0x0000000071727de22e5e9d8baf0edac6f37da032", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
