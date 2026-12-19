---
id: verifier-4d14355c-rotate-signer-before-migrating
format: 2
title: The Verifier's only attester must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the only attester moves its account to real code; replacing it needs a scheduled 86,400-second
  add.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4d14355c3fc905446908d70190eadf36f34db711'
  name: Verifier
  code: verified
  code_url: https://etherscan.io/address/0x1b01666a3a026df6168fa7a1dd13a80238cf862c#code
  proxy_of: '0x1b01666a3a026df6168fa7a1dd13a80238cf862c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Schedule a replacement attester before the key's account takes real code; revoking is immediate, adding
  one waits 86,400 seconds.
evidence_level: source
checks:
- id: attest-fn
  source: '0x1b01666a3a026df6168fa7a1dd13a80238cf862c'
  file: src/Verifier.sol
  lines:
  - 588
  - 590
  has: "function _checkAttestation(bytes32 structHash, bytes calldata signature) private view {\n        address\
    \ signer = ECDSA.recover(_hashTypedDataV4(structHash), signature);\n        require(_verifierStorage.attesters[signer],\
    \ UnauthorizedAttestation(signer));"
  says: the attestation is recovered with ECDSA and must recover to an allowed attester
  for:
  - evidence-1
  - what
- id: attest-transact
  source: '0x1b01666a3a026df6168fa7a1dd13a80238cf862c'
  file: src/Verifier.sol
  line: 285
  has: _checkAttestation(keccak256(abi.encode(TRANSACT_TYPEHASH, s)), request.attestation);
  says: transact requires the attester's signature over its statement
  for:
  - evidence-1
  - what
- id: attest-merge
  source: '0x1b01666a3a026df6168fa7a1dd13a80238cf862c'
  file: src/Verifier.sol
  line: 318
  has: _checkAttestation(_mergeStatement(request), request.attestation);
  says: merge requires the attester's signature over its statement
  for:
  - evidence-1
  - what
- id: recover-reverts
  source: '0x1b01666a3a026df6168fa7a1dd13a80238cf862c'
  file: dependencies/openzeppelin-contracts-5.7.0/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 124
  - 127
  has: "function recover(bytes32 hash, bytes memory signature) internal pure returns (address) {\n        (address\
    \ recovered, RecoverError err, bytes32 errorArg) = tryRecover(hash, signature);\n        _throwError(err, errorArg);"
  says: ECDSA.recover turns a failed recovery into a revert
  for:
  - what
- id: ecrecover-zero
  source: '0x1b01666a3a026df6168fa7a1dd13a80238cf862c'
  file: dependencies/openzeppelin-contracts-5.7.0/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 190
  - 192
  has: "address signer = ecrecover(hash, v, r, s);\n        if (signer == address(0)) {\n            return (address(0),\
    \ RecoverError.InvalidSignature, bytes32(0));"
  says: an ecrecover that returns no address is treated as an invalid signature
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; a 7702 delegation still recovers
  for:
  - justification
  - what
- id: add
  source: '0x1b01666a3a026df6168fa7a1dd13a80238cf862c'
  file: src/Verifier.sol
  lines:
  - 454
  - 456
  has: "function addAttester(address attester) external onlyOwner {\n        require(attester != address(0), ZeroAddress());\n\
    \        _verifierStorage.attesters[attester] = true;"
  says: addAttester is owner-only and adds a key to the attester set
  for:
  - action
  - evidence-3
  - justification
  - what
- id: revoke
  source: '0x1b01666a3a026df6168fa7a1dd13a80238cf862c'
  file: src/Verifier.sol
  lines:
  - 462
  - 463
  has: "function revokeAttester(address attester) external onlyOwner {\n        _verifierStorage.attesters[attester]\
    \ = false;"
  says: revokeAttester is owner-only and removes a key from the attester set
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x4d14355c3fc905446908d70190eadf36f34db711'
  fn: owner()(address)
  is: '0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5'
  says: the owner is 0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5
  for:
  - evidence-3
  - upgradeable
- id: owner-gate
  call: '0x4d14355c3fc905446908d70190eadf36f34db711'
  fn: addAttester(address)()
  args:
  - '0x9b5f2d7b1b9dea4800b56e70d8d2cc420b151aa2'
  from: '0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5'
  is: 0x
  says: a call to addAttester sent from the owner passes the owner check
  for:
  - notes
- id: stranger-gate
  call: '0x4d14355c3fc905446908d70190eadf36f34db711'
  fn: addAttester(address)()
  args:
  - '0x9b5f2d7b1b9dea4800b56e70d8d2cc420b151aa2'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x118cdaa7'
  says: a stranger's call to addAttester reverts with the owner check
  for:
  - notes
- id: paused
  call: '0x4d14355c3fc905446908d70190eadf36f34db711'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - evidence-2
- id: impl
  storage: '0x4d14355c3fc905446908d70190eadf36f34db711'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x1b01666a3a026df6168fa7a1dd13a80238cf862c'
  says: the proxy's implementation slot holds the Verifier
  for:
  - upgradeable
