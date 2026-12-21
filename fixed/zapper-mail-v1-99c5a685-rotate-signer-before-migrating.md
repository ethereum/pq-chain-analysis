---
id: zapper-mail-v1-99c5a685-rotate-signer-before-migrating
format: 2
title: 'Zapper_Mail_V1: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Registration is shut: its ENS name is held elsewhere. The holder can give it back; then a signer with code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x99c5a6850030503af95815acbd254baf9633ae3f'
  name: Zapper_Mail_V1
  code: verified
  code_url: https://etherscan.io/address/0x99c5a6850030503af95815acbd254baf9633ae3f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xae45eab1fab28490747a2ad8d515316f6b0321f6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x99c5a6850030503af95815acbd254baf9633ae3f'
  file: contracts/Mail/Signature_Verifier.sol
  line: 46
  has: return recoverSigner(ethSignedMessageHash, signature) == signer;
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x99c5a6850030503af95815acbd254baf9633ae3f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x99c5a6850030503af95815acbd254baf9633ae3f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x99c5a6850030503af95815acbd254baf9633ae3f'
  file: contracts/Mail/Signature_Verifier.sol
  line: 49
  has: function updateSigner
  says: updateSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x99c5a6850030503af95815acbd254baf9633ae3f'
  fn: signer()(address)
  is: '0x31d65d5d908b0c3ec294bc4a0df6260129eb609c'
  says: The signer it keeps in storage is 0x31d65d5d908b0c3ec294bc4a0df6260129eb609c at the block
  for:
  - action
  - notes
  - justification
  - what
- id: signer-code
  code: '0x31d65d5d908b0c3ec294bc4a0df6260129eb609c'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: register-verify
  source: '0x99c5a6850030503af95815acbd254baf9633ae3f'
  file: contracts/Mail/Zapper_Mail_V1.sol
  lines:
  - 160
  - 161
  has: require( verify(msg.sender, _publicKey, _signature),
  says: registerUser requires the stored signer's signature
  for:
  - what
  - evidence-1
- id: register-subnode
  source: '0x99c5a6850030503af95815acbd254baf9633ae3f'
  file: contracts/Mail/Zapper_Mail_V1.sol
  line: 181
  has: registry.setSubnodeOwner(baseNode, usernameHash, address(this));
  says: registerUser then creates a subname of its base node in the ENS registry
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: registry
  call: '0x99c5a6850030503af95815acbd254baf9633ae3f'
  fn: registry()(address)
  is: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  says: the contract uses the ENS registry
  for:
  - evidence-2
  - notes
- id: base-node
  call: '0x99c5a6850030503af95815acbd254baf9633ae3f'
  fn: baseNode()(bytes32)
  is: '0xb14c7f29b6f1be833d649b38b7e1928d4f995665454ec530d7b4616f414ed025'
  says: the base node at the block
  for:
  - evidence-3
  - notes
- id: ens-authorised
  source: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  file: ENSRegistryWithFallback.sol
  line: 58
  has: require(owner == msg.sender || operators[owner][msg.sender]);
  says: the registry lets only a node's owner or its approved operator change it
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: ens-subnode
  source: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  file: ENSRegistryWithFallback.sol
  line: 110
  has: function setSubnodeOwner(bytes32 node, bytes32 label, address owner) public authorised(node) returns(bytes32) {
  says: setSubnodeOwner carries that check
  for:
  - what
  - evidence-2
  - notes
- id: base-node-owner
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0xb14c7f29b6f1be833d649b38b7e1928d4f995665454ec530d7b4616f414ed025'
  is: '0x7f9d4208d404d86396f856c4f3db0195bb677f17'
  says: the base node belongs to another account at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: not-approved
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0x7f9d4208d404d86396f856c4f3db0195bb677f17'
  - '0x99c5a6850030503af95815acbd254baf9633ae3f'
  is: false
  says: the base node's owner has not approved this contract
  for:
  - what
  - evidence-3
  - notes
- id: ens-set-owner
  source: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  file: ENSRegistryWithFallback.sol
  line: 99
  has: function setOwner(bytes32 node, address owner) public authorised(node) {
  says: the node's owner can hand it to this contract
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: ens-approve
  source: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  file: ENSRegistryWithFallback.sol
  line: 143
  has: function setApprovalForAll(address operator, bool approved) external {
  says: the node's owner can approve this contract as an operator
  for:
  - what
  - evidence-2
  - notes
- id: holder-code
  code: '0x7f9d4208d404d86396f856c4f3db0195bb677f17'
  is: empty
  says: the base node's owner is an account without code
  for:
  - evidence-3
  - notes
- id: holder-live
  nonce: '0x7f9d4208d404d86396f856c4f3db0195bb677f17'
  min: 1
  says: the base node's owner has sent transactions, so it can give the node back
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verify (Signature_Verifier.sol:46) compares an ecrecover result to the stored signer, with no 1271 path; the owner (live, no code) can replace it via updateSigner; the signer has no code."
  claims: "5309e64ec70921c55a568c9af8985d14491d7f337d5c211ee8141546777e5cc0"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verify (Signature_Verifier.sol:46) compares ecrecover to stored signer, no 1271; updateSigner (l.49) owner-only; ENS base node held by live EOA 0x7f9d\u20267f17, not approved, so registerUser is dormant"
  claims: "753c3fc752e0a3869ba18a821557bc0402586b313c1fa6316ac1f729f8445f05"
related: []
---

## What happens

Zapper_Mail_V1 checks the stored signer's ECDSA signature in registerUser, which is shut at the block: the contract no longer controls its ENS base name, so creating a subname reverts. The name's holder can give it back or approve the contract; then a signer with real code breaks it.

## Evidence

- [registerUser](https://etherscan.io/address/0x99c5a6850030503af95815acbd254baf9633ae3f#code) checks the signature against the stored signer, then creates a subname of its ENS base name; updateSigner, only for the owner, replaces the signer.
- [The ENS registry](https://etherscan.io/address/0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e#code) lets only a name's owner or its approved operator create subnames; that owner can hand the name over or approve another account.
- At the block the base name's owner is [0x7f9d…7f17](https://etherscan.io/address/0x7f9d4208d404d86396f856c4f3db0195bb677f17), an account without code that has not approved this contract.

## Reviewer notes

### Mechanism

verify (contracts/Mail/Signature_Verifier.sol, line 38) recovers a signer on line 46 and tests it on line 46 against the signer it keeps in storage (signer() returns 0x31d65d5d908b0c3ec294bc4a0df6260129eb609c). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (contracts/Mail/Signature_Verifier.sol, line 49) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: registerUser calls the ENS registry's setSubnodeOwner on its baseNode (line 181), which requires the caller to own that node or be its owner's approved operator (ENSRegistryWithFallback.sol line 58). At the block the node's owner is 0x7f9d…7f17 and isApprovedForAll(0x7f9d…7f17, this contract) is false, so every registration reverts. That owner, an account without code that has sent transactions, can reopen it with setOwner (line 99) or setApprovalForAll (line 143) on the registry; the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#520) states the ENS base name held by another account and that account's way to give it back or approve the contract; migration notice and rating stand.
