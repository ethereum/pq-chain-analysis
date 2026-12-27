---
id: proofofautobiographicmemory-2b883b7e-rotate-signer-before-migrating
format: 2
title: Proof registry refuses new records if its owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only a migrating owner loses its signature, and it can hand over the key first; recording is already
  blocked.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b883b7ed73ab816f83b49a4832f9fbe1853b623'
  name: ProofOfAutobiographicMemory
  code: verified
  code_url: https://etherscan.io/address/0x2b883b7ed73ab816f83b49a4832f9fbe1853b623#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa375b581097e84c322371e3cff4fc1203f789977'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: mintsig
  source: '0x2b883b7ed73ab816f83b49a4832f9fbe1853b623'
  file: ProofOfAutobiographicMemory.sol
  line: 142
  has: if (!_validOwnerSignature(proofHash, request.ownerSignature)) revert InvalidOwnerSignature();
  says: mint reverts unless the owner's signature over the proof is valid
  for:
  - evidence-1
  - what
- id: match
  source: '0x2b883b7ed73ab816f83b49a4832f9fbe1853b623'
  file: ProofOfAutobiographicMemory.sol
  line: 190
  has: return _recover(ethHash, signature) == owner;
  says: the recovered address must equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x2b883b7ed73ab816f83b49a4832f9fbe1853b623'
  file: ProofOfAutobiographicMemory.sol
  line: 204
  has: recovered = ecrecover(ethSignedHash, v, r, s);
  says: the signature is recovered with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x2b883b7ed73ab816f83b49a4832f9fbe1853b623'
  file: ProofOfAutobiographicMemory.sol
  lines:
  - 102
  - 107
  has: owner = newOwner;
  says: transferOwnership replaces the stored owner key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x2b883b7ed73ab816f83b49a4832f9fbe1853b623'
  file: ProofOfAutobiographicMemory.sol
  line: 91
  has: modifier onlyOwner() { if (msg.sender != owner) revert NotOwner(); _; }
  says: transferOwnership is gated by a plain caller check against the owner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x2b883b7ed73ab816f83b49a4832f9fbe1853b623'
  fn: owner()(address)
  is: '0xa375b581097e84c322371e3cff4fc1203f789977'
  says: the owner at the block
  for:
  - action
  - evidence-2
- id: ownercode
  code: '0xa375b581097e84c322371e3cff4fc1203f789977'
  is: empty
  says: the owner's account has no code at the block
  for:
  - action
  - evidence-2
- id: ownernonce
  nonce: '0xa375b581097e84c322371e3cff4fc1203f789977'
  min: 137
  says: the owner's account has sent transactions, so the key is live
  for:
  - notes
- id: count
  call: '0x2b883b7ed73ab816f83b49a4832f9fbe1853b623'
  fn: recordCount()(uint256)
  is: '0'
  says: no proof has been recorded at the block
  for:
  - what
- id: no1271
  selector: '0x2b883b7ed73ab816f83b49a4832f9fbe1853b623'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an owner with code through ERC-1271
  for:
  - notes
- id: parent
  call: '0x2b883b7ed73ab816f83b49a4832f9fbe1853b623'
  fn: parentProofRegistry()(address)
  is: '0xf68cb9a77b0df25edd51d9b5ca16ec839060d111'
  says: the configured parent proof registry
  for:
  - what
- id: parent-no-fn
  selector: '0xf68cb9a77b0df25edd51d9b5ca16ec839060d111'
  fn: proofStepHash(bytes32)
  absent: true
  says: the parent registry has no proofStepHash function
  for:
  - what
- id: parent-reverts
  call: '0xf68cb9a77b0df25edd51d9b5ca16ec839060d111'
  fn: proofStepHash(bytes32)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: a proofStepHash call to the parent reverts
  for:
  - justification
  - what
- id: parent-check
  source: '0x2b883b7ed73ab816f83b49a4832f9fbe1853b623'
  file: ProofOfAutobiographicMemory.sol
  lines:
  - 182
  - 186
  has: '} catch { return false; }'
  says: a reverting parent makes mint revert ParentProofNotCleared
  for:
  - justification
  - what
- id: setparent
  source: '0x2b883b7ed73ab816f83b49a4832f9fbe1853b623'
  file: ProofOfAutobiographicMemory.sol
  line: 109
  has: function setParentProofRegistry(address newRegistry) external onlyOwner {
  says: the owner can set a new parent registry
  for:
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
- who: r-2b883b7e, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/justification: mint already refuses every record today because the configured parent registry
    0xf68cb9a77b0df25edd51d9b5ca16ec839060d111 has no proofStepHash and reverts (line 143, ParentProofNotCleared);
    the notice should state this dormancy and that the owner can restart it with setParentProofRegistry before or
    after rotating. (the card was edited after this answer)'
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The refuter''s objection is fixed: the card now says that recording already fails, because the parent
    registry lacks the function it asks for'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint needs the stored owner's signature; ownership moves by a direct call; the missing parent function already blocks recording: PQ-17, INFORMATIONAL."
  claims: "ecac128ce1461c278606899f2df6452d86d85ce1e5b4971533ee1096f5739efa"
related: []
---

## What happens

This registry records a memory proof only when its stored owner key signed it with ECDSA. If the owner's account takes real code, new records are refused; an EIP-7702 delegation keeps working. Recording fails today: the parent registry it asks first lacks that function. The owner can set another.

## Evidence

- [mint](https://etherscan.io/address/0x2b883b7ed73ab816f83b49a4832f9fbe1853b623#code) recovers the signature with ecrecover and accepts it only if it matches the stored owner.
- [transferOwnership](https://etherscan.io/address/0x2b883b7ed73ab816f83b49a4832f9fbe1853b623#code) lets the current owner, an account without code, install a new owner key.

## Reviewer notes

### Mechanism

mint (lines 135-168), which anyone may send, reverts with InvalidOwnerSignature unless _validOwnerSignature (lines 188-191) returns true: it hashes the proof as an Ethereum signed message, recovers it with ecrecover in _recover (lines 193-205) and compares the result with the stored owner. Under EIP-8151 a recovery of an owner whose account has real code returns nothing, so every mint is refused. transferOwnership (lines 102-107) is behind onlyOwner (line 91), a plain msg.sender check, so the owner can install a new key before migrating, and can still do so by a direct call after migrating. At the block the owner is an account without code that has sent 137 transactions, and recordCount is 0. The contract holds no ETH and none of the priced tokens. Recording is also blocked at the block for another reason: mint first asks the parent registry 0xf68cb9a7...d111 for proofStepHash (lines 182-186), which it does not have, so mint reverts with ParentProofNotCleared. The owner can set another registry with setParentProofRegistry (line 109).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: _validOwnerSignature compares only the ecrecover result with owner (line 190), and the selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a direct path to record a proof without the signature: mint is the only function that writes records, and it always checks the owner's signature (line 142).
- Ruled out: a rated issue that breaks by itself: the recovery uses the Solidity ecrecover builtin, which forwards all available gas, not a fixed amount (line 204).
- Ruled out: a dead owner: owner() is 0xa375b581097e84c322371e3cff4fc1203f789977, an account without code with nonce 137.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