- id: upgrade
  source: '0x1b01666a3a026df6168fa7a1dd13a80238cf862c'
  file: src/Verifier.sol
  line: 717
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: only the owner can upgrade the implementation
  for:
  - upgradeable
- id: signer-code
  code: '0x9b5f2d7b1b9dea4800b56e70d8d2cc420b151aa2'
  is: empty
  says: the attester key has no code at the block
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5'
  is: contract
  says: the owner is a contract, not a zero address
  for:
  - notes
- id: owner-exec
  selector: '0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5'
  fn: execute(address,bytes)
  says: the owner's code carries an execute(address,bytes) function
  for:
  - notes
- id: isattester
  call: '0x4d14355c3fc905446908d70190eadf36f34db711'
  fn: isAttester(address)(bool)
  args:
  - '0x9b5f2d7b1b9dea4800b56e70d8d2cc420b151aa2'
  is: true
  says: the proxy reports the key as an attester at the block
  for:
  - evidence-2
  - what
- id: isattester-fn
  source: '0x1b01666a3a026df6168fa7a1dd13a80238cf862c'
  file: src/Verifier.sol
  lines:
  - 236
  - 237
  has: "function isAttester(address account) external view returns (bool) {\n        return _verifierStorage.attesters[account];"
  says: isAttester reads the attesters mapping
  for:
  - notes
- id: attester-slot
  storage: '0x4d14355c3fc905446908d70190eadf36f34db711'
  slot: '0x7509e90cd626d2cb9093c0518912239bd8f5d2bbe6a37c0d9eeae1290ce30fff'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the attesters mapping in the proxy's storage holds true for that key
  for:
  - evidence-2
- id: rageexit-body
  source: '0x1b01666a3a026df6168fa7a1dd13a80238cf862c'
  file: src/Verifier.sol
  lines:
  - 340
  - 356
  has: "/// @notice Permissionless refund of a burn deposit, provable without the ASP or a proved root.\n    function\
    \ rageExit(RageExitRequest calldata request) external nonReentrant whenNotPaused {\n        uint64 index =\n\
    \            _verifierStorage.ledger.verifySegment(request.checkpointIndex, request.prevHashChain, request.commitments);\n\
    \        uint256[4] calldata deposit = request.commitments[0];\n        (uint32 tag, uint32 tokenId) = Protocol.decode(deposit[0]);\n\
    \        require(tag == Protocol.TRANSFER_TAG, NotATransfer(index));\n        ZERC20 token = _token(tokenId);\n\
    \        _checkField(request.nullifier);\n        _verifyRageExit(request.proof, [request.nullifier, block.chainid,\
    \ index, deposit[2]]);\n\n        _spend(request.nullifier);\n\n        // A committed transfer always has a\
    \ real sender and a non-zero value.\n        address recipient = address(uint160(deposit[1]));\n        token.payOut(recipient,\
    \ deposit[3], false);\n        emit RageExited(msg.sender, tokenId, recipient, deposit[3], request.nullifier);"
  says: the whole rageExit body is permissionless and has no attestation check
  for:
  - what
- id: attester-set
  logs: '0x4d14355c3fc905446908d70190eadf36f34db711'
  topic: '0xe282e8f39d469f44e202567418af903a001092d0eaa89b1070c44d3f01c0db2a'
  from: 26251970
  to: 26252100
  count: 1
  has: '0x0000000000000000000000009b5f2d7b1b9dea4800b56e70d8d2cc420b151aa2'
  says: one AttesterSet at deployment sets this key as allowed
  for:
  - evidence-2
  - justification
  - what
- id: admin-role
  call: '0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - 0
  - '0xF3a6cea206B8da33D67d9C668DbfF3bBCA362E7D'
  is:
  - true
  - 86400
  says: role 0 is held by Safe 0xF3a6cea2 with an 86,400 s delay
  for:
  - action
  - evidence-3
- id: revoke-role
  call: '0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5'
  fn: hasRole(uint64,address)(bool,uint32)
  args:
  - 2
  - '0xF3a6cea206B8da33D67d9C668DbfF3bBCA362E7D'
  is:
  - true
  - 0
  says: role 2 is held by Safe 0xF3a6cea2 with no delay
  for:
  - evidence-3
- id: role-add
  call: '0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x4d14355c3fc905446908d70190eadf36f34db711'
  - '0x02bef847'
  is: 0
  says: addAttester on the proxy resolves to role 0
  for:
  - action
  - evidence-3
- id: role-revoke
  call: '0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x4d14355c3fc905446908d70190eadf36f34db711'
  - '0x206df509'
  is: 2
  says: revokeAttester on the proxy resolves to role 2
  for:
  - action
  - evidence-3
- id: role-upgrade
  call: '0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5'
  fn: getTargetFunctionRole(address,bytes4)(uint64)
  args:
  - '0x4d14355c3fc905446908d70190eadf36f34db711'
  - '0x4f1ef286'
  is: 0
  says: upgradeToAndCall on the proxy resolves to role 0
  for:
  - upgradeable
