# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Account owners who move to real code lose signed batches through this gateway

Contract: Gateway 0x54d7fdc2cce45878df9df81a9802e33d29f274e1
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: no
Code: verified (https://etherscan.io/address/0x54d7fdc2cce45878df9df81a9802e33d29f274e1#code)

Why this severity: Breaks only if an owner moves to real code; that owner can still send the same batch directly.

What happens: This gateway runs batches of calls for an account. Anyone can relay a batch an account owner signed with ECDSA, or the owner can send it directly. An owner whose account takes real code loses the signed batch; an EIP-7702 delegation keeps working, and direct sending stays open.

What the team can do: Tell account owners to send batches directly with sendBatchFromAccount before moving their own account to real code.

Evidence:
- [delegateBatch](https://etherscan.io/address/0x54d7fdc2cce45878df9df81a9802e33d29f274e1#code) recovers the sender from an ECDSA signature and runs the batch only if that sender owns the account.
- [sendBatchFromAccount](https://etherscan.io/address/0x54d7fdc2cce45878df9df81a9802e33d29f274e1#code) runs the same batch for an owner who calls it directly, with no signature.

# Sentences of What happens

- what-1: This gateway runs batches of calls for an account.  (checks: send)
- what-2: Anyone can relay a batch an account owner signed with ECDSA, or the owner can send it directly.  (checks: rec, rec2, owner, direct, direct2)
- what-3: An owner whose account takes real code loses the signed batch; an EIP-7702 delegation keeps working, and direct sending stays open.  (checks: rec, ecr, direct2)

# Other parts and their checks

- evidence-1: checks rec, ecr, owner
- evidence-2: checks direct, direct2, owner
- justification: checks rec, ecr, direct, direct2
- action: checks direct, direct2, owner
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] rec: delegateBatch recovers the sender from the signature over the batch
    {"source": "0x54d7fdc2cce45878df9df81a9802e33d29f274e1", "file": "src/gateway/Gateway.sol", "lines": [180, 187], "has": ").recoverAddress(senderSignature);"}
    found: src/gateway/Gateway.sol lines 180-187: address sender = _hashPrimaryTypedData( _hashTypedData( account, nonce, to, data ) ).recoverAddress(senderSignature);
- [ok] rec2: delegateBatchWithGasPrice recovers the sender the same way
    {"source": "0x54d7fdc2cce45878df9df81a9802e33d29f274e1", "file": "src/gateway/Gateway.sol", "lines": [228, 236], "has": ").recoverAddress(senderSignature);"}
    found: src/gateway/Gateway.sol lines 228-236: address sender = _hashPrimaryTypedData( _hashTypedData( account, nonce, to, data, tx.gasprice ) ).recoverAddress(senderS
- [ok] ecr: recoverAddress is a plain ecrecover with no code check
    {"source": "0x54d7fdc2cce45878df9df81a9802e33d29f274e1", "file": "src/common/libs/SignatureLib.sol", "line": 39, "has": "result = ecrecover(messageHash, v, r, s);"}
    found: src/common/libs/SignatureLib.sol lines 39-39: result = ecrecover(messageHash, v, r, s);
- [ok] owner: a sender other than the account must be an owner of it in one of the two registries
    {"source": "0x54d7fdc2cce45878df9df81a9802e33d29f274e1", "file": "src/gateway/Gateway.sol", "lines": [379, 385], "has": "personalAccountRegistry.verifyAccountOwner(account, sender) ||"}
    found: src/gateway/Gateway.sol lines 379-385: if (account != sender) { require( personalAccountRegistry.verifyAccountOwner(account, sender) || externalAccountRegistry
- [ok] send: _sendBatch calls each target of the batch with the account and sender appended
    {"source": "0x54d7fdc2cce45878df9df81a9802e33d29f274e1", "file": "src/gateway/Gateway.sol", "lines": [389, 396], "has": "(succeeded,) = to[i].call(abi.encodePacked(data[i], account, sender));"}
    found: src/gateway/Gateway.sol lines 389-396: for (uint256 i = 0; i < data.length; i++) { require( to[i] != address(0), "Gateway: cannot send to 0x0" ); // solhint-di
- [ok] direct: sendBatchFromAccount is a public function taking an account and a batch, with no signature
    {"source": "0x54d7fdc2cce45878df9df81a9802e33d29f274e1", "file": "src/gateway/Gateway.sol", "lines": [137, 142], "has": "function sendBatchFromAccount("}
    found: src/gateway/Gateway.sol lines 137-142: function sendBatchFromAccount( address account, address[] memory to, bytes[] memory data ) public
- [ok] direct2: sendBatchFromAccount passes the caller as the sender to the same _sendBatch
    {"source": "0x54d7fdc2cce45878df9df81a9802e33d29f274e1", "file": "src/gateway/Gateway.sol", "lines": [144, 149], "has": "msg.sender,"}
    found: src/gateway/Gateway.sol lines 144-149: _sendBatch( account, msg.sender, to, data );
- [ok] preg: the gateway checks owners in PersonalAccountRegistry 0x15a6fb55
    {"call": "0x54d7fdc2cce45878df9df81a9802e33d29f274e1", "fn": "personalAccountRegistry()(address)", "is": "0x15a6fb5580d88ca7efce51f89c58f428f6719fcd"}
    found: 0x15a6fb5580d88ca7efce51f89c58f428f6719fcd
- [ok] init: initialize has run, so the registries cannot be set again
    {"call": "0x54d7fdc2cce45878df9df81a9802e33d29f274e1", "fn": "isInitialized()(bool)", "is": true}
    found: True
