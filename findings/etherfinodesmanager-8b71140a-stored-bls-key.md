---
id: etherfinodesmanager-8b71140a-stored-bls-key
format: 2
title: EtherFiNodesManager cannot exit or consolidate validators by their new keys
status: confirmed
severity: LOW
justification: Execution-layer exits and consolidations stop at the fork; the operating multisig can link the new keys.
category: breaks-at-activation
pattern: PQ-25
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8b71140ad2e5d1e7018d2a7f8a288bd3cd38916f"
  name: "EtherFiNodesManager"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8b71140ad2e5d1e7018d2a7f8a288bd3cd38916f#code
  proxy_of: "0x020016fa077515451975712595eb3e984907ad3b"
  copies: 2
  family: '0xfe30521487dc888ff8a614bd729f4c5c5d5da2b29190a44276dfe0d786a9c295'
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Before the fork, link each validator's new key to its node, or upgrade the lookup to the new key format.
evidence_level: source
checks:
- id: hash
  source: '0x020016fa077515451975712595eb3e984907ad3b'
  file: src/staking/EtherFiNodesManager.sol
  line: 633
  has: 'return sha256(abi.encodePacked(pubkey, bytes16(0)));'
  says: the manager keys validators by the SSZ hash of a 48-byte key
  for:
  - what
  - evidence-1
- id: map
  source: '0x020016fa077515451975712595eb3e984907ad3b'
  file: src/staking/EtherFiNodesManager.sol
  line: 34
  has: 'mapping(bytes32 => IEtherFiNode) public etherFiNodeFromPubkeyHash;'
  says: each key hash maps to the ether.fi node that owns the validator
  for:
  - what
- id: withdraw-lookup
  source: '0x020016fa077515451975712595eb3e984907ad3b'
  file: src/staking/EtherFiNodesManager.sol
  line: 247
  has: 'IEtherFiNode node = etherFiNodeFromPubkeyHash[pubKeyHash];'
  says: an execution-layer withdrawal request finds its node by the key's hash
  for:
  - what
  - evidence-1
- id: consolidate-lookup
  source: '0x020016fa077515451975712595eb3e984907ad3b'
  file: src/staking/EtherFiNodesManager.sol
  line: 307
  has: 'IEtherFiNode node = etherFiNodeFromPubkeyHash[pubKeyHash];'
  says: a consolidation request finds its node the same way
  for:
  - what
  - evidence-1
- id: unknown-reverts
  source: '0x020016fa077515451975712595eb3e984907ad3b'
  file: src/staking/EtherFiNodesManager.sol
  line: 664
  has: 'address pod = address(IEtherFiNode(node).getEigenPod());'
  says: a key with no linked node makes the call to address zero revert
  for:
  - what
- id: relink
  source: '0x020016fa077515451975712595eb3e984907ad3b'
  file: src/staking/EtherFiNodesManager.sol
  line: 393
  has: 'function linkLegacyValidatorIds(uint256[] calldata validatorIds, bytes[] calldata pubkeys) external onlyOperatingMultisig {'
  says: the operating multisig can link further keys to existing nodes
  for:
  - justification
  - action
- id: link-at-registration
  source: '0x020016fa077515451975712595eb3e984907ad3b'
  file: src/staking/EtherFiNodesManager.sol
  line: 371
  has: 'function linkPubkeyToNode(bytes calldata pubkey, address nodeAddress, uint256 legacyId) external whenNotPaused {'
  says: the staking manager links each new validator's key to its node
  for:
  - notes
- id: role-registry
  call: '0x8b71140ad2e5d1e7018d2a7f8a288bd3cd38916f'
  fn: roleRegistry()(address)
  is: '0x62247d29b4b9becf4bb73e0c722cf6445cfc7ce9'
  says: the manager's roles come from this registry
  for:
  - notes
- id: role-owner
  call: '0x62247d29b4b9becf4bb73e0c722cf6445cfc7ce9'
  fn: owner()(address)
  is: '0x9f26d4c958fd811a1f59b01b86be7dffc9d20761'
  says: this address owns the role registry
  for:
  - justification
  - notes
- id: spec-withdrawal
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-process_withdrawal_request
  says: under EIP-8530 the consensus layer ignores a withdrawal request naming a BLS key and matches others by the key after 16 zero bytes
  for:
  - evidence-2
- id: spec-consolidation
  ref: https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-process_consolidation_request
  says: and ignores a consolidation request that names a BLS key
  for:
  - evidence-2
- id: executor
  source: '0x020016fa077515451975712595eb3e984907ad3b'
  file: src/staking/EtherFiNodesManager.sol
  line: 239
  has: onlyExecutorOperations
  says: withdrawal requests are for the executor role
  for:
  - notes
