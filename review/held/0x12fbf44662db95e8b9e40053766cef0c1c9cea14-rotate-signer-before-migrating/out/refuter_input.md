# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · candidate  (as of 2026-11-18)
Quest reward vault stops paying if its signers move to real code

Contract: Rewards 0x12fbf44662db95e8b9e40053766cef0c1c9cea14
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x12fbf44662db95e8b9e40053766cef0c1c9cea14#code)

Why this severity: Breaks only if signers move their accounts to real code; any signer can add a new key first.

What happens: Rewards deposits and withdrawals need an ECDSA signature that recovers to a whitelisted signer. Of the three signers set at deployment, two are plain accounts and one is a Safe, which has real code. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

What the team can do: Add a new signer with addWhitelistSigner and remove the old one before moving a signer's account to real code.

Evidence:
- [_verifySignature](https://etherscan.io/address/0x12fbf44662db95e8b9e40053766cef0c1c9cea14#code) recovers the signature with ECDSA and accepts it if the signer is whitelisted.
- [addWhitelistSigner and removeWhitelistSigner](https://etherscan.io/address/0x12fbf44662db95e8b9e40053766cef0c1c9cea14#code) let any signer, which holds the manager role, change the signer list.

# Sentences of What happens

- what-1: Rewards deposits and withdrawals need an ECDSA signature that recovers to a whitelisted signer.  (checks: recover, match, withdraw, deposit, paused)
- what-2: Of the three signers set at deployment, two are plain accounts and one is a Safe, which has real code.  (checks: s1, s2, s3, c1, c2, c3, added)
- what-3: A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.  (checks: recover, match)

# Other parts and their checks

- evidence-1: checks recover, match
- evidence-2: checks rotate, remove, grant, m1, m2, m3
- justification: checks recover, match, rotate, grant
- action: checks rotate, remove, grant
- pattern PQ-17, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] recover: the signature is recovered with ECDSA
    {"source": "0x12fbf44662db95e8b9e40053766cef0c1c9cea14", "file": "contracts/Rewards.sol", "line": 327, "has": "address signer = ECDSA.recover(signedHash, signature);"}
    found: contracts/Rewards.sol lines 327-327: address signer = ECDSA.recover(signedHash, signature);
- [ok] match: the recovered address must be a whitelisted signer
    {"source": "0x12fbf44662db95e8b9e40053766cef0c1c9cea14", "file": "contracts/Rewards.sol", "line": 330, "has": "if (whitelistSigners[signer] && !usedSignatures[signature]) {"}
    found: contracts/Rewards.sol lines 330-330: if (whitelistSigners[signer] && !usedSignatures[signature]) {
- [ok] withdraw: a withdrawal checks the signature first
    {"source": "0x12fbf44662db95e8b9e40053766cef0c1c9cea14", "file": "contracts/Rewards.sol", "line": 185, "has": "signatureCheck(questId, _msgSender(), tokenAddress, tokenIds, amounts, nonce, expiration, \"withdrawERC20\", signature);"}
    found: contracts/Rewards.sol lines 185-185: signatureCheck(questId, _msgSender(), tokenAddress, tokenIds, amounts, nonce, expiration, "withdrawERC20", signature);
- [ok] deposit: a deposit checks the signature first
    {"source": "0x12fbf44662db95e8b9e40053766cef0c1c9cea14", "file": "contracts/Rewards.sol", "line": 89, "has": "signatureCheck(questId, _msgSender(), tokenAddress, tokenIds, amounts, nonce, expiration, \"depositERC20\", signature);"}
    found: contracts/Rewards.sol lines 89-89: signatureCheck(questId, _msgSender(), tokenAddress, tokenIds, amounts, nonce, expiration, "depositERC20", signature);
- [ok] rotate: a manager adds a signer
    {"source": "0x12fbf44662db95e8b9e40053766cef0c1c9cea14", "file": "contracts/Rewards.sol", "lines": [289, 291], "has": "function addWhitelistSigner(address _signer) external onlyRole(MANAGER_ROLE) {"}
    found: contracts/Rewards.sol lines 289-291: function addWhitelistSigner(address _signer) external onlyRole(MANAGER_ROLE) { _addWhitelistSigner(_signer); }
- [ok] remove: a manager removes a signer
    {"source": "0x12fbf44662db95e8b9e40053766cef0c1c9cea14", "file": "contracts/Rewards.sol", "lines": [293, 295], "has": "function removeWhitelistSigner(address signer) external onlyRole(MANAGER_ROLE) {"}
    found: contracts/Rewards.sol lines 293-295: function removeWhitelistSigner(address signer) external onlyRole(MANAGER_ROLE) { _removeWhitelistSigner(signer); }
- [ok] grant: every signer added also gets the manager role
    {"source": "0x12fbf44662db95e8b9e40053766cef0c1c9cea14", "file": "contracts/Rewards.sol", "line": 301, "has": "_grantRole(MANAGER_ROLE, _signer);"}
    found: contracts/Rewards.sol lines 301-301: _grantRole(MANAGER_ROLE, _signer);
- [ok] s1: 0x5719...3e4a is a signer
    {"call": "0x12fbf44662db95e8b9e40053766cef0c1c9cea14", "fn": "whitelistSigners(address)(bool)", "args": ["0x571924bedd3a110c86d7d28b97922b2ad83c3e4a"], "is": true}
    found: True
- [ok] s2: 0x902c...c1af is a signer
    {"call": "0x12fbf44662db95e8b9e40053766cef0c1c9cea14", "fn": "whitelistSigners(address)(bool)", "args": ["0x902c2ba9e697a7e3a71dac588b57eb6f37b2c1af"], "is": true}
    found: True
- [ok] s3: 0x4d1e...6d5c is a signer
    {"call": "0x12fbf44662db95e8b9e40053766cef0c1c9cea14", "fn": "whitelistSigners(address)(bool)", "args": ["0x4d1e1099c9f332647ac8fea8463d85e847cd6d5c"], "is": true}
    found: True
- [ok] m1: 0x5719...3e4a holds the manager role
    {"call": "0x12fbf44662db95e8b9e40053766cef0c1c9cea14", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08", "0x571924bedd3a110c86d7d28b97922b2ad83c3e4a"], "is": true}
    found: True
- [ok] m2: 0x902c...c1af holds the manager role
    {"call": "0x12fbf44662db95e8b9e40053766cef0c1c9cea14", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08", "0x902c2ba9e697a7e3a71dac588b57eb6f37b2c1af"], "is": true}
    found: True
- [ok] m3: 0x4d1e...6d5c holds the manager role
    {"call": "0x12fbf44662db95e8b9e40053766cef0c1c9cea14", "fn": "hasRole(bytes32,address)(bool)", "args": ["0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08", "0x4d1e1099c9f332647ac8fea8463d85e847cd6d5c"], "is": true}
    found: True
- [ok] c1: this signer has no code
    {"code": "0x571924bedd3a110c86d7d28b97922b2ad83c3e4a", "is": "empty"}
    found: empty, 0 bytes
- [ok] c2: this signer has no code
    {"code": "0x902c2ba9e697a7e3a71dac588b57eb6f37b2c1af", "is": "empty"}
    found: empty, 0 bytes
- [ok] c3: this signer is a Safe 1.3.0, a contract with real code
    {"call": "0x4d1e1099c9f332647ac8fea8463d85e847cd6d5c", "fn": "VERSION()(string)", "is": "1.3.0"}
    found: 1.3.0
- [ok] paused: the contract is not paused at the block
    {"call": "0x12fbf44662db95e8b9e40053766cef0c1c9cea14", "fn": "paused()(bool)", "is": false}
    found: False
- [ok] added: the constructor whitelisted three signers at deployment
    {"logs": "0x12fbf44662db95e8b9e40053766cef0c1c9cea14", "topic": "0xa5d501ce281a3d4bc9e42f4423f9f117dcd0ea4d09ebcd151b60fb5daeab8fd0", "from": 20403473, "to": 20403473, "count": 3}
    found: 3 logs in blocks 20,403,473 to 20,403,473, the last in block 20,403,473
