---
id: foxconnect-6c319527-rotate-signer-before-migrating
format: 2
title: Multi-sends stop if the FoxConnect signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The path is shut today (no operators); once one is added, a signer with real code refuses every batch
  until rotated.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c319527c16a8211b05ecf2ceb3dd8587a2e4f0f'
  name: FoxConnect
  code: verified
  code_url: https://etherscan.io/address/0x6c319527c16a8211b05ecf2ceb3dd8587a2e4f0f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0cb401073876352fd3d23ed05f3dd74b4e649a33'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Replace the signer with setSignerAddress before moving that key's account to real code, and before adding
  an operator back.
evidence_level: source
checks:
- id: compare
  source: '0x6c319527c16a8211b05ecf2ceb3dd8587a2e4f0f'
  file: contracts/FoxConnect.sol
  lines:
  - 228
  - 230
  has: require(signer == signerAddress, "Invalid multi send request data signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: operator
  source: '0x6c319527c16a8211b05ecf2ceb3dd8587a2e4f0f'
  file: contracts/FoxConnect.sol
  lines:
  - 188
  - 191
  has: multiSendOperatorMap[msg.sender],
  says: an operator submits the batch that the signer signed
  for:
  - what
- id: setter
  source: '0x6c319527c16a8211b05ecf2ceb3dd8587a2e4f0f'
  file: contracts/FoxConnect.sol
  lines:
  - 316
  - 321
  has: function setSignerAddress(address _signerAddress) public onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-2
  - what
- id: signer-now
  call: '0x6c319527c16a8211b05ecf2ceb3dd8587a2e4f0f'
  fn: getSignerAddress()(address)
  is: '0x11084c82563abcbbfa14f739b0cca72cd5d356cb'
  says: the signer set at the block
  for:
  - evidence-2
- id: owner
  call: '0x6c319527c16a8211b05ecf2ceb3dd8587a2e4f0f'
  fn: owner()(address)
  is: '0x0cb401073876352fd3d23ed05f3dd74b4e649a33'
  says: the owner that can rotate the signer
  for:
  - action
- id: operators-now
  call: '0x6c319527c16a8211b05ecf2ceb3dd8587a2e4f0f'
  fn: getMultiSendOperators()(address[])
  is: []
  says: no multi-send operator is set at the block
  for:
  - evidence-3
  - justification
  - what
- id: add-operator
  source: '0x6c319527c16a8211b05ecf2ceb3dd8587a2e4f0f'
  file: contracts/FoxConnect.sol
  lines:
  - 351
  - 354
  has: function addMultiSendOperator(address _operator) public onlyOwner {
  says: the owner can add an operator back
  for:
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6c319527, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: at block 26,438,999 getMultiSendOperators() is empty and multiSend requires multiSendOperatorMap[msg.sender]
    (line 188), so no batch can be submitted today; the card should say the path is shut at the block and that the
    owner must add an operator with addMultiSendOperator (line 351) before a signer with real code could break it.
    (the card was edited after this answer)'
- who: reader-90, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FoxConnect executes token transfers in batches: an operator submits and the batch must carry
    a signature that recovers to the stored signerAddress, which setSignerAddress replaces under onlyOwner. PQ-17
    migration notice, severity moved from the study''s LOW to INFORMATIONAL. Correction from the refuter: getMultiSendOperators()
    is empty at the block, so no batch runs today; the card now says the path is shut and that addMultiSendOperator
    can reopen it, and carries a call check for the empty operator list. The draft was re-submitted and accepted
    with that correction.'
- who: "reader-90"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the batch signature must equal the stored signer and setSignerAddress rotates it; the card states that the operator list is empty at the block"
  claims: "203ff9552375993f50b4cb8439010dc7f6ea659af324b1b6c32257735db91dd7"
related: []
---

## What happens

FoxConnect executes transfers in batches: an operator submits and the batch needs a signature recovering to the stored signer. The owner removed every operator, so no batch runs at the block; it can add one again. If the signer takes real code, a batch is refused until the owner sets a new signer.

## Evidence

- [multiSend](https://etherscan.io/address/0x6c319527c16a8211b05ecf2ceb3dd8587a2e4f0f#code) recovers the batch signature with ECDSA and requires it to equal the stored signer.
- [setSignerAddress](https://etherscan.io/address/0x6c319527c16a8211b05ecf2ceb3dd8587a2e4f0f#code) lets the owner replace the key; at the block the signer is 0x1108…56CB.
- [getMultiSendOperators](https://etherscan.io/address/0x6c319527c16a8211b05ecf2ceb3dd8587a2e4f0f#code) returns no operator at the block, so the batch path is shut today.

## Reviewer notes

### Mechanism

multiSend (FoxConnect.sol line 167) requires multiSendOperatorMap[msg.sender] (lines 188-191), hashes the batch with _hashTypedDataV4 and recovers the signature with ECDSA.recover (line 228), then requires signer == signerAddress (line 230). signerAddress is a private storage variable (line 20) that the constructor sets (line 77) and setSignerAddress replaces under onlyOwner (lines 316-321); getSignerAddress (line 312) reads it. No SignatureChecker or ERC-1271 path stands beside the comparison.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the function compares ECDSA.recover's answer with the stored address and asks no signature check on it.
- Ruled out: no way to rotate: setSignerAddress (lines 316-321) writes it under onlyOwner, and owner() is a live address at the block.
- Ruled out: a closed path: the owner removed every operator, so no batch runs at the block, but addMultiSendOperator (lines 351-354) lets the owner add one back, so the path is dormant, not closed.
- Ruled out: a proxy or a retired copy: the address runs its own verified code and the dossier lists no other address of it.
- Ruled out: a fault usable today: the signer is a plain account at the block, so nothing breaks before a migration.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
