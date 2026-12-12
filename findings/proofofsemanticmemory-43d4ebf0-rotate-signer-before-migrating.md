---
id: proofofsemanticmemory-43d4ebf0-rotate-signer-before-migrating
format: 2
title: Proof mint stops accepting the owner's signature if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can hand ownership to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36'
  name: ProofOfSemanticMemory
  code: verified
  code_url: https://etherscan.io/address/0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36#code
  copies: 1
  admin: '0xa375b581097e84c322371e3cff4fc1203f789977'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Hand ownership to a key without real code with transferOwnership before the owner's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36'
  file: ProofOfSemanticMemory.sol
  line: 201
  has: recovered = ecrecover(ethSignedHash, v, r, s);
  says: the owner signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36'
  file: ProofOfSemanticMemory.sol
  line: 187
  has: return _recover(ethHash, signature) == owner;
  says: the recovered address must equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: gate
  source: '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36'
  file: ProofOfSemanticMemory.sol
  line: 136
  has: if (!_validOwnerSignature(proofHash, request.ownerSignature)) revert InvalidOwnerSignature();
  says: mint reverts with InvalidOwnerSignature unless the owner signed the request, whoever calls it
  for:
  - what
- id: zero
  call: '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36'
  data: '0x007c06ed0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000414d32e82a4191d79b8cce950dec6587061d2962d2f4894eefa867d473655acaea0c0f9d38b72a4fd05a41d52170edb6330be20843a7b0b1714068368447a7717a1d00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x38a85a8d'
  says: a signature that recovers to zero (v of 29) makes mint revert with InvalidOwnerSignature()
  for:
  - what
- id: no1271
  selector: '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: owner
  call: '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36'
  fn: owner()(address)
  is: '0xa375b581097e84c322371e3cff4fc1203f789977'
  says: the owner whose signature mint requires
  for:
  - action
- id: ownercode
  code: '0xa375b581097e84c322371e3cff4fc1203f789977'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: ownernonce
  nonce: '0xa375b581097e84c322371e3cff4fc1203f789977'
  is: 137
  says: the owner has sent 137 transactions, so it is live
  for:
  - what
- id: onlyowner
  source: '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36'
  file: ProofOfSemanticMemory.sol
  line: 84
  has: if (msg.sender != owner) revert NotOwner();
  says: owner-only functions check the caller, not a signature
  for:
  - justification
  - what
