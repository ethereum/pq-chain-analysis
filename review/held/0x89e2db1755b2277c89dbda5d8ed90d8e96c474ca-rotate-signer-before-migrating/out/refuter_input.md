# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
HZNToken's signed mints stop if its fixed signer takes real code

Contract: HZNToken 0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca#code)

Why this severity: Breaks only if the fixed signer's account takes real code; no function replaces the key, so only a new deployment can.

What happens: Both signed mints accept an ECDSA signature that must recover to one fixed signer address; no function changes it. Minting is open: 111 of 1,000 tokens are minted and both start times are past. If the signer's account takes real code, both signed mints revert; an EIP-7702 delegation keeps working.

What the team can do: Keep the signer's account free of real code; if it must take real code, deploy a new contract with a new signer first.

Evidence:
- [Verified source](https://etherscan.io/address/0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca#code) recovers each mint signature with ECDSA and requires the signer address fixed in its code.
- [The signer](https://etherscan.io/address/0x8983B079f9bD27F6Aec4bd637016b22b0E80D729) is an account without code; no function changes it, and the code never asks a contract to validate the signature.
- [111 of 1,000 tokens](https://etherscan.io/address/0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca#code) are minted and both sale start times are past, so the signed mints are open.

# Sentences of What happens

- what-1: Both signed mints accept an ECDSA signature that must recover to one fixed signer address; no function changes it.  (checks: signer-const, recover, match, whitelist-mint, waitlist-mint)
- what-2: Minting is open: 111 of 1,000 tokens are minted and both start times are past.  (checks: total-supply, max-supply, within-supply, whitelist-time, waitlist-time, open-whitelist, open-waitlist)
- what-3: If the signer's account takes real code, both signed mints revert; an EIP-7702 delegation keeps working.  (checks: recover, match, ecrecover, ecdsa-zero, ecdsa-revert)

# Other parts and their checks

- evidence-1: checks recover, match, signer-const
- evidence-2: checks signer-code, signer-const, no-1271, no-1271-legacy
- evidence-3: checks total-supply, max-supply, whitelist-time, waitlist-time, open-whitelist, open-waitlist
- justification: checks signer-const, recover, match
- action: checks signer-const, recover, match, signer-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] signer-const: the mint signer is a compile-time constant in the contract's code
    {"source": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "file": "undefined/HZN.sol", "line": 44, "has": "address constant SIGNER = 0x8983B079f9bD27F6Aec4bd637016b22b0E80D729;"}
    found: undefined/HZN.sol lines 44-44: address constant SIGNER = 0x8983B079f9bD27F6Aec4bd637016b22b0E80D729;
- [ok] signer-in-code: the signer address is embedded in the runtime code, not stored
    {"bytecode": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "has": "8983b079f9bd27f6aec4bd637016b22b0e80d729"}
    found: present in 18,114 bytes
- [ok] recover: signerIsValid recovers each mint signature with OpenZeppelin ECDSA
    {"source": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "file": "undefined/HZN.sol", "lines": [207, 216], "has": "address signer = messagehash.toEthSignedMessageHash().recover( _signature );"}
    found: undefined/HZN.sol lines 207-216: modifier signerIsValid(bytes32 _hash, bytes memory _signature) { bytes32 messagehash = keccak256( abi.encodePacked(addre
- [ok] match: the recovered address must equal the constant signer or the call reverts
    {"source": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "file": "undefined/HZN.sol", "line": 214, "has": "require(signer == SIGNER, \"Signature not valid\");"}
    found: undefined/HZN.sol lines 214-214: require(signer == SIGNER, "Signature not valid");
- [ok] whitelist-mint: whitelistMint checks the signature against the signer
    {"source": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "file": "undefined/HZN.sol", "lines": [67, 77], "has": "signerIsValid(HASH_1, _signature)"}
    found: undefined/HZN.sol lines 67-77: function whitelistMint(bytes memory _signature) external payable hasMintStarted(whitelistBatchTime) signerIsValid(HASH_1
- [ok] waitlist-mint: waitListMint checks the signature against the signer
    {"source": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "file": "undefined/HZN.sol", "lines": [79, 89], "has": "signerIsValid(HASH_2, _signature)"}
    found: undefined/HZN.sol lines 79-89: function waitListMint(bytes memory _signature) external payable hasMintStarted(waitlistBatchTime) signerIsValid(HASH_2, 
- [ok] ecrecover: the recover helper calls the ecrecover precompile
    {"source": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 152, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 152-152: address signer = ecrecover(hash, v, r, s);
- [ok] ecdsa-zero: no address from ecrecover is treated as an invalid signature
    {"source": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [151, 155], "has": "if (signer == address(0)) {"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 151-155: // If the signature is valid (and not malleable), return the signer address address signer = ecrecover(hash, v, r, s); i
- [ok] ecdsa-revert: the recover helper reverts when no signer address comes back
    {"source": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 27, "has": "revert(\"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 27-27: revert("ECDSA: invalid signature");
- [ok] no-1271: the code holds no ERC-1271 signature check selector
    {"bytecode": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "has": "1626ba7e", "absent": true}
    found: absent in 18,114 bytes
- [ok] no-1271-legacy: the code holds no legacy ERC-1271 selector
    {"bytecode": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "has": "20c13b0b", "absent": true}
    found: absent in 18,114 bytes
- [ok] signer-code: the signer's account has no code at the block
    {"code": "0x8983b079f9bd27f6aec4bd637016b22b0e80d729", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer's account has never sent a transaction
    {"nonce": "0x8983b079f9bd27f6aec4bd637016b22b0e80d729", "is": 0}
    found: 0
- [ok] total-supply: 111 tokens are minted at the block
    {"call": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "fn": "totalSupply()(uint256)", "is": 111}
    found: 111
- [ok] max-supply: the collection cap is 1,000 tokens
    {"call": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "fn": "MAX_SUPPLY()(uint256)", "is": 1000}
    found: 1000
- [ok] within-supply: a mint must fit under the 1,000-token cap
    {"source": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "file": "undefined/HZN.sol", "lines": [202, 205], "has": "require(totalSupply() + _quantity <= MAX_SUPPLY, \"Exceeded max supply\");"}
    found: undefined/HZN.sol lines 202-205: modifier withinSupply(uint256 _quantity) { require(totalSupply() + _quantity <= MAX_SUPPLY, "Exceeded max supply"); _; }
- [ok] whitelist-time: the whitelist sale start time is 1668183060, in November 2022
    {"call": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "fn": "whitelistBatchTime()(uint256)", "is": 1668183060}
    found: 1668183060
- [ok] waitlist-time: the waitlist sale start time is 1668193860, in November 2022
    {"call": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "fn": "waitlistBatchTime()(uint256)", "is": 1668193860}
    found: 1668193860
- [ok] open-whitelist: a valid signature from another key reaches the signer check, so the time gate passed
    {"call": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "fn": "whitelistMint(bytes)", "args": ["0xec699e2365f966f33485d8a3df30566cc848efa757ede5c8375e87c60944df2e57d37fcb99b7b5a1618ecb17949705c1eec8885da31515e45315c777866d7f471b"], "from": "0x70997970c51812dc3a010c7d01b50e0d17dc79c8", "reverts_with": "Signature not valid"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Signature not valid', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200)
- [ok] open-waitlist: waitListMint passes its time gate and rejects a different signer
    {"call": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "fn": "waitListMint(bytes)", "args": ["0xee7a00b013e39676a8c7f9cc831419df068495170b7808ff25d292e2e1ef82694a0659d9573a295c37ab18824cb9e5026ed4be3392d5c6c9ed5b786b2f2196a91c"], "from": "0x70997970c51812dc3a010c7d01b50e0d17dc79c8", "reverts_with": "Signature not valid"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Signature not valid', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200)
- [ok] owner: the owner at the block is 0xf7684cf162df806cb31dc72ca337aba68ebfed69
    {"call": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "fn": "owner()(address)", "is": "0xf7684cf162df806cb31dc72ca337aba68ebfed69"}
    found: 0xf7684cf162df806cb31dc72ca337aba68ebfed69
- [ok] owner-nonce: the owner is an account that has sent transactions
    {"nonce": "0xf7684cf162df806cb31dc72ca337aba68ebfed69", "min": 1}
    found: 68
- [ok] set-time: the owner can move both sale start times
    {"source": "0x89e2db1755b2277c89dbda5d8ed90d8e96c474ca", "file": "undefined/HZN.sol", "lines": [121, 127], "has": "whitelistBatchTime = _whitelist;"}
    found: undefined/HZN.sol lines 121-127: function setMintTime(uint256 _whitelist, uint256 _waitlist) external onlyOwner { whitelistBatchTime = _whitelist; waitli
