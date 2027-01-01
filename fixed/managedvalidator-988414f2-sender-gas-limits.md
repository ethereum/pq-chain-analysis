---
id: managedvalidator-988414f2-sender-gas-limits
format: 2
title: Validator set updates sent with a tight gas limit can fail after EIP-8151
status: candidate
severity: LOW
justification: A real update had 4,115 gas to spare; EIP-8151 adds up to 3,100 to each of its 3 to 6 recoveries.
  Senders set the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  name: ManagedValidator
  code: verified
  code_url: https://etherscan.io/address/0x988414f24040429e0c0a595fc62ce5eabcdf767f#code
  copies: 4
  family: 'b18535c7cb904fbc04557a781d897812'
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Re-estimate the gas limit of updateValidators transactions under EIP-8151 before it activates; their sender
  sets it, no code fixes it.
evidence_level: onchain
checks:
- id: tx-first
  tx: '0x65133df835625f45103764c08ba7c22d5155c7172e408223df634a204cc1767f'
  to: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  ok: true
  says: the first updateValidators call, three signatures, limit 375,537, used 371,422 and succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tx-last
  tx: '0xb428f4a61e15121db2180f6dbde0ded363efd1652d95b78e4452f78c344b3276'
  to: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  ok: true
  says: the latest updateValidators call, serial 298, ten signatures, limit 467,577, used 344,421 and succeeded
  for:
  - evidence-2
  - what
