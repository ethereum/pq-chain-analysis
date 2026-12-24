---
id: hybriddelegator-64c3edf7-rotate-signer-before-migrating
format: 2
title: Smart account owner must add a passkey or new owner before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x64c3edf7730b55bd55f9181b2f0bc5bf52f23faa'
  name: HybridDeleGator
  code: verified
  code_url: https://etherscan.io/address/0x48dbe696a4d990079e039489ba2053b36e8ffec4#code
  proxy_of: '0x48dbe696a4d990079e039489ba2053b36e8ffec4'
  copies: 123
  family: 9a2ecd67cd24bbce56e848017f4b3b18
  upgradeable: 'yes'
  admin: '0xa0cce1b4511a227587519a47de83c71af56f2c86'
value:
  usd: 145
  whose: users
  basis: held
activity:
  txs_90d: 5
impact: funds-locked
action: Set a new owner or add a passkey with updateSigners or addKey before moving the owner key's account to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x48dbe696a4d990079e039489ba2053b36e8ffec4'
  file: src/HybridDeleGator.sol
  line: 372
  has: if (ECDSA.recover(_hash, _signature) == owner()) return ERC1271Lib.EIP1271_MAGIC_VALUE;
  says: a 65-byte signature is valid only if ECDSA recovers the owner
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x48dbe696a4d990079e039489ba2053b36e8ffec4'
  file: src/HybridDeleGator.sol
  lines:
  - 218
  - 227
  has: _updateSigners(_owner, _keyIds, _xValues, _yValues, true);
  says: updateSigners replaces the owner and the passkeys
  for:
  - action
  - evidence-2
  - justification
- id: addkey
  source: '0x48dbe696a4d990079e039489ba2053b36e8ffec4'
  file: src/HybridDeleGator.sol
  line: 149
  has: function addKey(string calldata _keyId, uint256 _x, uint256 _y) external onlyEntryPointOrSelf
  says: addKey adds a passkey, through the entry point or the account itself
  for:
  - action
- id: selfonly
  source: '0x48dbe696a4d990079e039489ba2053b36e8ffec4'
  file: src/DeleGatorCore.sol
  line: 107
  has: if (msg.sender != address(entryPoint) && msg.sender != address(this)) revert NotEntryPointOrSelf();
  says: setters answer only the entry point or the account itself
  for:
  - action
  - evidence-2
- id: exec
  source: '0x48dbe696a4d990079e039489ba2053b36e8ffec4'
  file: src/DeleGatorCore.sol
  line: 177
  has: function execute(Execution calldata _execution) external payable onlyEntryPoint
  says: execute answers only the entry point
  for:
  - what
- id: entry
  call: '0x64c3edf7730b55bd55f9181b2f0bc5bf52f23faa'
  fn: entryPoint()(address)
  args: []
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the account's entry point is ERC-4337 EntryPoint v0.7
  for:
  - what
- id: owner
  call: '0x64c3edf7730b55bd55f9181b2f0bc5bf52f23faa'
  fn: owner()(address)
  args: []
  is: '0xa0cce1b4511a227587519a47de83c71af56f2c86'
  says: the owner at the block
  for:
  - what
- id: ownercode
  code: '0xa0cce1b4511a227587519a47de83c71af56f2c86'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: nokeys
  call: '0x64c3edf7730b55bd55f9181b2f0bc5bf52f23faa'
  fn: getKeyIdHashesCount()(uint256)
  args: []
  is: '0'
  says: no passkey is set
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x64c3edf7730b55bd55f9181b2f0bc5bf52f23faa'
  is: '40736399466516625'
  says: the account holds about 0.04 ETH
  for:
  - what
  - whose
- id: validate-sel
  bytecode: '0x48dbe696a4d990079e039489ba2053b36e8ffec4'
  has: '19822f7c'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-64c3edf7, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HybridDeleGator proxy (implementation 0x48dbe696, verified): validateUserOp and isValidSignature
    accept a 65-byte signature only if ECDSA recovers the owner (no ERC-1271), and no P256 passkey is stored; execute
    and the setters take calls only from the entry point or the account, so if the owner''s account takes real code
    nothing can sign and its 0.0407 ETH and tokens are stuck: impact funds-locked. The owner can first addKey, updateSigners
    or transferOwnership. Re-rated from LOW to INFORMATIONAL PQ-17. The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by passing checks: 65-byte signatures must ECDSA-recover owner(), an EOA, with no passkey set, and updateSigners/addKey let the owner rotate first; INFORMATIONAL PQ-17 migration notice with funds-locked impact follows the rules."
  claims: "61b9ce0b2eed61d4d37f2a402d17f07d3a8e6e3ff0c7ef6b052f4e5d683bb615"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "8b84f2737f73c16a4739aedba5a86c452ac2bc84eac6a315984e7db9abe2aae2"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery with EntryPoint as caller and the owner separate; unfixed no-vouch holds; whose users backed by eth check."
  claims: "a7a23e43858b577edb6d74ab7bbc5817f85c84c978c14bc90405cf23ae710889"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.7 itself; its own wallet runs first in that transaction and vouches for its signature."
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "c865a8c1b438a64d2dd026b7633e61f7a52d27989ec324cc05539aa21432d799"
related: []
---

## What happens

This smart account accepts a 65-byte signature only if ECDSA recovers its owner; no passkey is set, and execute answers only the EntryPoint. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7 and vouch first; a wallet that can't vouch leaves the ETH stuck.

## Evidence

- [_isValidSignature](https://etherscan.io/address/0x48dbe696a4d990079e039489ba2053b36e8ffec4#code) compares the ECDSA-recovered address with owner() for 65-byte signatures.
- [updateSigners](https://etherscan.io/address/0x48dbe696a4d990079e039489ba2053b36e8ffec4#code) replaces the owner and passkeys, callable through the entry point or the account itself.

## Reviewer notes

### Mechanism

validateUserOp and isValidSignature call _isValidSignature (HybridDeleGator.sol 369-389): a 65-byte signature must ECDSA-recover to owner(); longer ones are P256/WebAuthn signatures of stored keys. At the block owner() is an EOA (no code) and getKeyIdHashesCount() is 0, so the owner's ECDSA key is the account's only signer. execute (DeleGatorCore 177, 188) is onlyEntryPoint; updateSigners, addKey, transferOwnership and upgrades are onlyEntryPointOrSelf (modifier lines 106-107), so each needs a user operation signed by the owner. If the owner's account takes real code, ecrecover returns nothing under EIP-8151 and no signature validates, locking the account's ETH and tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 123 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: _isValidSignature only compares the recovered address with owner() (line 372).
- Ruled out: a direct call by the owner: execute is onlyEntryPoint and setters are onlyEntryPointOrSelf, so the owner's address cannot act directly.
- Ruled out: fixed gas: ECDSA.recover uses the ecrecover precompile with all gas (OpenZeppelin).
- Ruled out: unused code: the address is an initialized proxy with an owner set and recent user operations.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
