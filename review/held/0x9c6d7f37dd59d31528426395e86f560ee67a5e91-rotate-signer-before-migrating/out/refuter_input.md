# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Prelaunch must rotate its claim signer before that account takes real code

Contract: Prelaunch 0x9c6d7f37dd59d31528426395e86f560ee67a5e91
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9c6d7f37dd59d31528426395e86f560ee67a5e91#code)

Why this severity: Claims only break if the signer's account takes real code; the owner can replace the key first.

What happens: Prelaunch pays whitelisted users unUSD on payday calls signed by its stored signer. The prelaunch is started and the token is set; the contract holds no unUSD at the block. If that signer's account takes real code, claims revert until the owner calls updateSigner; an EIP-7702 delegation still works.

What the team can do: Replace the claim signer with updateSigner before that signer's account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [Prelaunch](https://etherscan.io/address/0x9c6d7f37dd59d31528426395e86f560ee67a5e91#code) recovers each claim signature with ECDSA and requires the recovered address to equal the stored signer.
- [The stored signer](https://etherscan.io/address/0xE9CB21330fec2877D4649fEb412eA15b662d916A) holds no code at the block, and only the owner can replace it through updateSigner.
- [unUSD](https://etherscan.io/address/0x7CaC7523771CD368f9e90f9f13D92ffA323CC0a7#code) is the set token; the prelaunch is started and the contract holds no unUSD at the block.

# Sentences of What happens

- what-1: Prelaunch pays whitelisted users unUSD on payday calls signed by its stored signer.  (checks: payday, pay-transfer, whitelist, recover, compare, hash, signer-set, started, token-set, token-symbol, probe-foreign, probe-valid)
- what-2: The prelaunch is started and the token is set; the contract holds no unUSD at the block.  (checks: started, token-set, token-symbol, token-balance)
- what-3: If that signer's account takes real code, claims revert until the owner calls updateSigner; an EIP-7702 delegation still works.  (checks: recover, compare, ecdsa, whitelist, set-signer, change-signer, update-ok, update-guard, owner, owner-code, owner-nonce, signer-set, signer-slot, signer-empty)

# Other parts and their checks

- evidence-1: checks payday, whitelist, recover, compare, ecdsa, signer-set, probe-foreign, probe-valid
- evidence-2: checks signer-set, signer-empty, set-signer, change-signer, only-owner, update-guard, update-ok, owner, owner-code, owner-nonce
- evidence-3: checks token-set, token-symbol, started, token-balance
- justification: checks recover, compare, gas, set-signer, owner, owner-code, owner-nonce, update-ok
- action: checks set-signer, change-signer, update-ok, update-guard, owner, owner-code, owner-nonce, signer-set, signer-empty
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] payday: payday checks the whitelist signature before paying a claim
    {"source": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "file": "contracts/Prelaunch.sol", "line": 21, "has": "_checkWhitelist(msg.sender, maxAmount, nonce, signature);"}
    found: contracts/Prelaunch.sol lines 21-21: _checkWhitelist(msg.sender, maxAmount, nonce, signature);
- [ok] pay-transfer: payday transfers the set token amount to the caller
    {"source": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "file": "contracts/Prelaunch.sol", "line": 23, "has": "IERC20(token).safeTransfer(msg.sender, amount);"}
    found: contracts/Prelaunch.sol lines 23-23: IERC20(token).safeTransfer(msg.sender, amount);
- [ok] whitelist: a claim reverts with INVALID_SIGNATURE unless the signature check passes
    {"source": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "file": "contracts/WhiteListCustom.sol", "line": 40, "has": "require(_isValidSignature(dataHash, signature), \"Whitelist: INVALID_SIGNATURE\");"}
    found: contracts/WhiteListCustom.sol lines 40-40: require(_isValidSignature(dataHash, signature), "Whitelist: INVALID_SIGNATURE");
- [ok] recover: the claim signature is recovered with ECDSA
    {"source": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "file": "contracts/WhiteListCustom.sol", "line": 19, "has": "(address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(ECDSA.toEthSignedMessageHash(hash), signature);"}
    found: contracts/WhiteListCustom.sol lines 19-19: (address recovered, ECDSA.RecoverError error) = ECDSA.tryRecover(ECDSA.toEthSignedMessageHash(hash), signature);
- [ok] compare: the recovered address must equal the stored signer
    {"source": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "file": "contracts/WhiteListCustom.sol", "line": 20, "has": "if (error == ECDSA.RecoverError.NoError && recovered == signer) {"}
    found: contracts/WhiteListCustom.sol lines 20-20: if (error == ECDSA.RecoverError.NoError && recovered == signer) {
- [ok] hash: the signed message binds the chain, contract, nonce, user and maximum amount
    {"source": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "file": "contracts/WhiteListCustom.sol", "line": 37, "has": "abi.encode(\"CustomWhiteList\", address(this), block.chainid, nonce, user, maxTokensAmount)"}
    found: contracts/WhiteListCustom.sol lines 37-37: abi.encode("CustomWhiteList", address(this), block.chainid, nonce, user, maxTokensAmount)
- [ok] ecdsa: the recovery calls ecrecover and treats an empty result as invalid
    {"source": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [169, 172], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 169-172: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] set-signer: updateSigner is owner-only and replaces the stored signer
    {"source": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "file": "contracts/Prelaunch.sol", "lines": [40, 42], "has": "function updateSigner(address _signer) external onlyOwner { _changeSigner(_signer); }"}
    found: contracts/Prelaunch.sol lines 40-42: function updateSigner(address _signer) external onlyOwner { _changeSigner(_signer); }
- [ok] change-signer: the helper writes the new address into the signer slot
    {"source": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "file": "contracts/WhiteListCustom.sol", "lines": [55, 57], "has": "function _changeSigner(address _signer) internal { signer = _signer; }"}
    found: contracts/WhiteListCustom.sol lines 55-57: function _changeSigner(address _signer) internal { signer = _signer; }
- [ok] only-owner: onlyOwner rejects any caller other than owner()
    {"source": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "file": "@openzeppelin/contracts/access/Ownable.sol", "lines": [42, 45], "has": "modifier onlyOwner() { require(owner() == _msgSender(), \"Ownable: caller is not the owner\"); _; }"}
    found: @openzeppelin/contracts/access/Ownable.sol lines 42-45: modifier onlyOwner() { require(owner() == _msgSender(), "Ownable: caller is not the owner"); _; }
- [ok] gas: the ecrecover staticcall is given GAS, not a fixed amount
    {"bytecode": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "has": "51602081039080840390855afa"}
    found: present in 4,228 bytes
- [ok] no-1271: the ERC-1271 isValidSignature selector is absent from the runtime code
    {"bytecode": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "has": "1626ba7e", "absent": true}
    found: absent in 4,228 bytes
- [ok] no-1271-legacy: the legacy ERC-1271 selector is absent from the runtime code
    {"bytecode": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "has": "20c13b0b", "absent": true}
    found: absent in 4,228 bytes
- [ok] signer-set: the stored signer at the block
    {"call": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "fn": "signer()(address)", "is": "0xe9cb21330fec2877d4649feb412ea15b662d916a"}
    found: 0xe9cb21330fec2877d4649feb412ea15b662d916a
- [ok] signer-slot: storage slot 1 holds the stored signer and the started flag
    {"storage": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "slot": "0x1", "is": "0x000000000000000000000001e9cb21330fec2877d4649feb412ea15b662d916a"}
    found: 0x000000000000000000000001e9cb21330fec2877d4649feb412ea15b662d916a
- [ok] signer-empty: the signer account holds no code at the block
    {"code": "0xe9cb21330fec2877d4649feb412ea15b662d916a", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner: the owner that can replace the signer
    {"call": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "fn": "owner()(address)", "is": "0x7366765efedb7965197f46ffbc8d9eccc78aeb56"}
    found: 0x7366765efedb7965197f46ffbc8d9eccc78aeb56
- [ok] owner-code: the owner is an EOA with no code
    {"code": "0x7366765efedb7965197f46ffbc8d9eccc78aeb56", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner account has sent transactions and is live
    {"nonce": "0x7366765efedb7965197f46ffbc8d9eccc78aeb56", "min": 1}
    found: 55
- [ok] update-guard: a caller other than the owner cannot replace the signer
    {"call": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "fn": "updateSigner(address)", "args": ["0x000000000000000000000000000000000000dead"], "from": "0x0000000000000000000000000000000000000001", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] update-ok: the same call simulated from the owner passes
    {"call": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "data": "0xa7ecd37e000000000000000000000000000000000000000000000000000000000000dead", "from": "0x7366765efedb7965197f46ffbc8d9eccc78aeb56", "reverts": false}
    found: 0x
- [ok] started: the prelaunch is started at the block
    {"call": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "fn": "prelaunchStarted()(bool)", "is": true}
    found: True
- [ok] token-set: the token to pay claims is set
    {"call": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "fn": "token()(address)", "is": "0x7cac7523771cd368f9e90f9f13d92ffa323cc0a7"}
    found: 0x7cac7523771cd368f9e90f9f13d92ffa323cc0a7
- [ok] token-symbol: the set token is unUSD
    {"call": "0x7cac7523771cd368f9e90f9f13d92ffa323cc0a7", "fn": "symbol()(string)", "is": "unUSD"}
    found: unUSD
- [ok] token-balance: the contract holds no unUSD at the block
    {"call": "0x7cac7523771cd368f9e90f9f13d92ffa323cc0a7", "fn": "balanceOf(address)(uint256)", "args": ["0x9c6d7f37dd59d31528426395e86f560ee67a5e91"], "is": 0}
    found: 0
- [ok] owner-balance: the owner holds unUSD at the block
    {"call": "0x7cac7523771cd368f9e90f9f13d92ffa323cc0a7", "fn": "balanceOf(address)(uint256)", "args": ["0x7366765efedb7965197f46ffbc8d9eccc78aeb56"], "is": 197736301158633372379648454}
    found: 197736301158633372379648454
- [ok] probe-foreign: a signature from another key fails the whitelist check
    {"call": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "data": "0xad9a443c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000418d69d2e3091a28c11e2f8a3af7631cbe89c7de32ea300e043d27da0c5116ef5a79efeb36e4e7819945c58b7ed87272b949dcd7fb9547a29846d5e08558369f051b00000000000000000000000000000000000000000000000000000000000000", "from": "0x3c44cdddb6a900fa2b585dd299e03d12fa4293bc", "reverts_with": "Whitelist: INVALID_SIGNATURE"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Whitelist: INVALID_SIGNATURE', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000)
- [ok] probe-valid: with the signer slot pointed at a test key, that key's signature passes payday
    {"call": "0x9c6d7f37dd59d31528426395e86f560ee67a5e91", "data": "0xad9a443c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000418d69d2e3091a28c11e2f8a3af7631cbe89c7de32ea300e043d27da0c5116ef5a79efeb36e4e7819945c58b7ed87272b949dcd7fb9547a29846d5e08558369f051b00000000000000000000000000000000000000000000000000000000000000", "from": "0x3c44cdddb6a900fa2b585dd299e03d12fa4293bc", "override": {"0x9c6d7f37dd59d31528426395e86f560ee67a5e91": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000001": "0x00000000000000000000000170997970c51812dc3a010c7d01b50e0d17dc79c8"}}}, "reverts": false}
    found: 0x
