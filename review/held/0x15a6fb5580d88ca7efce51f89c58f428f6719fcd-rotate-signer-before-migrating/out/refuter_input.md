# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Account owners who move to real code lose signing for their accounts

Contract: PersonalAccountRegistry 0x15a6fb5580d88ca7efce51f89c58f428f6719fcd
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 0 transactions in 90 days
Upgradeable: not established
Code: verified (https://etherscan.io/address/0x15a6fb5580d88ca7efce51f89c58f428f6719fcd#code)

Why this severity: Breaks only if an owner moves to real code; direct calls stay open and another owner key can be added.

What happens: Each personal account answers signature checks by asking this registry whether an ECDSA signature recovers to one of its owners. An owner whose account takes real code stops passing; an EIP-7702 delegation keeps working, and direct calls stay open. No account has been deployed through it yet.

What the team can do: Tell account owners to add another owner key with addAccountOwner before moving their own account to real code.

Evidence:
- [isValidAccountSignature](https://etherscan.io/address/0x15a6fb5580d88ca7efce51f89c58f428f6719fcd#code) recovers the signer with ECDSA and accepts it only if it is a current owner of the account.
- [executeAccountTransaction](https://etherscan.io/address/0x15a6fb5580d88ca7efce51f89c58f428f6719fcd#code) lets a current owner act for the account by calling it directly, with no signature.

# Sentences of What happens

- what-1: Each personal account answers signature checks by asking this registry whether an ECDSA signature recovers to one of its owners.  (checks: impl1271, rec, owner)
- what-2: An owner whose account takes real code stops passing; an EIP-7702 delegation keeps working, and direct calls stay open.  (checks: rec, direct, sender)
- what-3: No account has been deployed through it yet.  (checks: nonce, deploy)

# Other parts and their checks

- evidence-1: checks rec, ecr, owner
- evidence-2: checks direct, sender
- justification: checks rec, direct, sender, add
- action: checks add, sender
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] rec: isValidAccountSignature recovers the signer with ECDSA and checks it as an account owner
    {"source": "0x15a6fb5580d88ca7efce51f89c58f428f6719fcd", "file": "src/personal/PersonalAccountRegistry.sol", "lines": [386, 389], "has": "messageHash.recoverAddress(signature)"}
    found: src/personal/PersonalAccountRegistry.sol lines 386-389: return _verifyAccountOwner( account, messageHash.recoverAddress(signature) );
- [ok] ecr: recoverAddress is a plain ecrecover
    {"source": "0x15a6fb5580d88ca7efce51f89c58f428f6719fcd", "file": "src/common/libs/SignatureLib.sol", "line": 39, "has": "ecrecover(messageHash, v, r, s)"}
    found: src/common/libs/SignatureLib.sol lines 39-39: result = ecrecover(messageHash, v, r, s);
- [ok] owner: the recovered address counts only as a current stored owner, or the salt owner before any owner is stored
    {"source": "0x15a6fb5580d88ca7efce51f89c58f428f6719fcd", "file": "src/personal/PersonalAccountRegistry.sol", "lines": [498, 502], "has": "result = accounts[account].owners[owner].removedAtBlockNumber == 0;"}
    found: src/personal/PersonalAccountRegistry.sol lines 498-502: if (accounts[account].owners[owner].added) { result = accounts[account].owners[owner].removedAtBlockNumber == 0; } else 
- [ok] impl1271: the account's ERC-1271 answer is the registry's verdict
    {"source": "0x15a6fb5580d88ca7efce51f89c58f428f6719fcd", "file": "src/common/account/AccountImplementationV1.sol", "line": 73, "has": "return AccountRegistry(registry).isValidAccountSignature(address(this), messageHash, signature)"}
    found: src/common/account/AccountImplementationV1.sol lines 73-73: return AccountRegistry(registry).isValidAccountSignature(address(this), messageHash, signature)
- [ok] direct: executeAccountTransaction runs a call from the account for its owner, authorised by the sender
    {"source": "0x15a6fb5580d88ca7efce51f89c58f428f6719fcd", "file": "src/personal/PersonalAccountRegistry.sol", "lines": [213, 231], "has": "_verifySender(account);"}
    found: src/personal/PersonalAccountRegistry.sol lines 213-231: function executeAccountTransaction( address account, address to, uint256 value, bytes calldata data ) external { _verify
- [ok] sender: _verifySender accepts the calling owner (msg.sender or the Gateway's sender), with no signature
    {"source": "0x15a6fb5580d88ca7efce51f89c58f428f6719fcd", "file": "src/personal/PersonalAccountRegistry.sol", "lines": [423, 428], "has": "address sender = _getContextSender();"}
    found: src/personal/PersonalAccountRegistry.sol lines 423-428: address sender = _getContextSender(); if (accounts[account].owners[sender].added) { require( accounts[account].owners[se
- [ok] add: a current owner adds another owner key with addAccountOwner
    {"source": "0x15a6fb5580d88ca7efce51f89c58f428f6719fcd", "file": "src/personal/PersonalAccountRegistry.sol", "lines": [147, 166], "has": "accounts[account].owners[owner].added = true;"}
    found: src/personal/PersonalAccountRegistry.sol lines 147-166: function addAccountOwner( address account, address owner ) external { _verifySender(account); require( owner != address(
- [ok] deploy: accounts are deployed by this contract with CREATE2, which raises its nonce
    {"source": "0x15a6fb5580d88ca7efce51f89c58f428f6719fcd", "file": "src/common/account/AccountController.sol", "line": 153, "has": "address account = address(new Account{salt: salt}("}
    found: src/common/account/AccountController.sol lines 153-153: address account = address(new Account{salt: salt}(
- [ok] nonce: the registry's nonce is still 1: it has created no account
    {"nonce": "0x15a6fb5580d88ca7efce51f89c58f428f6719fcd", "is": 1}
    found: 1