- id: cancall-add
  call: '0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0xF3a6cea206B8da33D67d9C668DbfF3bBCA362E7D'
  - '0x4d14355c3fc905446908d70190eadf36f34db711'
  - '0x02bef847'
  is:
  - false
  - 86400
  says: the Safe can add an attester only after an 86,400 s scheduled operation
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cancall-revoke
  call: '0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0xF3a6cea206B8da33D67d9C668DbfF3bBCA362E7D'
  - '0x4d14355c3fc905446908d70190eadf36f34db711'
  - '0x206df509'
  is:
  - true
  - 0
  says: the Safe can revoke an attester immediately
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cancall-upgrade
  call: '0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5'
  fn: canCall(address,address,bytes4)(bool,uint32)
  args:
  - '0xF3a6cea206B8da33D67d9C668DbfF3bBCA362E7D'
  - '0x4d14355c3fc905446908d70190eadf36f34db711'
  - '0x4f1ef286'
  is:
  - false
  - 86400
  says: an upgrade waits the same 86,400 s scheduled operation
  for:
  - upgradeable
- id: admin-role-const
  call: '0x5aeaf4f4f8e3692dafc75b63c17230a85969dcd5'
  fn: ADMIN_ROLE()(uint64)
  is: 0
  says: the owner's ADMIN_ROLE constant is 0
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4d14355cr-2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-63, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: author a-4d14355cr + two refuters agree: Verifier proxy, sole attester codeless, rotation is a delayed
    AccessManager action'
- who: "reader-63"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at block 26,438,999: the Verifier proxy needs an ECDSA attestation from its stored attester, the only attester ever set has no code, and rotation is a delayed AccessManager action."
  claims: "99c7ebc857eb4abae44781d9aa696fca2fac1e29cb2221b7ac9a019db8834ef7"
related: []
---

## What happens

Private transfers and merges need an attestation from a key in its attester set. The only attester ever set is one key, so if its account takes real code, transact and merge revert for everyone. The owner can replace it only through a scheduled, day-long operation; rage exit needs no attestation.

## Evidence

- [_checkAttestation](https://etherscan.io/address/0x1b01666a3a026df6168fa7a1dd13a80238cf862c#code) recovers the signer with ECDSA and requires attesters[signer]; transact and merge both call it.
- [The proxy](https://etherscan.io/address/0x4d14355c3fc905446908d70190eadf36f34db711#code) lists 0x9b5f2d7b1b9dea4800b56e70d8d2cc420b151aa2 as the only attester ever set, a key with no code, and is not paused at the block.
- [addAttester and revokeAttester](https://etherscan.io/address/0x1b01666a3a026df6168fa7a1dd13a80238cf862c#code) are owner-only; through the owner's AccessManager, Safe 0xF3a6cea2 can revoke at once but add a key only after an 86,400-second scheduled operation.

## Reviewer notes

### Mechanism

The address is a 122-byte ERC-1967 proxy deployed at block 26,251,970; its EIP-1967 implementation slot holds Verifier 0x1b01666a. transact (Verifier.sol line 285) and merge (line 318) call _checkAttestation (lines 588-590): it recovers the EIP-712 digest with ECDSA.recover and requires attesters[signer]. OpenZeppelin's recover reverts when recovery fails (ECDSA.sol 124-127) and treats ecrecover's zero answer as InvalidSignature (190-192), so under EIP-8151 an attester whose account has real code makes transact and merge revert. From the deployment block to the block, the only AttesterSet log is at 26,252,016, which added 0x9b5f with allowed=true; no other key and no revoke. The owner is the AccessManager 0x5aeaf4: role 0 (ADMIN_ROLE) is held by Safe 0xF3a6cea2 with an 86,400 s delay and gates addAttester and upgradeToAndCall; role 2 gates revokeAttester, which the Safe can call at once. paused() is false. _authorizeUpgrade is onlyOwner (line 717), so an upgrade takes the same delayed role-0 path. rageExit (lines 340-356) has no attestation check. The study rated this LOW; a migration notice is INFORMATIONAL whatever it would lock.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an attester with code: _checkAttestation calls ECDSA.recover and nothing else (lines 588-590).
- Ruled out: a direct-call way for an attester to attest: no function takes a statement without an attester signature.
- Ruled out: a path closed at the block: paused() is false, isAttester returns true for the key, and the owner is a contract with code.
- Ruled out: a second attester: every AttesterSet log from the deployment block 26,251,970 to 26,438,999 was read in 2,000-block requests (94): exactly one, at 26,252,016, allowed=true for 0x9b5f, and no revoke; attester-set re-reads the deployment window.
- Ruled out: a replay: the dossier's study tables hold none for this address, so no transaction is cited and the finding rests on the source and chain reads.
- Ruled out: the separate sender-gas-limits row on this address: it is another issue and does not change this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
