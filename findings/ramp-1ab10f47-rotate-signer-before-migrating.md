---
id: ramp-1ab10f47-rotate-signer-before-migrating
format: 2
title: Ramp stops delivering messages if its oracle nodes move to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless oracle nodes move to real code, and the owner can replace their keys first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1ab10f471fb3b853a630315b6a804e07dd1636c6'
  name: Ramp
  code: verified
  code_url: https://etherscan.io/address/0xb9635eaa3c29c4678c5bd80d0b93e2a09432291f#code
  proxy_of: '0xb9635eaa3c29c4678c5bd80d0b93e2a09432291f'
  copies: 1
  upgradeable: 'yes'
  admin: '0x016678770ddcd3b3ff984dbc7a00229fef195d18'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace any oracle node key with updateOracleNodes before that node's account moves to real code.
evidence_level: source
checks:
- id: impl
  call: '0x1ab10f471fb3b853a630315b6a804e07dd1636c6'
  fn: implementation()(address)
  is: '0xb9635eaa3c29c4678c5bd80d0b93e2a09432291f'
  says: the proxy points at the RampImplementation code
  for:
  - evidence-1
  - proxy_of
- id: fallback
  source: '0x1ab10f471fb3b853a630315b6a804e07dd1636c6'
  file: contracts/Ramp.sol
  line: 35
  has: (bool success, ) = _implementation.delegatecall(msg.data);
  says: every other call runs the implementation's code in this address's state
  for:
  - evidence-1
  - proxy_of