- id: consolidate-executor
  source: '0x020016fa077515451975712595eb3e984907ad3b'
  file: src/staking/EtherFiNodesManager.sol
  line: 298
  has: onlyExecutorOperations
  says: and so are consolidation requests
  for:
  - notes
- id: upgrade-timelock
  source: '0x020016fa077515451975712595eb3e984907ad3b'
  file: src/staking/EtherFiNodesManager.sol
  line: 585
  has: onlyUpgradeTimelock
  says: an upgrade needs the upgrade timelock
  for:
  - notes
- id: pod-enforces
  source: '0x020016fa077515451975712595eb3e984907ad3b'
  file: src/staking/EtherFiNodesManager.sol
  lines:
  - 252
  - 253
  has: pod already enforces this itself
  says: a live EigenPod checks the request against its own validator set
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a289a5-4138-754c-b44c-b2839a844950, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: requests find their node by sha256 of a stored 48-byte key (247, 307, 633) and revert for an unlinked key (664); the pq spec drops legacy keys; the multisig can link new ones (393)"
  claims: "6978fe934a2888f148167823a406831f788662b5cf7545579108389a425ff4d2"
- who: "T-01a291f8-0423-71c9-ada6-7ab690428239, Z.ai GLM"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The key-lookup and request-path claims hold at the block (manager source, role reads and the upgrade-timelock re-read); the proxy_of re-read unchanged."
  claims: "6fead670dc0df2226df473bf1205e079c4de90a3022a6320fd3e886f93f95fe4"
related:
- eigenpod-da3a73f0-bls-validator-format
---

## What happens

This node manager sends validators' exit and consolidation requests for its nodes, finding each node by the hash of the validator's stored 48-byte BLS key. After EIP-8530 the chain ignores requests that name a BLS key, and a request with the new key finds no node and reverts.

## Evidence

- The [manager](https://etherscan.io/address/0x020016fa077515451975712595eb3e984907ad3b#code) finds a request's node by sha256 of the 48-byte key, and reverts for a key it never linked.
- Under [EIP-8530](https://github.com/ethereum/consensus-specs/blob/901d0903e7f59fba1243f9ad3bd8e2d490560360/specs/_features/pq/beacon-chain.md#modified-process_withdrawal_request) the consensus layer drops withdrawal and consolidation requests that name a BLS key.

## Reviewer notes

### Mechanism

requestExecutionLayerTriggeredWithdrawal (line 239) and requestConsolidation (line 298), both for the executor role, compute calculateValidatorPubkeyHash (sha256(pubkey ‖ bytes16(0)) over exactly 48 bytes, lines 631-633) of the first request's key and read etherFiNodeFromPubkeyHash (lines 246-247, 306-307); the node then sends the requests through its EigenPod, or itself when it has none (lines 663-665). The map was filled with the validators' BLS keys at registration (linkPubkeyToNode) or by the multisig (linkLegacyValidatorIds, line 393). Under the pq feature, process_withdrawal_request and process_consolidation_request return at once for a legacy key (is_legacy_pubkey: the first 16 bytes are not zero), and match other requests on the 32 bytes after the zero prefix. So a request with the stored BLS key does nothing on the consensus layer, and a request with the new key misses the map: node is address zero and the call to its getEigenPod reverts (line 664). The operating multisig can link the new 48-byte form of each key to its node without an upgrade; The role registry, owned by 0x9f26d4c958fd811a1f59b01b86be7dffc9d20761, grants the multisig role; an upgrade needs the upgrade timelock (line 585). A node with a live EigenPod is also checked by the pod against its own validator set (lines 252-253), which EigenLayer's own fork update has to cover.

### Checks

- eth_getCode at block 26,660,000: 845 bytes
- EIP-1967 implementation slot at block 26,660,000: 0x020016fa077515451975712595eb3e984907ad3b
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,660,000: no answer
- the verified source of 0x020016fa077515451975712595eb3e984907ad3b can upgrade: _authorizeUpgrade in EtherFiNodesManager does not always revert
- Sourcify/Blockscout/Routescan for 0x8b71140ad2e5d1e7018d2a7f8a288bd3cd38916f: verified, name UUPSProxy
- Sourcify/Blockscout/Routescan for 0x020016fa077515451975712595eb3e984907ad3b: verified, name EtherFiNodesManager
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- Read the verified source on Etherscan. Texts: EIP-8530 at ethereum/EIPs 94433ac718cc93de3a0cc1ce674c019ccd4d1d5f; consensus-specs specs/_features/pq at 901d0903e7f59fba1243f9ad3bd8e2d490560360 (pq branch).

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-19: judgment written for issue #3679.
- 2026-12-19: #3734: confirmed by a second reader.
