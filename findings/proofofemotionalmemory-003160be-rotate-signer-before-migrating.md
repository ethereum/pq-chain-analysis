---
id: proofofemotionalmemory-003160be-rotate-signer-before-migrating
format: 2
title: Signed mints depend on an owner key that must rotate before real code
status: confirmed
severity: INFORMATIONAL
justification: Mint signatures stop counting if the owner's account takes real code; transferOwnership can replace
  the owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x003160beefa8830d6e783c5cc0501b92462471b4'
  name: ProofOfEmotionalMemory
  code: verified
  code_url: https://etherscan.io/address/0x003160beefa8830d6e783c5cc0501b92462471b4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa375b581097e84c322371e3cff4fc1203f789977'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key before the owner's account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0x003160beefa8830d6e783c5cc0501b92462471b4'
  file: ProofOfEmotionalMemory.sol
  has: contract ProofOfEmotionalMemory {
  says: the contract is named ProofOfEmotionalMemory
  line: 11
  for:
  - name
- id: valid
  source: '0x003160beefa8830d6e783c5cc0501b92462471b4'
  file: ProofOfEmotionalMemory.sol
  has: return _recover(ethHash, signature) == owner;
  says: the recovered address is compared with owner
  lines:
  - 195
  - 198
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x003160beefa8830d6e783c5cc0501b92462471b4'
  file: ProofOfEmotionalMemory.sol
  has: recovered = ecrecover(ethSignedHash, v, r, s);
  says: the signature is recovered with ecrecover
  lines:
  - 200
  - 212
  for:
  - what
- id: xfer
  source: '0x003160beefa8830d6e783c5cc0501b92462471b4'
  file: ProofOfEmotionalMemory.sol
  has: function transferOwnership(address newOwner) external onlyOwner {
  says: transferOwnership is guarded by onlyOwner
  lines:
  - 109
  - 114
  for:
  - action
  - justification
  - what
- id: mod
  source: '0x003160beefa8830d6e783c5cc0501b92462471b4'
  file: ProofOfEmotionalMemory.sol
  has: modifier onlyOwner() { if (msg.sender != owner) revert NotOwner(); _; }
  says: onlyOwner compares the caller with owner
  line: 98
  for:
  - what
- id: owner
  call: '0x003160beefa8830d6e783c5cc0501b92462471b4'
  fn: owner()(address)
  is: '0xA375b581097E84c322371E3CFf4fc1203F789977'
  says: the owner at the block
  for:
  - notes
- id: ocode
  code: '0xa375b581097e84c322371e3cff4fc1203f789977'
  is: empty
  says: the owner address holds no code
  for:
  - what
- id: onc
  nonce: '0xa375b581097e84c322371e3cff4fc1203f789977'
  is: 137
  says: the owner has sent 137 transactions
  for:
  - what
- id: mintsig
  source: '0x003160beefa8830d6e783c5cc0501b92462471b4'
  file: ProofOfEmotionalMemory.sol
  has: if (!_validOwnerSignature(proofHash, request.ownerSignature)) revert InvalidOwnerSignature();
  says: mint reverts unless the owner signature check passes
  line: 150
  for:
  - what
- id: valdef
  source: '0x003160beefa8830d6e783c5cc0501b92462471b4'
  file: ProofOfEmotionalMemory.sol
  has: function _validOwnerSignature(bytes32 proofHash, bytes calldata signature) internal view returns (bool)
  says: _validOwnerSignature is the check mint calls
  lines:
  - 195
  - 198
  for:
  - what
- id: gate
  source: '0x003160beefa8830d6e783c5cc0501b92462471b4'
  file: ProofOfEmotionalMemory.sol
  has: if (!_parentProofCleared(request.pomHash, request.stepHash)) {
  says: mint also reverts unless the parent registry check passes
  lines:
  - 151
  - 153
  for:
  - what
- id: gatedef
  source: '0x003160beefa8830d6e783c5cc0501b92462471b4'
  file: ProofOfEmotionalMemory.sol
  has: return parentStepHash == stepHash;
  says: the parent check compares the registry's step hash with the request's
  lines:
  - 189
  - 193
  for:
  - what
- id: reg
  call: '0x003160beefa8830d6e783c5cc0501b92462471b4'
  fn: parentProofRegistry()(address)
  is: '0xF68cB9A77B0df25eDD51D9b5ca16Ec839060D111'
  says: the parent registry address at the block
  for:
  - what
- id: regcode
  code: '0xf68cb9a77b0df25edd51d9b5ca16ec839060d111'
  is: contract
  says: the parent registry address holds code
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
- who: r-0x003160be, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Mint signatures stop counting if the owner''s account takes real code; transferOwnership
    can replace the owner first.; the refuter was agree, with no objections. The wording the refuter or reviewer
    remarked on was fixed by the author after that answer and the reviewer accepts it later, so no new refuter was
    run.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint line 150 calls _validOwnerSignature, which recovers via ecrecover and compares to owner (line 197); transferOwnership is onlyOwner (109); owner code empty, nonce 137 read; gate lines 151-153 backed."
  claims: "072a416c57fdeda9bb2461fa0025e7cb48baa0fedfdeb9bbb7283e31cfae6b19"
related: []
---

## What happens

mint needs a signature that recovers to the stored owner, and a parent registry that returns the request's step hash. The owner account has no code and has sent 137 transactions; transferOwnership (onlyOwner) replaces it.

## Evidence

- [_validOwnerSignature](https://etherscan.io/address/0x003160beefa8830d6e783c5cc0501b92462471b4#code) compares the recovered address with owner.

## Reviewer notes

### Mechanism

mint (mintsig) calls _validOwnerSignature (valdef, valid), which recovers with ecrecover (rec) and compares to owner (owner). mint also requires the parent check (gate, gatedef) on the registry read by reg. transferOwnership (xfer, mod) replaces the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: valid and rec show no ERC-1271 call in the lines they cite.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
