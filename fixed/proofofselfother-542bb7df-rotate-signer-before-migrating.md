---
id: proofofselfother-542bb7df-rotate-signer-before-migrating
format: 2
title: Owner key signing mints must be rotated before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Minting trusts an ecrecover signature compared with owner; the owner can name a new owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x542bb7df62ac394f08996f172275f7c75df1023f'
  name: ProofOfSelfOther
  code: verified
  code_url: https://etherscan.io/address/0x542bb7df62ac394f08996f172275f7c75df1023f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa375b581097e84c322371e3cff4fc1203f789977'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call transferOwnership to a new address before the owner account takes real code.
evidence_level: source
checks:
- id: name
  source: '0x542bb7df62ac394f08996f172275f7c75df1023f'
  file: ProofOfSelfOther.sol
  line: 7
  has: contract ProofOfSelfOther {
  says: the contract is named ProofOfSelfOther
  for:
  - name
- id: mint
  source: '0x542bb7df62ac394f08996f172275f7c75df1023f'
  file: ProofOfSelfOther.sol
  line: 286
  has: function mint(MintRequest calldata request)
  says: mint takes a request holding an owner signature
  for:
  - what
- id: recover
  source: '0x542bb7df62ac394f08996f172275f7c75df1023f'
  file: ProofOfSelfOther.sol
  line: 436
  has: recovered = ecrecover(ethSignedHash, v, r, s);
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x542bb7df62ac394f08996f172275f7c75df1023f'
  file: ProofOfSelfOther.sol
  line: 409
  has: return _recover(ethHash, signature) == owner;
  says: the recovered address is compared with owner
  for:
  - evidence-1
  - justification
  - what
- id: recover-fn
  source: '0x542bb7df62ac394f08996f172275f7c75df1023f'
  file: ProofOfSelfOther.sol
  lines:
  - 416
  - 437
  has: recovered = ecrecover(ethSignedHash, v, r, s);
  says: the whole recovery function ends in ecrecover
  for:
  - notes
- id: compare-fn
  source: '0x542bb7df62ac394f08996f172275f7c75df1023f'
  file: ProofOfSelfOther.sol
  lines:
  - 407
  - 410
  has: return _recover(ethHash, signature) == owner;
  says: the whole validation function compares with owner
  for:
  - notes
- id: no1271
  selector: '0x542bb7df62ac394f08996f172275f7c75df1023f'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code does not carry the ERC-1271 selector
  for:
  - notes
- id: xfer
  source: '0x542bb7df62ac394f08996f172275f7c75df1023f'
  file: ProofOfSelfOther.sol
  line: 152
  has: function transferOwnership(address newOwner) external onlyOwner {
  says: transferOwnership is guarded by onlyOwner
  for:
  - action
  - justification
  - what
- id: xfer-guard
  source: '0x542bb7df62ac394f08996f172275f7c75df1023f'
  file: ProofOfSelfOther.sol
  line: 129
  has: if (msg.sender != owner) revert NotOwner();
  says: onlyOwner reverts unless the caller is owner
  for:
  - action
  - justification
  - what
- id: xfer-write
  source: '0x542bb7df62ac394f08996f172275f7c75df1023f'
  file: ProofOfSelfOther.sol
  line: 155
  has: owner = newOwner;
  says: transferOwnership assigns owner
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x542bb7df62ac394f08996f172275f7c75df1023f'
  fn: owner()(address)
  is: '0xA375b581097E84c322371E3CFf4fc1203F789977'
  says: owner reads this address
  for:
  - action
  - what
- id: owner-code
  code: '0xa375b581097e84c322371e3cff4fc1203f789977'
  is: empty
  says: the owner address has no code
  for:
  - what
- id: owner-nonce
  nonce: '0xa375b581097e84c322371e3cff4fc1203f789977'
  min: 1
  says: the owner address has sent transactions
  for:
  - what
- id: count
  call: '0x542bb7df62ac394f08996f172275f7c75df1023f'
  fn: recordCount()(uint256)
  is: '0'
  says: recordCount reads 0
  for:
  - what
- id: mint-call
  source: '0x542bb7df62ac394f08996f172275f7c75df1023f'
  file: ProofOfSelfOther.sol
  line: 297
  has: if (!_validOwnerSignature(proofHash, request.ownerSignature)) revert InvalidOwnerSignature();
  says: mint calls the owner signature validation and reverts when it fails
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
- who: r-0x542bb7df, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Minting trusts an ecrecover signature compared with owner; the owner can
    name a new owner first. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: mint line 297 requires _validOwnerSignature (recover line 436 ecrecover, compare line 409 == owner); owner read, no code, nonce 137; transferOwnership onlyOwner (lines 129,152,155); recordCount 0. Rule 6: the card reads the guards (parent registry check and interaction table) and states them as open questions of a candidate, not as live/closed."
  claims: "246039ee57768b99b35a605d2a772fb8b01b1108f61c50ad8e2ba4b99b91531c"
related: []
---

## What happens

Minting needs a signature that recovers to the owner address. The owner has no code and has sent transactions. The owner can call transferOwnership to name another address. recordCount reads 0.

## Evidence

- [The signature check](https://etherscan.io/address/0x542bb7df62ac394f08996f172275f7c75df1023f#code) recovers with ecrecover and compares the result with owner.

## Reviewer notes

### Mechanism

mint (check mint) validates the owner signature through the recover and compare checks. The setter is checked by xfer, xfer-guard and xfer-write; the owner read is owner, with owner-code and owner-nonce.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: the selector check no1271 reads the function absent, and the whole-function checks recover-fn and compare-fn show the recovery and comparison lines.

### Questions

- Whether mint can pass its parent registry check is not read: the check depends on caller-chosen hashes.
- No interaction table entry was read beyond one cell; whether any entry is registered is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
