# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Signature-gated mint stops if its verifier account takes real code

Contract: TimithTestContract 0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d#code)

Why this severity: Nothing breaks unless the verifier account takes real code; a delegation still works and the owner can replace the key.

What happens: This NFT contract mints one token to a caller whose ECDSA signature over their address recovers to the stored signatureVerifier. The verifier is unset at the block; the owner can set one with setSignatureVerifier, and if that account takes real code signed mints revert until the owner replaces it.

What the team can do: Replace signatureVerifier with setSignatureVerifier before the signer's account takes real code; an EIP-7702 delegation keeps working.

Evidence:
- [The mint](https://etherscan.io/address/0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d#code) recovers an ECDSA signature over the caller's address and requires it to equal the stored signatureVerifier.
- [The setter](https://etherscan.io/address/0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d#code) is onlyOwner; the verifier is unset at the block and the owner holds no code and has sent transactions.
- [ECDSA recovery](https://etherscan.io/address/0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d#code) reverts when ecrecover returns no address, so a verifier account with real code fails every signed mint.

# Sentences of What happens

- what-1: This NFT contract mints one token to a caller whose ECDSA signature over their address recovers to the stored signatureVerifier.  (checks: mint-sig, compare, ecdsa-call)
- what-2: The verifier is unset at the block; the owner can set one with setSignatureVerifier, and if that account takes real code signed mints revert until the owner replaces it.  (checks: verifier-unset, setter, only-owner, setter-refused, owner, owner-code, owner-nonce, mint-reverts, mint-with-verifier, ecdsa-zero, ecdsa-revert)

# Other parts and their checks

- evidence-1: checks mint-sig, compare, ecdsa-call
- evidence-2: checks setter, only-owner, verifier-unset, owner, owner-code, owner-nonce
- evidence-3: checks ecdsa-call, ecdsa-zero, ecdsa-revert
- justification: checks compare, ecdsa-zero, ecdsa-revert, setter, only-owner, setter-refused, owner, owner-code, owner-nonce, verifier-unset
- action: checks setter, only-owner, setter-refused, owner, owner-code, owner-nonce
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] mint-sig: mithWithSignature is the signed mint that hashes the caller's address and mints one token
    {"source": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "file": "contracts/TimithTestContract.sol", "lines": [54, 64], "has": "function mithWithSignature(bytes memory _signature) public callerIsUser"}
    found: contracts/TimithTestContract.sol lines 54-64: function mithWithSignature(bytes memory _signature) public callerIsUser { bytes memory message = abi.encodePacked(msg.se
- [ok] compare: the recovered address must equal the stored signatureVerifier
    {"source": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "file": "contracts/TimithTestContract.sol", "lines": [58, 61], "has": "messageHash.recover(_signature) == signatureVerifier,"}
    found: contracts/TimithTestContract.sol lines 58-61: require( messageHash.recover(_signature) == signatureVerifier, "Unrecognizable Hash" );
- [ok] ecdsa-call: the signature is recovered with the ecrecover precompile
    {"source": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "line": 173, "has": "address signer = ecrecover(hash, v, r, s);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 173-173: address signer = ecrecover(hash, v, r, s);
- [ok] ecdsa-zero: an empty recovery returns address zero as an invalid signature
    {"source": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [173, 176], "has": "return (address(0), RecoverError.InvalidSignature);"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 173-176: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] ecdsa-revert: ECDSA.recover reverts when the recovery is invalid
    {"source": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "file": "@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [26, 27], "has": "revert(\"ECDSA: invalid signature\");"}
    found: @openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 26-27: } else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature");
- [ok] setter: setSignatureVerifier replaces the stored verifier and is guarded by onlyOwner
    {"source": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "file": "contracts/TimithTestContract.sol", "lines": [119, 124], "has": "function setSignatureVerifier(address _signatureVerifier)"}
    found: contracts/TimithTestContract.sol lines 119-124: function setSignatureVerifier(address _signatureVerifier) external onlyOwner { signatureVerifier = _signatureVerifier; }
- [ok] only-owner: onlyOwner requires the caller to be owner()
    {"source": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "file": "@openzeppelin/contracts/access/Ownable.sol", "line": 43, "has": "require(owner() == _msgSender(), \"Ownable: caller is not the owner\");"}
    found: @openzeppelin/contracts/access/Ownable.sol lines 43-43: require(owner() == _msgSender(), "Ownable: caller is not the owner");
- [ok] verifier-unset: the stored signature verifier is unset at the block
    {"call": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "fn": "signatureVerifier()(address)", "is": "0x0000000000000000000000000000000000000000"}
    found: 0x0000000000000000000000000000000000000000
- [ok] owner: the owner that can call setSignatureVerifier at the block
    {"call": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "fn": "owner()(address)", "is": "0xb3fd6c6ca4099438559deb3c9b2b0f6805762ad9"}
    found: 0xb3fd6c6ca4099438559deb3c9b2b0f6805762ad9
- [ok] owner-code: the owner account holds no code at the block
    {"code": "0xb3fd6c6ca4099438559deb3c9b2b0f6805762ad9", "is": "empty"}
    found: empty, 0 bytes
- [ok] owner-nonce: the owner account has sent transactions, so it is a live key
    {"nonce": "0xb3fd6c6ca4099438559deb3c9b2b0f6805762ad9", "min": 1}
    found: 342
- [ok] setter-refused: a non-owner call to setSignatureVerifier reverts
    {"call": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "fn": "setSignatureVerifier(address)", "args": ["0x000000000000000000000000000000000000dead"], "from": "0x000000000000000000000000000000000000beef", "reverts_with": "Ownable: caller is not the owner"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Ownable: caller is not the owner', 'data': '0x08c379a00000000000000000000000000000000000000000000000000000)
- [ok] mint-reverts: a valid signature over the caller's address reverts while the verifier is unset
    {"call": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "fn": "mithWithSignature(bytes)", "args": ["0x21b84fb4666470cdb3ea0d67c316566f250278b77716419a45f04e062510e1964869b8259cdd7bad304977aa6140ef128d3be1dac2008aefb65fb92bb32014641b"], "from": "0xee73182c4807e0512fdd7664af6e92cefb798965", "reverts_with": "Unrecognizable Hash"}
    found: reverted (eth_call: {'code': 3, 'message': 'execution reverted: Unrecognizable Hash', 'data': '0x08c379a000000000000000000000000000000000000000000000000000000000000000200)
- [ok] mint-with-verifier: with slot 10 set to that signer, the same signed mint succeeds
    {"call": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "data": "0xf805199e0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004121b84fb4666470cdb3ea0d67c316566f250278b77716419a45f04e062510e1964869b8259cdd7bad304977aa6140ef128d3be1dac2008aefb65fb92bb32014641b00000000000000000000000000000000000000000000000000000000000000", "from": "0xee73182c4807e0512fdd7664af6e92cefb798965", "override": {"0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d": {"stateDiff": {"0x000000000000000000000000000000000000000000000000000000000000000a": "0x000000000000000000000000ee73182c4807e0512fdd7664af6e92cefb798965"}}}, "is": "0x"}
    found: 0x
- [ok] no-1271: the ERC-1271 selector is absent from the runtime code
    {"bytecode": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "has": "1626ba7e", "absent": true}
    found: absent in 8,793 bytes
- [ok] no-1271-legacy: the legacy ERC-1271 selector is absent from the runtime code
    {"bytecode": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "has": "20c13b0b", "absent": true}
    found: absent in 8,793 bytes
- [ok] ecrecover-gas: the recovery call forwards all remaining gas, not a fixed amount
    {"bytecode": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "has": "9080840390855afa"}
    found: present in 8,793 bytes
- [ok] mint-selector: the runtime code dispatches mithWithSignature
    {"selector": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "fn": "mithWithSignature(bytes)"}
    found: 0xf805199e present
- [ok] code-here: this address runs the deployed contract code itself
    {"code": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "is": "contract", "bytes": 8793}
    found: contract, 8,793 bytes
- [ok] supply: 58 tokens exist at the block
    {"call": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "fn": "totalSupply()(uint256)", "is": 58}
    found: 58
- [ok] minting: the separate paid public mint is open at the block
    {"call": "0x968df97e3c68a03a2d6cc2b6ab1c0620e1b8407d", "fn": "isMintingPublic()(bool)", "is": true}
    found: True
