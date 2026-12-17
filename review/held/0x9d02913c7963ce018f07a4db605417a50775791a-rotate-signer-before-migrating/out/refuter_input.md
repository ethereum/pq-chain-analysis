# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
ENS off-chain resolver stops answering once its signer takes real code

Contract: OffchainResolver 0x9d02913c7963ce018f07a4db605417a50775791a
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x9d02913c7963ce018f07a4db605417a50775791a#code)

Why this severity: Nothing breaks unless the signer's account takes real code; the owner can add a new signer key first.

What happens: This ENS off-chain resolver sends lookups to its gateway and accepts an answer only if a stored signer signed it with ECDSA. If a signer's account takes real code, its signatures stop recovering and answers are refused until the owner adds another signer key; an EIP-7702 delegation keeps working.

What the team can do: Add a new signer key with addSigners and switch the gateway to it before the signer's account takes real code.

Evidence:
- [resolveWithProof](https://etherscan.io/address/0x9d02913c7963ce018f07a4db605417a50775791a#code) recovers the gateway's signature with ECDSA and reverts unless the recovered address is a stored signer.
- [addSigners](https://etherscan.io/address/0x9d02913c7963ce018f07a4db605417a50775791a#code) lets the owner add a new signer key; the owner is a key-held account with no code that has sent 53 transactions.
- The signer added at deployment, [0x38ae…c56b](https://etherscan.io/address/0x38ae07883f02ac40461396b82c71b8b56524c56b), is still listed at the block and has no code.

# Sentences of What happens

- what-1: This ENS off-chain resolver sends lookups to its gateway and accepts an answer only if a stored signer signed it with ECDSA.  (checks: ens, resolve-src, url, recover-src, require-src, probe-valid, probe-foreign)
- what-2: If a signer's account takes real code, its signatures stop recovering and answers are refused until the owner adds another signer key; an EIP-7702 delegation keeps working.  (checks: ecrecover-src, zero-revert, probe-zero, add-src, add-owner, owner, owner-code, owner-nonce, signer-listed, signer-code)

# Other parts and their checks

- evidence-1: checks resolve-src, recover-src, require-src, probe-foreign, probe-valid, no-1271, no-1271-legacy
- evidence-2: checks add-src, add-owner, add-other, owner, owner-code, owner-nonce
- evidence-3: checks signer-added, signer-listed, signer-slot, signer-code, signer-nonce
- justification: checks signer-code, signer-listed, ecrecover-src, zero-revert, add-src, add-owner, add-other, owner, owner-code, owner-nonce
- action: checks add-src, add-owner, add-other, owner, owner-code, owner-nonce, signer-listed, signer-code
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ens: the source describes an ENS resolver that directs queries to a CCIP read gateway
    {"source": "0x9d02913c7963ce018f07a4db605417a50775791a", "file": "OffchainResolver.sol", "line": 885, "has": "Implements an ENS resolver that directs all queries to a CCIP read gateway."}
    found: OffchainResolver.sol lines 885-885: * Implements an ENS resolver that directs all queries to a CCIP read gateway.
- [ok] resolve-src: resolve always reverts with OffchainLookup using the stored url and resolveWithProof as callback
    {"source": "0x9d02913c7963ce018f07a4db605417a50775791a", "file": "OffchainResolver.sol", "lines": [932, 943], "has": "revert OffchainLookup("}
    found: OffchainResolver.sol lines 932-943: function resolve(bytes calldata name, bytes calldata data) external override view returns(bytes memory) { bytes memory c
- [ok] url: the stored gateway URL is https://ens-gateway.kola.app/
    {"call": "0x9d02913c7963ce018f07a4db605417a50775791a", "fn": "url()(string)", "is": "https://ens-gateway.kola.app/"}
    found: https://ens-gateway.kola.app/
- [ok] recover-src: the gateway answer is recovered with OpenZeppelin ECDSA over a hash bound to this address, expiry, request and result
    {"source": "0x9d02913c7963ce018f07a4db605417a50775791a", "file": "OffchainResolver.sol", "line": 835, "has": "address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);"}
    found: OffchainResolver.sol lines 835-835: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
- [ok] require-src: resolveWithProof requires the recovered signer to be in the stored signers mapping before returning
    {"source": "0x9d02913c7963ce018f07a4db605417a50775791a", "file": "OffchainResolver.sol", "lines": [948, 954], "has": "require( signers[signer], \"SignatureVerifier: Invalid sigature\"); return result;"}
    found: OffchainResolver.sol lines 948-954: function resolveWithProof(bytes calldata response, bytes calldata extraData) external view returns(bytes memory) { (addr
- [ok] verify-src: SignatureVerifier.verify is an internal library function that decodes the response and recovers the signer
    {"source": "0x9d02913c7963ce018f07a4db605417a50775791a", "file": "OffchainResolver.sol", "lines": [833, 840], "has": "function verify(bytes calldata request, bytes calldata response) internal view returns(address, bytes memory)"}
    found: OffchainResolver.sol lines 833-840: function verify(bytes calldata request, bytes calldata response) internal view returns(address, bytes memory) { (bytes m
- [ok] hash-src: the signed hash binds this address, the expiry, the request and the result
    {"source": "0x9d02913c7963ce018f07a4db605417a50775791a", "file": "OffchainResolver.sol", "lines": [821, 823], "has": "function makeSignatureHash(address target, uint64 expires, bytes memory request, bytes memory result) internal pure returns(bytes32)"}
    found: OffchainResolver.sol lines 821-823: function makeSignatureHash(address target, uint64 expires, bytes memory request, bytes memory result) internal pure retu
- [ok] expiry-src: an answer past its expiry is refused
    {"source": "0x9d02913c7963ce018f07a4db605417a50775791a", "file": "OffchainResolver.sol", "lines": [836, 838], "has": "expires >= block.timestamp, \"SignatureVerifier: Signature expired\""}
    found: OffchainResolver.sol lines 836-838: require( expires >= block.timestamp, "SignatureVerifier: Signature expired");
- [ok] ecrecover-src: recovery calls ecrecover and treats a zero result as an invalid signature
    {"source": "0x9d02913c7963ce018f07a4db605417a50775791a", "file": "OffchainResolver.sol", "lines": [727, 730], "has": "address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature); }"}
    found: OffchainResolver.sol lines 727-730: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] zero-revert: an invalid or zero recovery reverts with ECDSA: invalid signature
    {"source": "0x9d02913c7963ce018f07a4db605417a50775791a", "file": "OffchainResolver.sol", "line": 615, "has": "revert(\"ECDSA: invalid signature\");"}
    found: OffchainResolver.sol lines 615-615: revert("ECDSA: invalid signature");
- [ok] add-src: addSigners marks addresses as signers and only the owner can call it
    {"source": "0x9d02913c7963ce018f07a4db605417a50775791a", "file": "OffchainResolver.sol", "lines": [919, 924], "has": "function addSigners(address [] memory _signers) public onlyOwner {"}
    found: OffchainResolver.sol lines 919-924: function addSigners(address [] memory _signers) public onlyOwner { for(uint i = 0; i < _signers.length; i++) { signers[_
- [ok] add-owner: a simulated addSigners call from the owner passes, so the owner can add a signer key
    {"call": "0x9d02913c7963ce018f07a4db605417a50775791a", "data": "0xe8906a2d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead", "from": "0x4f05f27d0fba44d8312e564ed6065f554d1ab2a3", "is": "0x"}
    found: 0x
- [ok] add-other: the same addSigners call from another account reverts with the owner check
    {"call": "0x9d02913c7963ce018f07a4db605417a50775791a", "data": "0xe8906a2d00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead", "from": "0x0000000000000000000000000000000000000001", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] owner: the owner that can call addSigners
    {"call": "0x9d02913c7963ce018f07a4db605417a50775791a", "fn": "owner()(address)", "is": "0x4f05f27d0fba44d8312e564ed6065f554d1ab2a3"}
    found: 0x4f05f27d0fba44d8312e564ed6065f554d1ab2a3
- [ok] owner-code: the owner account has no code at the block
    {"code": "0x4f05f27d0fba44d8312e564ed6065f554d1ab2a3", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner account has sent 53 transactions
    {"nonce": "0x4f05f27d0fba44d8312e564ed6065f554d1ab2a3", "is": 53}
    found: 53
- [ok] signer-listed: 0x38ae07883f02ac40461396b82c71b8b56524c56b is in the stored signer set at the block
    {"call": "0x9d02913c7963ce018f07a4db605417a50775791a", "fn": "getSigners(address)(bool)", "args": ["0x38ae07883f02ac40461396b82c71b8b56524c56b"], "is": true}
    found: True
- [ok] signer-slot: the signers mapping entry for the signer holds 1
    {"storage": "0x9d02913c7963ce018f07a4db605417a50775791a", "slot": "0xff02d70cd6f48f73615054d02ce53e0712052602e89904f76d0fee68819c5a14", "is": 1}
    found: 0x0000000000000000000000000000000000000000000000000000000000000001
- [ok] signer-code: the signer account has no code at the block
    {"code": "0x38ae07883f02ac40461396b82c71b8b56524c56b", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the signer account has sent no transaction
    {"nonce": "0x38ae07883f02ac40461396b82c71b8b56524c56b", "is": 0}
    found: 0
- [ok] signer-added: the NewSigners event at deployment block 17,387,043 names 0x38ae07883f02ac40461396b82c71b8b56524c56b
    {"logs": "0x9d02913c7963ce018f07a4db605417a50775791a", "topic": "0xab0b9cc3a46b568cb08d985497cde8ab7e18892d01f58db7dc7f0d2af859b2d7", "from": 17387043, "to": 17387043, "has": "38ae07883f02ac40461396b82c71b8b56524c56b"}
    found: 1 logs in blocks 17,387,043 to 17,387,043, the last in block 17,387,043
- [ok] probe-valid: with a test key marked as a signer by state override, a signature from that key over the hash returns the result
    {"call": "0x9d02913c7963ce018f07a4db605417a50775791a", "data": "0xf4d4d2f80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000026f6b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ffd7b76ec34431344e26953652f17fe8aa7797751d1accfe589fe031bb6817347875dbefc8a686f83a3b1fcf9bc29b1a0155bc022ddc53f1453ca67ab7e0aecd1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000570726f6265000000000000000000000000000000000000000000000000000000", "override": {"0x9d02913c7963ce018f07a4db605417a50775791a": {"stateDiff": {"0xd5b6a1feec16a650fb2837bc896cdaa87f6c080c0014994e5fa28c9437d772b7": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}, "is": "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000026f6b000000000000000000000000000000000000000000000000000000000000"}
    found: 0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000026f6b000000000000000000000000000000000000000000000000000000000000
- [ok] probe-foreign: the same signature reverts because the recovered address is not in the signer set
    {"call": "0x9d02913c7963ce018f07a4db605417a50775791a", "data": "0xf4d4d2f80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000026f6b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041ffd7b76ec34431344e26953652f17fe8aa7797751d1accfe589fe031bb6817347875dbefc8a686f83a3b1fcf9bc29b1a0155bc022ddc53f1453ca67ab7e0aecd1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000570726f6265000000000000000000000000000000000000000000000000000000", "reverts_with": "SignatureVerifier: Invalid sigature"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: SignatureVerifier: Invalid sigature', 'data': '0x08c379a00000000000000000000000000000000000000000000000000)
- [ok] probe-zero: a signature that recovers the zero address reverts with ECDSA: invalid signature
    {"call": "0x9d02913c7963ce018f07a4db605417a50775791a", "data": "0xf4d4d2f80000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000026f6b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000570726f6265000000000000000000000000000000000000000000000000000000", "reverts_with": "ECDSA: invalid signature"}
    found: reverted (eth_call: {'message': 'execution reverted: ECDSA: invalid signature', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200000000)
- [ok] probe-lookup: resolve reverts with OffchainLookup for a lookup at the block
    {"call": "0x9d02913c7963ce018f07a4db605417a50775791a", "data": "0x9061b92300000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000", "reverts_with": "0x556f1830"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted', 'data': '0x556f18300000000000000000000000009d02913c7963ce018f07a4db605417a50775791a0000000000000000000000)
- [ok] no-1271: the runtime code has no ERC-1271 isValidSignature selector
    {"bytecode": "0x9d02913c7963ce018f07a4db605417a50775791a", "has": "1626ba7e", "absent": true}
    found: absent in 8,492 bytes
- [ok] no-1271-legacy: the runtime code has no legacy ERC-1271 selector
    {"bytecode": "0x9d02913c7963ce018f07a4db605417a50775791a", "has": "20c13b0b", "absent": true}
    found: absent in 8,492 bytes
- [ok] sel-resolvewithproof: the runtime code dispatches the resolveWithProof(bytes,bytes) selector
    {"selector": "0x9d02913c7963ce018f07a4db605417a50775791a", "fn": "resolveWithProof(bytes,bytes)"}
    found: 0xf4d4d2f8 present
- [ok] sel-addsigners: the runtime code dispatches the addSigners(address[]) selector
    {"selector": "0x9d02913c7963ce018f07a4db605417a50775791a", "fn": "addSigners(address[])"}
    found: 0xe8906a2d present
- [ok] code-here: this address holds 8,492 bytes of contract code at the block
    {"code": "0x9d02913c7963ce018f07a4db605417a50775791a", "is": "contract", "bytes": 8492}
    found: contract, 8,492 bytes
- [ok] impl-slot: the EIP-1967 implementation slot is zero, so this is not a proxy
    {"storage": "0x9d02913c7963ce018f07a4db605417a50775791a", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": "0x0000000000000000000000000000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] eth-bal: the resolver holds 0 ETH at the block
    {"call": "0xca11bde05977b3631167028862be2a173976ca11", "fn": "getEthBalance(address)(uint256)", "args": ["0x9d02913c7963ce018f07a4db605417a50775791a"], "is": 0}
    found: 0
- [ok] tx-deploy: the transaction that created this contract succeeded at this address
    {"tx": "0xce3cf354d93eae180097d4897f1054e98ff8820ccc8f8797eb30b9c1edcd2764", "ok": true}
    found: block 17,387,043, to None, succeeded
