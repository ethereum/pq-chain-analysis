---
id: managedvalidator-58d384e2-sender-gas-limits
format: 2
title: Validator set updates sent with tight gas limits can fail after EIP-8151
status: candidate
severity: LOW
justification: The first update left 4,121 gas; EIP-8151 adds up to 3,100 per recovery. The sender sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  name: ManagedValidator
  code: verified
  code_url: https://etherscan.io/address/0x58d384e2b43779b85c70b4c15a36b7051384149e#code
  copies: 4
  family: 'b18535c7cb904fbc04557a781d897812'
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of updateValidators transactions under EIP-8151; neither validator's code fixes
  a gas amount.
evidence_level: onchain
checks:
- id: tx1
  tx: '0x4b7a4d8d45d34237eee1170454bee395f0352acbe3e7b603ecdfbad3b3bb2d31'
  to: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  ok: true
  says: the first updateValidators sent here, three signatures, limit 376,331, used 372,210 and succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx2
  tx: '0x6b0441ced4e0f49c0b96f024e487d3e4ebfdc220a4925a90eeec430120d66268'
  to: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  ok: true
  says: the updateValidators of serial 301, ten signatures, limit 467,552, used 344,401 and succeeded
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - evidence-1
  - justification
  - what
- id: entry
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 33
  has: ) public {
  says: updateValidators is public with no caller check
  for:
  - what
- id: rid-guard
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 41
  has: 'if (blockchainRid != validatorUpdate.blockchainRid) revert("Update validators: update is not for this chain");'
  says: an update must name this validator's blockchain RID
  for:
  - notes
- id: header
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 45
  has: (uint height, bytes32 blockRid) = Postchain.verifyBlockHeader(_directoryBlockchainRid(), blockHeader, extraProof);
  says: the block header must be one of the directory chain
  for:
  - notes
- id: height-guard
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 46
  has: if (previousUpdateHeight > 0 && height < previousUpdateHeight) revert(
  says: an update's block height may not be below the last update's
  for:
  - notes
- id: serial-guard
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 47
  has: if (validatorUpdate.serial <= previousUpdateSerial) revert(
  says: an update's serial must be above the last one applied
  for:
  - what
- id: sigcheck
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 52
  has: 'if (!_validateUpdateSignatures(blockRid, signatures, signers)) revert("Update validators: block signature
    is invalid");'
  says: an update reverts unless the block's signatures validate
  for:
  - what
- id: forward-src
  source: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  file: contracts/validatorupdate/ManagedValidator.sol
  line: 22
  has: return directoryChainValidator.isValidSignatures(hash, signatures, signers);
  says: the update's signatures are checked by the directory validator in a plain call with no gas amount
  for:
  - evidence-3
  - what
- id: forward-bc
  bytecode: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  has: 638e1dbab890610a9c90879087908790600401612128565b602060405180830381865afa
  says: the call to isValidSignatures (0x8e1dbab8) is a STATICCALL that passes all remaining gas
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dir
  call: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  fn: directoryChainValidator()(address)
  is: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  says: the directory validator is 0xc7559275
  for:
  - evidence-3
  - what
- id: dir-loop
  source: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  lines:
  - 92
  - 94
  has: if (_isValidSignature(hash, signatures[i], signers[i])) {
  says: the directory validator checks every signature it is given
  for:
  - what
- id: dir-cmp
  source: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 111
  has: return (prefixedProof.recover(signature) == signer || hash.recover(signature) == signer);
  says: each signature is recovered on the prefixed hash and, if that misses, on the plain hash
  for:
  - evidence-3
  - what
- id: dir-ecdsa
  source: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 60
  has: address signer = ecrecover(hash, v, r, s);
  says: the directory validator's recovery uses Solidity's ecrecover
  for:
  - evidence-3
  - what
- id: dir-ecgas
  bytecode: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  has: 60019060a0016020604051602081039080840390855afa
  says: the directory validator's recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dir-quorum
  source: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 105
  has: return (total - (total - 1) / 3);
  says: the signatures needed are the validator count less a third of the count minus one
  for:
  - notes
- id: dir-count
  call: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  fn: getValidatorCount()(uint256)
  is: 12
  says: the directory validator stores 12 validators at the block, so 9 valid signatures pass an update
  for:
  - what
- id: dir-rid
  call: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  fn: blockchainRid()(bytes32)
  is: '0x7e5be539ef62e48dda7035867e67734a70833a69d2f162c457282c319aa58ae4'
  says: the directory chain's RID is set, the one in the block headers of both updates read
  for:
  - what
- id: rid
  call: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  fn: blockchainRid()(bytes32)
  is: '0x15c0ca99bee60a3b23829968771c50e491bd00d2e3ae448580cd48a8d71e7bba'
  says: this validator's RID is set and differs from the directory chain's
  for:
  - what
- id: serial
  call: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  fn: previousUpdateSerial()(uint256)
  is: 301
  says: the last update applied at the block has serial 301, that of tx 0x6b0441ce
  for:
  - evidence-2
  - what
- id: height
  call: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  fn: previousUpdateHeight()(uint256)
  is: 1284496
  says: the last update's directory chain height is 1,284,496; a later block passes the height guard
  for:
  - what
- id: sender
  call: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  fn: isValidator(address)(bool)
  args:
  - '0xff92fcd841206f074e94fe550fdfbdcc1428063e'
  is: true
  says: the sender of both updates read, 0xff92fcd8, is one of the directory validator's stored validators
  for:
  - action
- id: bridge-validator
  call: '0xb1632e7de8b3d18277cc3c99b6819795bbde8654'
  fn: validator()(address)
  is: '0x58d384e2b43779b85c70b4c15a36b7051384149e'
  says: the bridge proxy 0xb1632e7d names this address as its validator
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
- who: r-58d384e2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-58, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ManagedValidator used by the ChromiaTokenBridge proxy 0xb1632e7d. Its earlier card on the bridge''s
    withdrawRequest moved to the bridge''s row (the ruling on the lane''s task, 2026-12-11). This card is about
    the transactions sent to this address itself: updateValidators has the directory validator 0xc7559275 recover
    the update block''s signatures with all gas, and neither code fixes a gas amount, so the sender''s limit decides.
    The first update (0x4b7a4d8d, three signatures) left 4,121 of 376,331 gas, less than its recoveries add under
    EIP-8151; the last (0x6b0441ce, ten signatures) left 123,151. The path is live at the block. PQ-18 LOW, a candidate:
    no replay in the dossier, and the card asks for the runs. History of the row: the reader redrafted it as not
    affected, then as a question; a refuter showed the first update''s figures, and a fresh author wrote this card.
    Correction by the reader after the last refuter: one clause of the notes that called the sender a directory
    validator was cut. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: first update 0x4b7a4d8d left 4,121 of 376,331 gas with three signatures; the validator and the directory validator both forward all gas; path stated live, last update's wide margin stated; candidate"
  claims: "a360788f51d3b8e13727fc2f9731b85d02a0ff40131bf8d3c1259a722acddcb0"
related: [managedvalidator-58d384e2-rotate-signer-before-migrating]
---

## What happens

This validator replaces its validator set when the directory chain's validators sign the update; each signature is recovered with all gas. The first update, with three signatures, left 4,121 of 376,331 gas; EIP-8151 adds up to 3,100 per recovery. The last left 123,151. Updates can still be sent.

## Evidence

- [The first update](https://etherscan.io/tx/0x4b7a4d8d45d34237eee1170454bee395f0352acbe3e7b603ecdfbad3b3bb2d31) used 372,210 of its 376,331 gas for three signatures; EIP-8151 adds up to 3,100 per recovery.
- [The last update](https://etherscan.io/tx/0x6b0441ced4e0f49c0b96f024e487d3e4ebfdc220a4925a90eeec430120d66268) carried ten signatures and left 123,151 of its 467,552 gas.
- [The directory validator](https://etherscan.io/address/0xc755927508b7ac3f7b31c9ed396f3be91c723d00#code) recovers each signature with all remaining gas; this validator calls it with no gas amount.

## Reviewer notes

### Mechanism

updateValidators (0x8d19e1bc, BaseManagedValidator.sol lines 26-60) is open to any caller. It requires this chain's RID in the update (line 41), a directory chain block header (line 45, against the RID of the directory validator 0xc7559275), a height not below the last and a serial above the last (lines 46-47), a merkle proof (line 49), and has the block's signatures checked (line 52) by directoryChainValidator.isValidSignatures (ManagedValidator.sol line 22), a STATICCALL with all remaining gas. That contract recovers each signature given on the prefixed hash and, if that misses, on the plain hash (lines 92-94, 111) through ecrecover with all remaining gas; 9 of its 12 validators must sign. Neither code fixes a gas amount, so the sender's limit is the one that runs out. Tx 0x4b7a4d8d (block 20,283,345, serial 20, empty access list, from 0xff92fcd8): limit 376,331, used 372,210, 4,121 left. Its three signers are distinct; two are neither sender nor target, so each costs 3,100 more at least once: 6,200 or more against 4,121. Tx 0x6b0441ce (block 23,482,380, serial 301, ten signatures, same sender): limit 467,552, used 344,401, 123,151 left, above 20 recoveries at 3,100. At the block: serial 301, height 1,284,496, both RIDs set, 12 directory validators. The path is live: anyone holding a newer signed update can send it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in code: in both verified runtime codes every CALL and STATICCALL follows GAS; the limit is the sender's.
- Ruled out: A closed path: the source has no pause and no owner; the serial and height guards only need a newer update. The stored serial is 301, that of the last update read.
- Ruled out: The check skipped in the first update (line 51): this chain's RID differs from the directory's, so line 52 ran.
- Ruled out: Other transactions here that recover: only updateValidators reaches a recovery; setBlockchainRid recovers nothing; isValidSignatures is a view (the bridge 0xb1632e7d, which names this validator, has its own card).
- Ruled out: The 14 updates between the two read: not read on the node. By the explorer's list (the refuter's lead) those from 2024-07-18 left 123,000 to 140,000 and four of 2024-07-16 over 1,500,000.
- Ruled out: The validators' migration notice: a separate issue, not folded in.

### Questions

- No replay is in this row's dossier. Please add the today, eip8151 and eip8151_more_gas runs of tx 0x4b7a4d8d45d34237eee1170454bee395f0352acbe3e7b603ecdfbad3b3bb2d31, so the card can show it fails as sent and succeeds with more gas; until then that rests on its gas figures and on the code forwarding all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
