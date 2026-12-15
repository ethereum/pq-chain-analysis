# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Stored signer of buyPixels must be replaced before moving to real code

Contract: PayBase 0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e#code)

Why this severity: The signer account must be replaced before it takes real code; an admin-role call replaces it.

What happens: buyPixels recovers the signer of a signature with ECDSA and reverts unless it equals the stored txSigner. The stored signer is an account without code that has sent transactions; an account moved to real code stops matching. An admin-role account can replace the signer with updateTxSigner.

What the team can do: Call updateTxSigner with a new key before moving the current signer's account to real code.

Evidence:
- [buyPixels](https://etherscan.io/address/0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e#code) recovers with ECDSA and compares the result with txSigner.

# Sentences of What happens

- what-1: buyPixels recovers the signer of a signature with ECDSA and reverts unless it equals the stored txSigner.  (checks: recover, cmp)
- what-2: The stored signer is an account without code that has sent transactions; an account moved to real code stops matching.  (checks: signer, signer-code, signer-nonce)
- what-3: An admin-role account can replace the signer with updateTxSigner.  (checks: setter)

# Other parts and their checks

- evidence-1: checks recover, cmp
- justification: checks recover, cmp, setter, signer, signer-code
- action: checks setter
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source
- facts the author states beside the tool's: {"name": "PayBase"}

# The author's checks, as run

- [ok] name: the contract is declared as PayBase
    {"source": "0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e", "file": "src/PayBase.sol", "line": 10, "has": "contract PayBase"}
    found: src/PayBase.sol lines 10-10: contract PayBase is AccessControl, EIP712 {
- [ok] recover: buyPixels recovers the signer of the signature with ECDSA
    {"source": "0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e", "file": "src/PayBase.sol", "line": 50, "has": "ECDSA.recover("}
    found: src/PayBase.sol lines 50-50: address recoveredSigner = ECDSA.recover(keccak256(abi.encodePacked("\x19\x01", _domainSeparatorV4(), structHash)), _sign
- [ok] cmp: buyPixels reverts unless the recovered address equals the stored txSigner
    {"source": "0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e", "file": "src/PayBase.sol", "line": 51, "has": "if (recoveredSigner != txSigner) revert InvalidSignature();"}
    found: src/PayBase.sol lines 51-51: if (recoveredSigner != txSigner) revert InvalidSignature();
- [ok] body: buyPixels spans these lines, with the recovery and the comparison inside
    {"source": "0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e", "file": "src/PayBase.sol", "lines": [45, 57], "has": "function buyPixels(uint256 _price, bytes calldata _signature) public {"}
    found: src/PayBase.sol lines 45-57: function buyPixels(uint256 _price, bytes calldata _signature) public { //Create EIP-712 structured hash for buy operatio
- [ok] setter: updateTxSigner replaces the stored signer and needs the admin role
    {"source": "0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e", "file": "src/PayBase.sol", "line": 59, "has": "function updateTxSigner(address _txSigner) public onlyRole(ADMIN_ROLE) {"}
    found: src/PayBase.sol lines 59-59: function updateTxSigner(address _txSigner) public onlyRole(ADMIN_ROLE) {
- [ok] signer: the stored signer at the block
    {"call": "0x1344ed9fd1fdc87ebabea1185672bb786bc8e28e", "fn": "txSigner()(address)", "is": "0x80c3D380F39187d74C264E7D842329CF43e6CC9D"}
    found: 0x80c3d380f39187d74c264e7d842329cf43e6cc9d
- [ok] signer-code: the stored signer's account holds no code
    {"code": "0x80c3d380f39187d74c264e7d842329cf43e6cc9d", "is": "empty"}
    found: empty, 0 bytes
- [ok] signer-nonce: the stored signer's account has sent transactions
    {"nonce": "0x80c3d380f39187d74c264e7d842329cf43e6cc9d", "min": 1}
    found: 45
