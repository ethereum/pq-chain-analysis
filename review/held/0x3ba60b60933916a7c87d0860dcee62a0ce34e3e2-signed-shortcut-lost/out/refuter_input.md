# The card, as a reader sees it

[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Relayed calls stop for users whose accounts take real code

Contract: ERC2771Forwarder 0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2
Found by: eip-8151-impact · A signed shortcut (a permit, a signed order, a relayed call) stops working for an account with real code; the direct call still works.
Holds in ETH and priced tokens: $0
Activity: 1 transactions in 90 days
Upgradeable: no
Code: verified (https://etherscan.io/address/0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2#code)

Why this severity: Only the relayed path is lost; the user still calls the target contract directly, so nothing is locked.

What happens: This Juicebox forwarder relays a call when the user signs it with ECDSA. It has no owner or pause, and was used in the last 90 days. A user whose account takes real code can no longer sign here; an EIP-7702 delegation keeps working, and the user can still call the target directly.

What the team can do: Tell users to call Juicebox contracts directly, not through signed relayed requests, before moving their accounts to real code.

Evidence:
- [The forwarder](https://etherscan.io/address/0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2#code) recovers the signer with ECDSA only and reverts unless it equals the request's sender.
- [A relayed request](https://etherscan.io/tx/0x63cf351ff284fca148d0d691b8080c2860dbf5366b0d47b627be446b07bb99b9) launched a fund through a contract that trusts this forwarder and also takes direct calls.

# Sentences of What happens

- what-1: This Juicebox forwarder relays a call when the user signs it with ECDSA. It has no owner or pause, and was used in the last 90 days.  (checks: domain, ecdsa, match, noadmin, noproxy, lastuse)
- what-2: A user whose account takes real code can no longer sign here; an EIP-7702 delegation keeps working, and the user can still call the target directly.  (checks: ecdsa, ecr0, revert, direct)

# Other parts and their checks

- evidence-1: checks ecdsa, match, revert
- evidence-2: checks lastuse, launched, trusted, direct
- justification: checks ecdsa, direct
- action: checks direct, trusted, domain
- pattern PQ-19, severity INFORMATIONAL, impact liveness, evidence level source

# The author's checks, as run

- [ok] ecdsa: the request's signer is recovered with ECDSA
    {"source": "0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2", "file": "node_modules/@openzeppelin/contracts/metatx/ERC2771Forwarder.sol", "line": 235, "has": ").tryRecoverCalldata(request.signature);"}
    found: node_modules/@openzeppelin/contracts/metatx/ERC2771Forwarder.sol lines 235-235: ).tryRecoverCalldata(request.signature);
- [ok] match: the recovered address must equal the request's from
    {"source": "0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2", "file": "node_modules/@openzeppelin/contracts/metatx/ERC2771Forwarder.sol", "line": 208, "has": "isValid && recovered == request.from,"}
    found: node_modules/@openzeppelin/contracts/metatx/ERC2771Forwarder.sol lines 208-208: isValid && recovered == request.from,
- [ok] revert: execute reverts when the signer does not match
    {"source": "0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2", "file": "node_modules/@openzeppelin/contracts/metatx/ERC2771Forwarder.sol", "lines": [272, 274], "has": "revert ERC2771ForwarderInvalidSigner(signer, request.from);"}
    found: node_modules/@openzeppelin/contracts/metatx/ERC2771Forwarder.sol lines 272-274: if (!signerMatch) { revert ERC2771ForwarderInvalidSigner(signer, request.from); }
- [ok] ecr0: an empty recovery is reported as an invalid signature
    {"source": "0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2", "file": "node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol", "lines": [190, 192], "has": "if (signer == address(0)) {"}
    found: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol lines 190-192: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature
- [ok] noadmin: the forwarder inherits only EIP712 and Nonces, with no owner or pause
    {"source": "0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2", "file": "node_modules/@openzeppelin/contracts/metatx/ERC2771Forwarder.sol", "line": 51, "has": "contract ERC2771Forwarder is EIP712, Nonces {"}
    found: node_modules/@openzeppelin/contracts/metatx/ERC2771Forwarder.sol lines 51-51: contract ERC2771Forwarder is EIP712, Nonces {
- [ok] noproxy: the EIP-1967 implementation slot is empty
    {"storage": "0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2", "slot": "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc", "is": 0}
    found: 0x0000000000000000000000000000000000000000000000000000000000000000
- [ok] domain: the forwarder's signing domain is named Juicebox
    {"call": "0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2", "fn": "eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])", "is": ["0x0f", "Juicebox", "1", 1, "0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2", "0x0000000000000000000000000000000000000000000000000000000000000000", []]}
    found: 0x0f, Juicebox, 1, 1, 0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2, 0x0000000000000000000000000000000000000000000000000000000000000000, ()
- [ok] lastuse: a relayed request through the forwarder succeeded at block 26,078,669
    {"tx": "0x63cf351ff284fca148d0d691b8080c2860dbf5366b0d47b627be446b07bb99b9", "to": "0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2", "ok": true}
    found: block 26,078,669, to 0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2, succeeded
- [ok] launched: the target logged one fund launch naming the request's signer in that block
    {"logs": "0x19ce092bc3f9662e40c4670c68ff03c8322d0e76", "topic": "0x86a73979b8f80940790e7d278e62a58d0a3e2ae039f0abfea3429204ada79f9b", "from": 26078669, "to": 26078669, "count": 1, "has": "795287b5e75b3ce7d7d2da334bf9557137d5569b"}
    found: 1 logs in blocks 26,078,669 to 26,078,669, the last in block 26,078,669
- [ok] trusted: the target trusts this forwarder
    {"call": "0x19ce092bc3f9662e40c4670c68ff03c8322d0e76", "fn": "isTrustedForwarder(address)(bool)", "args": ["0x3ba60b60933916a7c87d0860dcee62a0ce34e3e2"], "is": true}
    found: True
- [ok] direct: the target takes any caller other than the forwarder as the sender itself
    {"source": "0x19ce092bc3f9662e40c4670c68ff03c8322d0e76", "file": "../../nana-core-v6/node_modules/@openzeppelin/contracts/metatx/ERC2771Context.sol", "lines": [58, 63], "has": "return super._msgSender();"}
    found: ../../nana-core-v6/node_modules/@openzeppelin/contracts/metatx/ERC2771Context.sol lines 58-63: if (calldataLength >= contextSuffixLength && isTrustedForwarder(msg.sender)) { unchecked { return address(bytes20(msg.da
