---
id: proofofepisodicmemory-51bba361-rotate-signer-before-migrating
format: 2
title: Mint signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: A call to proofStepHash on the registry reverts; mint calls it; setParentProofRegistry carries onlyOwner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x51bba3618bca6ebbbcf982de173eccdbb33aeebb'
  name: ProofOfEpisodicMemory
  code: verified
  code_url: https://etherscan.io/address/0x51bba3618bca6ebbbcf982de173eccdbb33aeebb#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa375b581097e84c322371e3cff4fc1203f789977'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x51bba3618bca6ebbbcf982de173eccdbb33aeebb'
  file: ProofOfEpisodicMemory.sol
  line: 10
  has: contract ProofOfEpisodicMemory {
  says: the contract declaration
  for:
  - name
- id: mint
  source: '0x51bba3618bca6ebbbcf982de173eccdbb33aeebb'
  file: ProofOfEpisodicMemory.sol
  line: 142
  has: if (!_validOwnerSignature(proofHash, request.ownerSignature)) revert InvalidOwnerSignature();
  says: mint reverts when the owner signature check fails
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x51bba3618bca6ebbbcf982de173eccdbb33aeebb'
  file: ProofOfEpisodicMemory.sol
  line: 189
  has: return _recover(ethHash, signature) == owner;
  says: the recovered address is compared with the stored owner
  for:
  - evidence-1
  - what
- id: recover
  source: '0x51bba3618bca6ebbbcf982de173eccdbb33aeebb'
  file: ProofOfEpisodicMemory.sol
  line: 203
  has: recovered = ecrecover(ethSignedHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - what
- id: xfer
  source: '0x51bba3618bca6ebbbcf982de173eccdbb33aeebb'
  file: ProofOfEpisodicMemory.sol
  line: 102
  has: function transferOwnership(address newOwner) external onlyOwner {
  says: transferOwnership is guarded by onlyOwner
  for:
  - notes
- id: guard
  source: '0x51bba3618bca6ebbbcf982de173eccdbb33aeebb'
  file: ProofOfEpisodicMemory.sol
  line: 91
  has: modifier onlyOwner() { if (msg.sender != owner) revert NotOwner(); _; }
  says: onlyOwner admits the stored owner
  for:
  - justification
  - what
- id: owner
  call: '0x51bba3618bca6ebbbcf982de173eccdbb33aeebb'
  fn: owner()(address)
  is: '0xA375b581097E84c322371E3CFf4fc1203F789977'
  says: the stored owner
  for:
  - what
- id: ocode
  code: '0xa375b581097e84c322371e3cff4fc1203f789977'
  is: empty
  says: the owner address has no code
  for:
  - what
- id: onon
  nonce: '0xa375b581097e84c322371e3cff4fc1203f789977'
  is: 137
  says: the owner address has sent 137 transactions
  for:
  - what
- id: rc
  call: '0x51bba3618bca6ebbbcf982de173eccdbb33aeebb'
  fn: recordCount()(uint256)
  is: '0'
  says: recordCount reads 0
  for:
  - notes
- id: parent
  source: '0x51bba3618bca6ebbbcf982de173eccdbb33aeebb'
  file: ProofOfEpisodicMemory.sol
  line: 143
  has: if (!_parentProofCleared(request.pomHash, request.stepHash)) {
  says: mint reverts unless the parent registry check clears
  for:
  - notes
- id: reg
  call: '0x51bba3618bca6ebbbcf982de173eccdbb33aeebb'
  fn: parentProofRegistry()(address)
  is: '0xF68cB9A77B0df25eDD51D9b5ca16Ec839060D111'
  says: the parent proof registry address stored in the contract
  for:
  - justification
  - what
- id: pcall
  source: '0x51bba3618bca6ebbbcf982de173eccdbb33aeebb'
  file: ProofOfEpisodicMemory.sol
  line: 182
  has: try IParentProofRegistry(parentProofRegistry).proofStepHash(pomHash) returns (bytes32 parentStepHash) {
  says: the clearance step calls proofStepHash on the stored registry
  for:
  - justification
  - what
- id: setreg
  source: '0x51bba3618bca6ebbbcf982de173eccdbb33aeebb'
  file: ProofOfEpisodicMemory.sol
  line: 109
  has: function setParentProofRegistry(address newRegistry) external onlyOwner {
  says: setParentProofRegistry carries the onlyOwner modifier
  for:
  - justification
  - what
- id: nosel
  selector: '0xf68cb9a77b0df25edd51d9b5ca16ec839060d111'
  fn: proofStepHash(bytes32)
  absent: true
  says: the registry code has no proofStepHash selector
  for:
  - notes
- id: rev
  call: '0xf68cb9a77b0df25edd51d9b5ca16ec839060d111'
  data: '0x9957e2dc0000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: a call to proofStepHash on the registry reverts
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x51bba361, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-127, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: A call to proofStepHash on the registry reverts; mint calls it; setParentProofRegistry
    carries onlyOwner.; the refuter was agree, with no objections.'
- who: "reader-127"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs ecrecover to owner (lines 142,189,203); registry lacks proofStepHash and the raw call reverts, so _parentProofCleared returns false (catch, line 184); only onlyOwner setParentProofRegistry restarts it"
  claims: "867181acef05b74134ab0cc4a0338a80b0635a78a1229d1f7eb773a43aacec67"
related: []
---

## What happens

mint requires a signature that recovers to the stored owner. The owner has no code and 137 transactions. An owner that takes real code stops recovering, so mint refuses it. At the block mint is dormant: its registry call (line 182) reverts; setParentProofRegistry (line 109) is guarded by onlyOwner.

## Evidence

- [mint](https://etherscan.io/address/0x51bba3618bca6ebbbcf982de173eccdbb33aeebb#code) rejects a signature that does not recover to the owner.

## Reviewer notes

### Mechanism

mint checks the owner signature (mint, cmp, recover). The registry address is read by reg; mint's clearance step calls proofStepHash on it (pcall); the registry code has no such selector (nosel); setParentProofRegistry has the onlyOwner modifier (setreg, guard). A raw call of proofStepHash to the registry reverts at the block (rev).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: name: the contract line is read by the name check; recordCount is read by rc.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