- id: open
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  lines:
  - 26
  - 33
  has: bytes memory proofData ) public {
  says: updateValidators is public, with no owner, pause or window
  for:
  - what
- id: serial
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  lines:
  - 45
  - 47
  has: 'if (validatorUpdate.serial <= previousUpdateSerial) revert("Update validators: proof is older or same as
    previous update");'
  says: an update needs a directory-chain header, a height not below the last and a serial above the last
  for:
  - what
- id: sigs
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 52
  has: 'if (!_validateUpdateSignatures(blockRid, signatures, signers)) revert("Update validators: block signature
    is invalid");'
  says: the update is refused unless the block's signatures pass the signature check
  for:
  - what
- id: fwd-src
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/ManagedValidator.sol
  line: 22
  has: return directoryChainValidator.isValidSignatures(hash, signatures, signers);
  says: the signature check is a plain external call to the directory validator, with no gas amount
  for:
  - evidence-3
  - what
- id: fwd
  bytecode: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  has: 638e1dbab890610a9c90879087908790600401612128565b602060405180830381865afa
  says: the call to the directory validator's isValidSignatures (8e1dbab8) is a STATICCALL with all remaining gas
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dir
  call: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  fn: directoryChainValidator()(address)
  is: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  says: the directory validator is 0xc7559275
  for:
  - evidence-3
  - what
- id: cmp
  source: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 111
  has: return (prefixedProof.recover(signature) == signer || hash.recover(signature) == signer);
  says: the directory validator recovers each signature on the prefixed hash and, if that misses, on the plain hash
  for:
  - justification
  - what
- id: ecdsa
  source: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 60
  has: address signer = ecrecover(hash, v, r, s);
  says: the directory validator's recovery uses Solidity's ecrecover
  for:
  - evidence-3
  - what
- id: quorum
  source: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 105
  has: return (total - (total - 1) / 3);
  says: the directory validator needs total - (total-1)/3 valid signatures of its keys, nine of twelve
  for:
  - what
- id: ecgas-dir
  bytecode: '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
  has: 60019060a0016020604051602081039080840390855afa
  says: the directory validator's recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - action
  - evidence-3
  - justification
  - what
- id: state
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: aggregate((address,bytes)[])(uint256,bytes[])
  args:
  - - - '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
      - '0x0f915065'
    - - '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
      - '0x848a913d'
    - - '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
      - '0xac770017'
    - - '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
      - '0x7071688a'
    - - '0xc755927508b7ac3f7b31c9ed396f3be91c723d00'
      - '0xac770017'
  is:
  - 26438999
  - - '0x000000000000000000000000000000000000000000000000000000000000012a'
    - '0x0000000000000000000000000000000000000000000000000000000000139990'
    - '0xb497391373bb74944193205eb37c84b0520d474f491e2ef4743f16f670db289b'
    - '0x000000000000000000000000000000000000000000000000000000000000000c'
    - '0x7e5be539ef62e48dda7035867e67734a70833a69d2f162c457282c319aa58ae4'
  says: at the block the stored serial is 298 and height 1,284,496; the directory validator holds 12 keys and another
    chain RID
  for:
  - evidence-2
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a successful recovery costs 3,100 more for an untouched account and 200 more for a touched one
  for:
  - evidence-1
  - justification
  - what
- id: serialguard
  source: '0x988414f24040429e0c0a595fc62ce5eabcdf767f'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 47
  has: 'if (validatorUpdate.serial <= previousUpdateSerial) revert("Update validators: proof is older or same as
    previous update");'
  says: each update needs a serial above the last one applied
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
- who: r-988414f2, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: ManagedValidator used by the Anchoring contract 0xeb6915f7. Its earlier card on the anchorBlock call
    moved to the Anchoring contract''s row (the ruling on the lane''s task, 2026-12-11). This card is about the
    transactions sent to this address itself: updateValidators has the directory validator 0xc7559275 recover the
    update block''s signatures with all gas, and neither code fixes a gas amount, so the sender''s limit decides.
    The first update (0x65133df8, three signatures) used 371,422 of its 375,537 gas, less room than its recoveries
    add under EIP-8151; the latest (0xb428f4a6, ten signatures) left 123,156. The path is live at the block. PQ-18
    LOW, a candidate: no replay in the dossier, and the card asks for the runs. History of the row: settled as a
    question, then reopened when the sibling validator''s refuter showed the first update''s figures; a fresh author
    wrote this card. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: first update 0x65133df8 used 371,422 of 375,537 gas with three signatures; this validator and the directory validator forward all gas; path stated live, latest update's wide margin stated; candidate"
  claims: "7d5695fe96fc5e0c9e83e40aeb04c6853e6ee71654a778573e3569e4538a5cf9"
related: [managedvalidator-988414f2-rotate-signer-before-migrating]
---

## What happens

updateValidators installs a validator set signed by the directory chain's validators. Each signature takes up to two recoveries with all remaining gas. The first update used 371,422 of 375,537 gas; EIP-8151 adds up to 3,100 per recovery. The path is open; the latest update had 123,156 to spare.

## Evidence

- The [first update](https://etherscan.io/tx/0x65133df835625f45103764c08ba7c22d5155c7172e408223df634a204cc1767f) carried three signatures and used 371,422 of its 375,537 gas limit; EIP-8151 adds up to 3,100 per recovery.
- The [latest update](https://etherscan.io/tx/0xb428f4a61e15121db2180f6dbde0ded363efd1652d95b78e4452f78c344b3276) carried ten signatures and used 344,421 of its 467,577 gas limit.
- [ManagedValidator](https://etherscan.io/address/0x988414f24040429e0c0a595fc62ce5eabcdf767f#code) passes the signatures to its directory validator with all remaining gas; neither code fixes a gas amount.

## Reviewer notes

### Mechanism

updateValidators (BaseManagedValidator.sol lines 26-60) is public, with no owner or pause. It needs an update for this chain's RID (line 41), a directory-chain block header (45), a height not below the last (46), a serial above the last (47), a Merkle proof (49) and that block's signatures (52), which it passes to DirectoryChainValidator 0xc7559275 in a STATICCALL with all remaining gas (ManagedValidator.sol line 22). That contract needs 9 of its 12 keys and recovers each signature on the prefixed hash and, if that misses, on the plain hash (its line 111), with Solidity's ecrecover: a STATICCALL to address 1 with all remaining gas. Neither code fixes a gas amount: the limit that runs out is the transaction's, set by its sender. The first update, tx 0x65133df8 (block 20,283,367, from 0xff92fcd8, three signatures), used 371,422 of 375,537; gas used is net of refunds, so at most 4,115 was left. Recomputed locally from its input (decode_update.py in the row's folder), each signature misses on the prefixed hash and matches on the plain one: six recoveries, five of untouched accounts and one of the sender, 15,700 more by EIP-8151's prices. An estimate, not a replay. At the block the stored serial is 298 and the height 1,284,496, those of the latest update, tx 0xb428f4a6 (block 23,482,380, same sender, ten signatures, 344,421 of 467,577 used). The path is live: no guard closes it; anyone can send a directory-chain block with a higher serial signed by 9 of the 12.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A gas amount fixed in code: the call to the directory validator and that contract's recovery both pass GAS (bytecode checks on the node).
- Ruled out: A closed path: no flag, owner or window; both RIDs are set and have no working setter (setBlockchainRid runs once); the directory validator holds 12 keys at the block. No update succeeded after block 23,482,380: the stored serial is that update's.
- Ruled out: The anchorBlock transaction 0x2bc53321 is sent to Anchoring 0xeb6915f7, which reads this validator's set and has its own card; it is not cited here.
- Ruled out: The validators' migration notice (a key whose account takes real code stops counting) is a separate issue.

### Questions

- This row's dossier lists no replay. Please add the today, eip8151 and eip8151_more_gas runs of tx 0x65133df835625f45103764c08ba7c22d5155c7172e408223df634a204cc1767f, so the card can cite the failure and the extra gas used.
- Only the first and the latest update were read on the node; the explorer's list of this address's transactions did not load (HTTP 500). What did the updates between them leave under their limits?
- Which team sends these updates is not shown by source or chain; project is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