- id: upgrade
  source: '0x1ab10f471fb3b853a630315b6a804e07dd1636c6'
  file: contracts/Proxy.sol
  line: 15
  has: function updateImplementation(address _newImplementation) public onlyOwner {
  says: the owner can replace the implementation
  for:
  - evidence-2
  - upgradeable
- id: ecdsa
  source: '0xb9635eaa3c29c4678c5bd80d0b93e2a09432291f'
  file: contracts/RampImplementation.sol
  line: 324
  has: address recoveredSigner = ECDSA.recover(reportHash, signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xb9635eaa3c29c4678c5bd80d0b93e2a09432291f'
  file: contracts/RampImplementation.sol
  lines:
  - 330
  - 332
  has: if (!isOracleNode[recoveredSigner]) {
  says: a recovered address that is not a stored oracle node makes the call revert
  for:
  - evidence-1
  - what
- id: need
  source: '0xb9635eaa3c29c4678c5bd80d0b93e2a09432291f'
  file: contracts/RampImplementation.sol
  lines:
  - 317
  - 320
  has: signatures.length >= signatureThreshold,
  says: at least signatureThreshold signatures are required
  for:
  - what
- id: threshold
  call: '0x1ab10f471fb3b853a630315b6a804e07dd1636c6'
  fn: signatureThreshold()(uint256)
  is: '4'
  says: 4 signatures are required at the block
  for:
  - what
- id: nodes
  call: '0x1ab10f471fb3b853a630315b6a804e07dd1636c6'
  fn: getOracleNodes()(address[])
  is:
  - '0x4e8074d0042ee065b10c4fe5a1b55f6d4f85ef55'
  - '0x8533c082f2fe5058673cf49bd1a138303c9e2ffa'
  - '0x5974a9f3a07126b7d6f689fa70b96d9e60888eb6'
  - '0xb0d070266551f162eda1ee0884794bf93de4053b'
  - '0x9fc4f8e1a1bae375d1bce754ee409655d1920765'
  - '0xa846ecb7ec784eb665c0fa6aaac908fa21a9d144'
  says: six oracle nodes are stored
  for:
  - what
- id: rotate
  source: '0xb9635eaa3c29c4678c5bd80d0b93e2a09432291f'
  file: contracts/RampImplementation.sol
  lines:
  - 134
  - 137
  has: function updateOracleNodes(
  says: the owner-only updateOracleNodes replaces the oracle node set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x1ab10f471fb3b853a630315b6a804e07dd1636c6'
  fn: owner()(address)
  is: '0x016678770ddcd3b3ff984dbc7a00229fef195d18'
  says: the owner that can replace the nodes and the code
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: owner-eoa
  nonce: '0x016678770ddcd3b3ff984dbc7a00229fef195d18'
  is: 9
  says: the owner is an account that has sent 9 transactions
  for:
  - evidence-2
- id: node1-code
  code: '0x4e8074d0042ee065b10c4fe5a1b55f6d4f85ef55'
  is: empty
  says: oracle node 1 is an account without code
  for:
  - notes
- id: node2-code
  code: '0x8533c082f2fe5058673cf49bd1a138303c9e2ffa'
  is: empty
  says: oracle node 2 is an account without code
  for:
  - notes
- id: node3-code
  code: '0x5974a9f3a07126b7d6f689fa70b96d9e60888eb6'
  is: empty
  says: oracle node 3 is an account without code
  for:
  - notes
- id: node4-code
  code: '0xb0d070266551f162eda1ee0884794bf93de4053b'
  is: empty
  says: oracle node 4 is an account without code
  for:
  - notes
- id: node5-code
  code: '0x9fc4f8e1a1bae375d1bce754ee409655d1920765'
  is: empty
  says: oracle node 5 is an account without code
  for:
  - notes
- id: node6-code
  code: '0xa846ecb7ec784eb665c0fa6aaac908fa21a9d144'
  is: empty
  says: oracle node 6 is an account without code
  for:
  - notes
- id: chain
  call: '0x1ab10f471fb3b853a630315b6a804e07dd1636c6'
  fn: authorizedSourceChainIdList(uint256)(bool)
  args:
  - '9992731'
  is: 'true'
  says: source chain 9992731 is whitelisted, so reports from it can be delivered
  for:
  - notes
- id: epoch
  call: '0x1ab10f471fb3b853a630315b6a804e07dd1636c6'
  fn: epoch()(uint256)
  is: '2188'
  says: the contract has sent 2,188 requests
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
- who: r-1ab10f47, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Ramp proxy running 0xb9635eaa''s code: messages need 4 ECDSA signatures from 6 stored oracle nodes;
    the live owner (codeless, nonce 9) can replace nodes with updateOracleNodes. No ERC-1271, no fixed gas. INFORMATIONAL
    PQ-17. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: transmit's _validateSignatures (RampImplementation.sol:313-336) needs 4 ECDSA sigs from isOracleNode, no ERC-1271; owner-only updateOracleNodes rotates; threshold 4, 6 EOA nodes"
  claims: "e6bfdccf27769fc67c4d07b173ee8af2e4266a7c91f0d424e48a0c2213180e2b"
related: []
---

## What happens

This contract delivers a cross-chain message only when at least 4 of its 6 oracle nodes sign it with ECDSA. A node whose account takes real code no longer counts; an EIP-7702 delegation keeps working. If more than two do so, delivery stops until the owner replaces the nodes.

## Evidence

- The [verified code](https://etherscan.io/address/0xb9635eaa3c29c4678c5bd80d0b93e2a09432291f#code) this address runs recovers each signature with ECDSA and reverts unless it is from a stored oracle node.
- The [owner](https://etherscan.io/address/0x016678770ddcd3b3ff984dbc7a00229fef195d18) can replace the node set with updateOracleNodes, and can also replace the code itself.

## Reviewer notes

### Mechanism

The address is a custom proxy (Ramp) that keeps its implementation in storage slot 1 and delegates every other call to it (fallback). RampImplementation.transmit, callable only by an oracle node, builds an EIP-712 hash of the report, then _validateSignatures requires at least signatureThreshold signatures, recovers each with OpenZeppelin ECDSA.recover, rejects duplicates and reverts with 'invalid signer' unless isOracleNode is true for the recovered address; the report is then forwarded to the receiver router. _updateOracleNodes, reached from the owner-only updateOracleNodes, replaces the set and sets the threshold to (n+1)/2+1: 4 for the 6 stored nodes. A node that moves to real code can still call transmit as sender, but its signature no longer recovers, so delivery needs 4 of the remaining nodes. The owner (an EOA with nonce 9) can also point the proxy at new code with updateImplementation.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for nodes with code: _validateSignatures has none (lines 313-336).
- Ruled out: a key already unset or already a contract: all six stored nodes are accounts without code and with sent transactions at the block.
- Ruled out: a closed path: the contract is initialized, source chain 9992731 is whitelisted and the epoch counter stands at 2,188, so the message path is in use.
- Ruled out: a fixed gas amount: ECDSA.recover calls the precompile through Solidity's ecrecover with all remaining gas. The study's notes mention a replay of the family sent here; it is not in this dossier and was not read, so any sender-gas-limit effect is left to a separate card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
