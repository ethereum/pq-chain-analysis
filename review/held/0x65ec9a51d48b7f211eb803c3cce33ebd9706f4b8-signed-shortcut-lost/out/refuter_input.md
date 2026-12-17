# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
WTAO permit stops working for holders whose accounts take real code

Contract: WTAO 0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8#code)

Why this severity: A way of signing is lost for holders whose accounts take real code; approve by direct call remains, nothing is locked.

What happens: A holder sets an allowance by signed permit or by calling approve. Permit recovers the holder with ecrecover and requires it to equal the owner; an account with real code loses permit while approve still works; an EIP-7702 delegation keeps it. At the block supply is 0 and the token is not paused.

What the team can do: Tell holders that permit fails once their account takes real code; approve by direct call still works.

Evidence:
- [permit](https://etherscan.io/address/0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8#code) recovers the holder with ECDSA and requires the result to equal the owner argument.
- [approve](https://etherscan.io/address/0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8#code) sets the caller's allowance with no signature.
- At the block [totalSupply](https://etherscan.io/address/0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8#readContract) reads 0 and the token is not paused.

# Sentences of What happens

- what-1: A holder sets an allowance by signed permit or by calling approve.  (checks: permit, approve, permit-code, approve-code)
- what-2: Permit recovers the holder with ecrecover and requires it to equal the owner; an account with real code loses permit while approve still works; an EIP-7702 delegation keeps it.  (checks: permit, signercheck, ecrecover, approve, no-1271, no-1271-legacy)
- what-3: At the block supply is 0 and the token is not paused.  (checks: supply, paused)

# Other parts and their checks

- evidence-1: checks permit, signercheck, ecrecover
- evidence-2: checks approve
- evidence-3: checks supply, paused
- justification: checks permit, signercheck, ecrecover, approve
- action: checks permit, signercheck, approve
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] permit: permit recovers the signer of the EIP-712 permit with ECDSA
    {"source": "0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8", "file": "ERC20Permit.sol", "line": 61, "has": "address signer = ECDSA.recover(hash, v, r, s);"}
    found: https://raw.githubusercontent.com/OpenZeppelin/openzeppelin-contracts/v5.0.2/contracts/token/ERC20/extensions/ERC20Permit.sol lines 61-61: address signer = ECDSA.recover(hash, v, r, s);
- [ok] signercheck: permit reverts unless the recovered address is the owner named in the call
    {"source": "0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8", "file": "ERC20Permit.sol", "lines": [62, 64], "has": "if (signer != owner) {"}
    found: https://raw.githubusercontent.com/OpenZeppelin/openzeppelin-contracts/v5.0.2/contracts/token/ERC20/extensions/ERC20Permit.sol lines 62-64: if (signer != owner) { revert ERC2612InvalidSigner(signer, owner); }
- [ok] ecrecover: the recover helper calls the ecrecover precompile
    {"source": "0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8", "file": "ECDSA.sol", "line": 142, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: https://raw.githubusercontent.com/OpenZeppelin/openzeppelin-contracts/v5.0.2/contracts/utils/cryptography/ECDSA.sol lines 142-142: address signer = ecrecover(hash, v, r, s);
- [ok] approve: approve sets the caller's own allowance with no signature
    {"source": "0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8", "file": "ERC20.sol", "lines": [132, 136], "has": "address owner = _msgSender();"}
    found: https://raw.githubusercontent.com/OpenZeppelin/openzeppelin-contracts/v5.0.2/contracts/token/ERC20/ERC20.sol lines 132-136: function approve(address spender, uint256 value) public virtual returns (bool) { address owner = _msgSender(); _approve(
- [ok] supply: the token's supply is 0 at the block
    {"call": "0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8", "fn": "totalSupply()(uint256)", "is": 0}
    found: 0
- [ok] paused: the token is not paused at the block
    {"call": "0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] no-1271: the code has no ERC-1271 single-hash signature check
    {"selector": "0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8", "fn": "isValidSignature(bytes32,bytes)", "absent": true}
    found: 0x1626ba7e absent
- [ok] no-1271-legacy: the code has no legacy ERC-1271 signature check
    {"selector": "0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8", "fn": "isValidSignature(bytes,bytes)", "absent": true}
    found: 0x20c13b0b absent
- [ok] permit-code: the deployed code dispatches permit
    {"selector": "0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8", "fn": "permit(address,address,uint256,uint256,uint8,bytes32,bytes32)"}
    found: 0xd505accf present
- [ok] approve-code: the deployed code dispatches approve
    {"selector": "0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8", "fn": "approve(address,uint256)"}
    found: 0x095ea7b3 present
- [ok] gas: the ecrecover call is made with GAS, forwarding all remaining gas
    {"bytecode": "0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8", "has": "6020604051602081039080840390855afa"}
    found: present in 10,151 bytes
- [ok] no-proxy: the EIP-1967 implementation slot is empty, so the address is not a proxy
    {"storage": "0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] no-upgrade: the code has no upgrade function
    {"selector": "0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8", "fn": "upgradeTo(address)", "absent": true}
    found: 0x3659cfe6 absent
- [ok] roles: the deployment emitted three role grants, all naming the deployer account
    {"logs": "0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8", "topic": "0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d", "from": 23234815, "to": 23234815, "count": 3, "has": "e97a3d193eaef7cc95756515950f4f7dd4115bb9"}
    found: 3 logs in blocks 23,234,815 to 23,234,815, the last in block 23,234,815
- [ok] minter: the account named in the deployment's grants holds the minter role at the block
    {"call": "0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6", "0xe97a3d193eaef7cc95756515950f4f7dd4115bb9"], "is": true}
    found: True
- [ok] minter-code: the minter account holds no code at the block
    {"code": "0xe97a3d193eaef7cc95756515950f4f7dd4115bb9", "is": "empty"}
    found: empty, 0 bytes
- [ok] minter-nonce: the minter account has sent three transactions by the block
    {"nonce": "0xe97a3d193eaef7cc95756515950f4f7dd4115bb9", "is": 3}
    found: 3
