# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
SportsIcon Lionesses mints stop if its fixed whitelist signer takes real code

Contract: SportsIconLionesses 0x9399bedc2467cdda635ec6ffe67721f732a6b6d0
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9399bedc2467cdda635ec6ffe67721f732a6b6d0#code)

Why this severity: Breaks only if the fixed whitelist signer's account takes real code; no function can replace the key.

What happens: A mint accepts only an ECDSA signature that recovers to one whitelist signer set at deployment. No function replaces it, and the code never asks it to validate a signature. Minting is open: 299 of 1,000 tokens; if the signer's account takes real code, mints fail; an EIP-7702 delegation works.

What the team can do: Keep the whitelist signer's account free of real code; if it must take real code, deploy a replacement collection with a new signer first.

Evidence:
- [mint](https://etherscan.io/address/0x9399bedc2467cdda635ec6ffe67721f732a6b6d0#code) recovers the signature with ECDSA and requires the signer set at deployment; it never asks a contract to validate.
- [The whitelist signer](https://etherscan.io/address/0x6b07fc78b0cac7d66b89a58124f147c8c38a13bd) has no code; no function changes it and the code holds no ERC-1271 check.
- [Minting is open](https://etherscan.io/address/0x9399bedc2467cdda635ec6ffe67721f732a6b6d0#code): 299 of 1,000 tokens exist, and a test mint with a matching signer succeeds in a simulated call.

# Sentences of What happens

- what-1: A mint accepts only an ECDSA signature that recovers to one whitelist signer set at deployment.  (checks: mint, recover, ecrecover, match, fixed, signer-slot, mint-other)
- what-2: No function replaces it, and the code never asks it to validate a signature.  (checks: fixed, no-1271, no-1271-legacy, signer-slot)
- what-3: Minting is open: 299 of 1,000 tokens; if the signer's account takes real code, mints fail; an EIP-7702 delegation works.  (checks: total-supply, max-supply, index-free, mint-test, mint-other, recover, match, ecrecover, ecdsa-zero, signer-code)

# Other parts and their checks

- evidence-1: checks mint, recover, match, fixed, no-1271, no-1271-legacy, mint-other
- evidence-2: checks signer-slot, signer-code, fixed, no-1271, no-1271-legacy
- evidence-3: checks total-supply, max-supply, index-free, mint-test
- justification: checks recover, match, fixed, ecrecover, signer-code, no-1271, no-1271-legacy
- action: checks fixed, no-1271, no-1271-legacy, signer-slot, signer-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] mint: mint takes the signature and checks the whitelist first
    {"source": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "file": "contracts/SportsIconLionesses.sol", "lines": [29, 41], "has": "onlyWhitelisted(signature, amount, whitelistIndex, salt)"}
    found: contracts/SportsIconLionesses.sol lines 29-41: function mint( bytes calldata signature, uint256 salt, uint16 whitelistIndex, uint8 amount ) public onlyWhitelisted(sign
- [ok] recover: the whitelist check recovers the signature with OpenZeppelin ECDSA
    {"source": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "file": "contracts/EIP712Whitelisting.sol", "line": 63, "has": "address recoveredAddress = digest.recover(signature);"}
    found: contracts/EIP712Whitelisting.sol lines 63-63: address recoveredAddress = digest.recover(signature);
- [ok] ecrecover: ECDSA.recover calls the ecrecover precompile
    {"source": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 157, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 157-157: address signer = ecrecover(hash, v, r, s);
- [ok] ecdsa-zero: no address returned by ecrecover is treated as an invalid signature
    {"source": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [157, 160], "has": "if (signer == address(0)) {"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 157-160: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] match: the recovered address must equal the stored whitelist signer or the call reverts
    {"source": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "file": "contracts/EIP712Whitelisting.sol", "lines": [63, 66], "has": "if (recoveredAddress != whitelistSigner) {"}
    found: contracts/EIP712Whitelisting.sol lines 63-66: address recoveredAddress = digest.recover(signature); if (recoveredAddress != whitelistSigner) { revert InvalidSignature
- [ok] fixed: the constructor sets the whitelist signer from its argument
    {"source": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "file": "contracts/EIP712Whitelisting.sol", "lines": [24, 37], "has": "whitelistSigner = _whitelistSigner;"}
    found: contracts/EIP712Whitelisting.sol lines 24-37: constructor(address _whitelistSigner) { domainSeparator = keccak256( abi.encode( keccak256( "EIP712Domain(string name,st
- [ok] no-1271: the runtime code holds no ERC-1271 isValidSignature selector
    {"bytecode": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "has": "1626ba7e", "absent": true}
    found: absent in 6,722 bytes
- [ok] no-1271-legacy: the runtime code holds no legacy ERC-1271 selector
    {"bytecode": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "has": "20c13b0b", "absent": true}
    found: absent in 6,722 bytes
- [ok] signer-slot: slot 9 holds the whitelist signer 0x6b07fc78b0cac7d66b89a58124f147c8c38a13bd
    {"storage": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "slot": 9, "is": "0x0000000000000000000000006b07fc78b0cac7d66b89a58124f147c8c38a13bd"}
    found: 0x0000000000000000000000006b07fc78b0cac7d66b89a58124f147c8c38a13bd
- [ok] owner-slot: slot 8 holds the owner, confirming the layout before the signer slot
    {"storage": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "slot": 8, "is": "0x0000000000000000000000005f2b564a2ad0f01a3cd80713f1ec6290272e550a"}
    found: 0x0000000000000000000000005f2b564a2ad0f01a3cd80713f1ec6290272e550a
- [ok] signer-code: the whitelist signer account has no code at the block
    {"code": "0x6b07fc78b0cac7d66b89a58124f147c8c38a13bd", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the whitelist signer account has never sent a transaction
    {"nonce": "0x6b07fc78b0cac7d66b89a58124f147c8c38a13bd", "is": 0}
    found: 0
- [ok] total-supply: 299 tokens are minted at the block
    {"call": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "fn": "totalSupply()(uint256)", "is": 299}
    found: 299
- [ok] max-supply: the collection cap is 1,000 tokens
    {"call": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "fn": "MAX_SUPPLY()(uint256)", "is": 1000}
    found: 1000
- [ok] index-free: whitelist index 0 is unused at the block
    {"call": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "fn": "isAlreadyWithdrawn(uint16)(bool)", "args": [0], "is": false}
    found: False
- [ok] mint-test: with the signer slot set to a test key, a mint signed by it succeeds
    {"call": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "fn": "mint(bytes,uint256,uint16,uint8)()", "args": ["0xac3d21face901e95235e63d79791765fd3c9b721d5b00d31cd871cf5e6d6debf45d65318171fcdfd0c95ef510884d34c8ee1062fa4a2638d6b2a34a157920d0d1c", 0, 0, 1], "from": "0x70997970c51812dc3a010c7d01b50e0d17dc79c8", "is": "", "override": {"0x9399bedc2467cdda635ec6ffe67721f732a6b6d0": {"stateDiff": {"0x0000000000000000000000000000000000000000000000000000000000000009": "0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"}}}}
    found: 
- [ok] mint-other: the same signature against the stored signer reverts InvalidSignature
    {"call": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "fn": "mint(bytes,uint256,uint16,uint8)()", "args": ["0xac3d21face901e95235e63d79791765fd3c9b721d5b00d31cd871cf5e6d6debf45d65318171fcdfd0c95ef510884d34c8ee1062fa4a2638d6b2a34a157920d0d1c", 0, 0, 1], "from": "0x70997970c51812dc3a010c7d01b50e0d17dc79c8", "reverts_with": "0x8baa579f"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x8baa579f'})
- [ok] owner: the owner at the block is 0x5f2b564a2ad0f01a3cd80713f1ec6290272e550a
    {"call": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "fn": "owner()(address)", "is": "0x5f2b564a2ad0f01a3cd80713f1ec6290272e550a"}
    found: 0x5f2b564a2ad0f01a3cd80713f1ec6290272e550a
- [ok] owner-code: the owner account has no code at the block
    {"code": "0x5f2b564a2ad0f01a3cd80713f1ec6290272e550a", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner account has sent transactions
    {"nonce": "0x5f2b564a2ad0f01a3cd80713f1ec6290272e550a", "min": 1}
    found: 43
- [ok] set-base-uri: the contract's only owner function sets the metadata base URI
    {"source": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "file": "contracts/SportsIconLionesses.sol", "lines": [43, 45], "has": "baseURI = baseURI_;"}
    found: contracts/SportsIconLionesses.sol lines 43-45: function setBaseURI(string memory baseURI_) external onlyOwner { baseURI = baseURI_; }
- [ok] ownable: Ownable's setters only transfer or renounce ownership
    {"source": "0x9399bedc2467cdda635ec6ffe67721f732a6b6d0", "file": "@openzeppelin/contracts/access/Ownable.sol", "lines": [61, 73], "has": "function transferOwnership(address newOwner) public virtual onlyOwner"}
    found: @openzeppelin/contracts/access/Ownable.sol lines 61-73: function renounceOwnership() public virtual onlyOwner { _transferOwnership(address(0)); } /** * @dev Transfers ownership