- id: rotate
  source: '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36'
  file: ProofOfSemanticMemory.sol
  lines:
  - 97
  - 100
  has: function transferOwnership(address newOwner) external onlyOwner { if (newOwner == address(0)) revert ZeroAddress();
    address previousOwner = owner; owner = newOwner;
  says: the owner can hand ownership, and so the signing key, to any nonzero address
  for:
  - action
  - justification
  - what
- id: setparent
  source: '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36'
  file: ProofOfSemanticMemory.sol
  lines:
  - 104
  - 107
  has: function setParentProofRegistry(address newRegistry) external onlyOwner { if (newRegistry == address(0))
    revert ZeroAddress(); address previousRegistry = parentProofRegistry; parentProofRegistry = newRegistry;
  says: the owner can point the contract at another parent registry
  for:
  - what
- id: parentcheck
  source: '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36'
  file: ProofOfSemanticMemory.sol
  lines:
  - 180
  - 182
  has: try IParentProofRegistry(parentProofRegistry).proofStepHash(pomHash) returns (bytes32 parentStepHash) { return
    parentStepHash == stepHash; } catch { return false; }
  says: mint needs the parent registry to answer proofStepHash with the request's step hash; a failed call counts
    as not cleared
  for:
  - what
- id: parent
  call: '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36'
  fn: parentProofRegistry()(address)
  is: '0xf68cb9a77b0df25edd51d9b5ca16ec839060d111'
  says: the parent registry mint asks
  for:
  - evidence-3
- id: parentsel
  selector: '0xf68cb9a77b0df25edd51d9b5ca16ec839060d111'
  fn: proofStepHash(bytes32)
  absent: true
  says: the parent registry has no proofStepHash function
  for:
  - evidence-3
  - what
- id: parentrevert
  call: '0xf68cb9a77b0df25edd51d9b5ca16ec839060d111'
  fn: proofStepHash(bytes32)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: asking the parent registry for a proof's step hash reverts
  for:
  - evidence-3
- id: dormant
  call: '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36'
  data: '0x007c06ed0000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000414d32e82a4191d79b8cce950dec6587061d2962d2f4894eefa867d473655acaea0c0f9d38b72a4fd05a41d52170edb6330be20843a7b0b1714068368447a7717a1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  reverts_with: '0x82fd4c7c'
  says: with the owner slot set to a test key that signs the request, mint passes the signature check and reverts
    with ParentProofNotCleared
  for:
  - evidence-3
  - what
- id: count
  call: '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36'
  fn: recordCount()(uint256)
  is: 0
  says: no proof has ever been minted
  for:
  - evidence-2
  - what
- id: before
  code: '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36'
  at: 25011891
  is: empty
  says: no code at the address at block 25,011,891
  for:
  - evidence-2
- id: born
  code: '0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36'
  at: 25011892
  is: contract
  bytes: 3256
  says: the contract exists from block 25,011,892
  for:
  - evidence-2
- id: deploytx
  tx: '0x09057fcd628529fc50044b3d4151a59d773d4218b71447451501f56f32e4b2b7'
  ok: true
  says: the transaction that deployed the contract, in block 25,011,892
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-43d4ebf0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ProofOfSemanticMemory: mint records a proof only with an ECDSA signature from the stored owner
    (line 187); a zero recovery reverts InvalidOwnerSignature; no ERC-1271. The owner (EOA, 137 txs) can transferOwnership
    by direct call. Dormant: recordCount 0; every mint stops at ParentProofNotCleared because parent 0xf68c lacks
    proofStepHash, and the owner can set a new parent. Holds 0 ETH. LOW -> INFORMATIONAL PQ-17, liveness. The refuter
    agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Source and pinned checks confirm owner-only ECDSA authorization, replaceable signer, and dormant mint recoverable by changing the parent registry; no duplicate exists."
  claims: "2e8c65775ecd7acbe3d6a29a320a904b50456d8e80175128fa9e3143ebaecfdb"
related: []
---

## What happens

Mint records a proof only if the owner signed it with ECDSA; none has been recorded. Today every mint fails: the parent registry lacks the lookup mint asks; the owner can set another. If the owner's account takes real code, its signatures stop counting until it hands ownership to a new key.

## Evidence

- [mint](https://etherscan.io/address/0x43d4ebf0cb1ed924386f4a22975ec4fca1272f36#code) recovers the signature with ecrecover and compares it with the stored owner; it never asks ERC-1271.
- [Deployed](https://etherscan.io/tx/0x09057fcd628529fc50044b3d4151a59d773d4218b71447451501f56f32e4b2b7) at block 25,011,892; recordCount is still 0 at block 26,438,999.
- The [parent registry](https://etherscan.io/address/0xf68cb9a77b0df25edd51d9b5ca16ec839060d111) has no proofStepHash function, so every mint fails its parent check.

## Reviewer notes

### Mechanism

mint (lines 129-167) validates the request, hashes it with this contract and the chain id, rejects duplicates, then requires _validOwnerSignature: _recover (lines 190-202) returns zero for a malformed signature and otherwise ecrecover's answer, which must equal the stored owner (line 187); otherwise mint reverts InvalidOwnerSignature(). Anyone may submit a signed request; the caller is not checked. Under EIP-8151 ecrecover returns zero for an owner whose account has real code; zero never equals the owner, which the constructor and transferOwnership keep nonzero, so mint reverts InvalidOwnerSignature(). There is no ERC-1271 path. After the signature, mint asks the parent registry proofStepHash(pomHash) inside try/catch and requires the step hash to match. At block 26,438,999 the parent 0xf68c...d111 has no proofStepHash function, so the call reverts, the catch returns false and mint reverts ParentProofNotCleared, as a call with a test owner key shows. The owner, an account without code that has sent 137 transactions, can point setParentProofRegistry at another registry: the signed path is dormant, not closed. recordCount is 0: nothing has been minted since deployment at block 25,011,892. onlyOwner compares msg.sender, so an owner whose account has taken real code can still call transferOwnership and hand the role to a new ECDSA key; its signatures fail only until then.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: the runtime code has no isValidSignature selector.
- Ruled out: a mint without the owner's signature: mint checks the signature for every caller (line 136).
- Ruled out: a contract no one could restart: the owner is a live account without code and can replace the parent registry with setParentProofRegistry.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
