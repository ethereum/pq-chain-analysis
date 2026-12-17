# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
MetaTransactionRelayer signed approve stops for accounts with real code

Contract: MetaTransactionRelayer 0x66fbe05e631400340e76d5246823c112052d761c
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x66fbe05e631400340e76d5246823c112052d761c#code)

Why this severity: Signers whose accounts take real code lose the signed relay; calling approve directly still works, nothing is locked.

What happens: It runs a signed approve request: it recovers the signer with ECDSA, requires the result to equal the named user, and calls approve on the named token as itself. A signer whose account takes real code loses the signed path; direct approve on the token remains, and an EIP-7702 delegation keeps it.

What the team can do: Tell signers that executeMetaApprove fails once their account takes real code; approve directly on the token still works.

Evidence:
- [executeMetaApprove](https://etherscan.io/address/0x66fbe05e631400340e76d5246823c112052d761c#code) recovers the signer with ECDSA and requires the result to equal the user named in the request.
- The [token approve](https://etherscan.io/address/0x66fbe05e631400340e76d5246823c112052d761c#code) is called by the relayer on the named token; the token's own approve takes no signature.
- The [contract](https://etherscan.io/address/0x66fbe05e631400340e76d5246823c112052d761c) is not a proxy and has no upgrade function; its transaction count is 1, its deployment.

# Sentences of What happens

- what-1: It runs a signed approve request: it recovers the signer with ECDSA, requires the result to equal the named user, and calls approve on the named token as itself.  (checks: execute-selector, recover-source, ecrecover-bytecode, signer-check, hash-fields, nonce-check, deadline-check, approve-call, wrong-sig-reverts, valid-sig-passes)
- what-2: A signer whose account takes real code loses the signed path; direct approve on the token remains, and an EIP-7702 delegation keeps it.  (checks: recover-source, ecrecover-bytecode, signer-check, approve-interface, direct-approve, no-1271, no-1271-legacy, execute-selector)

# Other parts and their checks

- evidence-1: checks execute-selector, recover-source, signer-check, hash-fields, wrong-sig-reverts, valid-sig-passes
- evidence-2: checks approve-call, approve-interface, direct-approve
- evidence-3: checks code, no-proxy, no-upgrade, nonce
- justification: checks recover-source, signer-check, ecrecover-bytecode, approve-interface, direct-approve, no-1271, no-1271-legacy
- action: checks recover-source, signer-check, approve-interface, direct-approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] code: this address holds the 3,341-byte MetaTransactionRelayer code
    {"code": "0x66fbe05e631400340e76d5246823c112052d761c", "is": "contract", "bytes": 3341}
    found: contract, 3,341 bytes
- [ok] execute-selector: the deployed code dispatches executeMetaApprove
    {"selector": "0x66fbe05e631400340e76d5246823c112052d761c", "fn": "executeMetaApprove((address,address,address,uint256,uint256,uint256),bytes)"}
    found: 0xbdaaeb3f present
- [ok] recover-source: recover calls the ecrecover precompile with the request hash, v, r and s
    {"source": "0x66fbe05e631400340e76d5246823c112052d761c", "file": "MetaTransactionRelayer.sol", "line": 76, "has": "return ecrecover(hash, v, r, s);"}
    found: MetaTransactionRelayer.sol lines 76-76: return ecrecover(hash, v, r, s);
- [ok] ecrecover-bytecode: the ecrecover call zeroes its 32-byte answer word and forwards all remaining gas (GAS STATICCALL)
    {"bytecode": "0x66fbe05e631400340e76d5246823c112052d761c", "has": "6040515f81526020016040526040516105b19493929190610c94565b6020604051602081039080840390855afa"}
    found: present in 3,341 bytes
- [ok] signer-check: executeMetaApprove reverts unless the recovered address equals the user named in the request
    {"source": "0x66fbe05e631400340e76d5246823c112052d761c", "file": "MetaTransactionRelayer.sol", "line": 33, "has": "require(signer == req.user, \"Invalid signature\");"}
    found: MetaTransactionRelayer.sol lines 33-33: require(signer == req.user, "Invalid signature");
- [ok] hash-fields: the signed digest covers the user, token, spender, amount, nonce and deadline
    {"source": "0x66fbe05e631400340e76d5246823c112052d761c", "file": "MetaTransactionRelayer.sol", "lines": [46, 59], "has": "req.user, req.token, req.spender, req.amount, req.nonce, req.deadline"}
    found: MetaTransactionRelayer.sol lines 46-59: function getTypedDataHash(ApproveRequest calldata req) public pure returns (bytes32) { return keccak256(abi.encodePacked
- [ok] nonce-check: the request nonce must match the user's stored nonce
    {"source": "0x66fbe05e631400340e76d5246823c112052d761c", "file": "MetaTransactionRelayer.sol", "line": 28, "has": "require(req.nonce == nonces[req.user], \"Invalid nonce\");"}
    found: MetaTransactionRelayer.sol lines 28-28: require(req.nonce == nonces[req.user], "Invalid nonce");
- [ok] deadline-check: an expired request is rejected
    {"source": "0x66fbe05e631400340e76d5246823c112052d761c", "file": "MetaTransactionRelayer.sol", "line": 27, "has": "require(block.timestamp <= req.deadline, \"MetaTx expired\");"}
    found: MetaTransactionRelayer.sol lines 27-27: require(block.timestamp <= req.deadline, "MetaTx expired");
- [ok] approve-call: the contract calls approve on the named token for the requested spender and amount
    {"source": "0x66fbe05e631400340e76d5246823c112052d761c", "file": "MetaTransactionRelayer.sol", "line": 39, "has": "bool success = IERC20(req.token).approve(req.spender, req.amount);"}
    found: MetaTransactionRelayer.sol lines 39-39: bool success = IERC20(req.token).approve(req.spender, req.amount);
- [ok] approve-interface: the token interface's approve takes only a spender and an amount, with no signature
    {"source": "0x66fbe05e631400340e76d5246823c112052d761c", "file": "MetaTransactionRelayer.sol", "line": 5, "has": "function approve(address spender, uint256 amount) external returns (bool);"}
    found: MetaTransactionRelayer.sol lines 5-5: function approve(address spender, uint256 amount) external returns (bool);
- [ok] direct-approve: WETH's approve succeeds from an ordinary caller with no signature at the block
    {"call": "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "fn": "approve(address,uint256)(bool)", "args": ["0x2222222222222222222222222222222222222222", "1"], "from": "0x3333333333333333333333333333333333333333", "is": true}
    found: True
- [ok] wrong-sig-reverts: a request with an invalid ECDSA signature reverts Invalid signature at the block
    {"call": "0x66fbe05e631400340e76d5246823c112052d761c", "fn": "executeMetaApprove((address,address,address,uint256,uint256,uint256),bytes)()", "args": [["0x1111111111111111111111111111111111111111", "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "0x2222222222222222222222222222222222222222", "0", "0", "4294967295"], "0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b"], "from": "0x3333333333333333333333333333333333333333", "reverts_with": "Invalid signature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Invalid signature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000)
- [ok] valid-sig-passes: a valid ECDSA signature passes the signature check at the block
    {"call": "0x66fbe05e631400340e76d5246823c112052d761c", "fn": "executeMetaApprove((address,address,address,uint256,uint256,uint256),bytes)()", "args": [["0x7e5f4552091a69125d5dfcb7b8c2659029395bdf", "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2", "0x2222222222222222222222222222222222222222", "0", "0", "4294967295"], "0x04ed3be138a871938826f0ca4a7eec49d8d3e62e7e3fbd3235821187bcac4f8e775b8e99201c0ed2edf5ceb76a6bbcf8b2fac59583b7dbc0523318badf4124531b"], "from": "0x3333333333333333333333333333333333333333", "is": "0x"}
    found: 
- [ok] no-1271: the code has no ERC-1271 single-hash signature check
    {"selector": "0x66fbe05e631400340e76d5246823c112052d761c", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the code has no legacy ERC-1271 signature check
    {"selector": "0x66fbe05e631400340e76d5246823c112052d761c", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] no-proxy: the EIP-1967 implementation slot is empty, so the address is not a proxy
    {"storage": "0x66fbe05e631400340e76d5246823c112052d761c", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the code has no upgrade function
    {"selector": "0x66fbe05e631400340e76d5246823c112052d761c", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] nonce: its transaction count is 1, its deployment
    {"nonce": "0x66fbe05e631400340e76d5246823c112052d761c", "is": 1}
    found: 1
