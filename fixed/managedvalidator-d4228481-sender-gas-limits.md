---
id: managedvalidator-d4228481-sender-gas-limits
format: 2
title: Anchoring calls checked by this validator can run out of gas after EIP-8151
status: candidate
severity: LOW
justification: A real anchoring call left 1,040 gas spare; EIP-8151 adds 3,100 per untouched signer. The sender
  sets the limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  name: ManagedValidator
  code: verified
  code_url: https://etherscan.io/address/0xd42284814389978dc43c53f8807e8bc0ac6bd5fe#code
  copies: 4
  family: b18535c7cb904fbc04557a781d897812
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Re-estimate the gas limit of anchoring transactions after EIP-8151 activates; this code fixes no gas amount.
evidence_level: source
checks:
- id: name
  source: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  file: contracts/validatorupdate/ManagedValidator.sol
  line: 7
  has: contract ManagedValidator is BaseManagedValidator {
  says: the verified contract at this address is ManagedValidator
  for:
  - name
- id: cmp
  source: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  file: contracts/validatorupdate/BaseManagedValidator.sol
  line: 111
  has: return (prefixedProof.recover(signature) == signer || hash.recover(signature) == signer);
  says: each signature is recovered and compared with the named validator
  for:
  - evidence-2
  - what
- id: ecdsa
  source: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  file: contracts/utils/cryptography/ECDSA.sol
  line: 60
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery uses Solidity's ecrecover
  for:
  - evidence-2
  - what
- id: ecgas
  bytecode: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a STATICCALL to address 1 with all remaining gas
  for:
  - action
  - evidence-2
  - justification
  - what
- id: anchor-validator
  storage: '0x27925011c2b08ddef233dda44958876e8a4d8401'
  slot: '0x0'
  is: '0x000000000000000000000000d42284814389978dc43c53f8807e8bc0ac6bd5fe'
  says: the anchoring contract 0x27925011 stores this address as its validator
  for:
  - what
- id: anchor-isvs
  bytecode: '0x27925011c2b08ddef233dda44958876e8a4d8401'
  has: 638e1dbab8
  says: the anchoring contract's code holds the isValidSignatures(bytes32,bytes[],address[]) selector
  for:
  - what
- id: tx
  tx: '0xe54b971f60dd7cdc5a22e8992448bf28e4e368ade9e8e37ac767dc767a267f1a'
  to: '0x27925011c2b08ddef233dda44958876e8a4d8401'
  ok: true
  says: a real anchoring transaction to 0x27925011 with limit 116,163 used 115,123 and succeeded
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sendcode
  code: '0xa48581b22cd270a94322b33f7c416484b0b10d43'
  is: empty
  says: that transaction's sender is a plain account that sets its own gas limit
  for:
  - action
- id: signer
  call: '0xd42284814389978dc43c53f8807e8bc0ac6bd5fe'
  fn: validators(uint256)(address)
  args:
  - 0
  is: '0x7E8744866548eB8cE7f0c91EA6Dbe44A4B6b2CA8'
  at: 20226798
  says: the validator whose signature that transaction carried is 0x7e87...2ca8, neither its sender nor its target
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for real code; a successful recovery costs 3,100 more cold, 200 warm
  for:
  - evidence-1
  - justification
  - what
- id: last-before
  storage: '0x27925011c2b08ddef233dda44958876e8a4d8401'
  slot: '0x1'
  is: '0x0000000000000000000000000000000000000000000000000000000000039399'
  at: 20274030
  says: the anchoring contract's last anchored height before block 20,274,031
  for:
  - what
- id: last-at
  storage: '0x27925011c2b08ddef233dda44958876e8a4d8401'
  slot: '0x1'
  is: '0x00000000000000000000000000000000000000000000000000000000000396b3'
  at: 25000000
  says: the same height at block 25,000,000
  for:
  - what
- id: last-now
  storage: '0x27925011c2b08ddef233dda44958876e8a4d8401'
  slot: '0x1'
  is: '0x00000000000000000000000000000000000000000000000000000000000396b3'
  says: 'the same height at the review block: no anchor recorded since block 20,274,031'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d4228481-g3, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: ManagedValidator used by anchoring contract 0x27925011: its real transaction 0xe54b971f had 1,040
    gas spare, less than a cold recovery adds under EIP-8151; no gas fixed in code. PQ-18 LOW candidate (no replay),
    dormant since block 20,274,031. Redone after the first author''s removal was refuted (copies 0x988414f2 and
    0x58d384e2 are rows of their own). Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified ManagedValidator, Solidity ecrecover with all gas; the anchoring contract stores it as validator; its real transaction had 1,040 gas spare against at least 3,100 more under EIP-8151, backed by tx and gas checks. Candidate (no replay); PQ-18 LOW fits; dormant path stated."
  claims: "80cf572c8b9e10ee246bb38a1ce9d5a82a34a4273a54a5b506b59727a84d8bfa"
related: []
---

## What happens

This validator checks block signatures for the anchoring contract 0x27925011, recovering each signer with all remaining gas. A real anchoring call used 115,123 of its 116,163 gas; EIP-8151 adds 3,100 per untouched signer, so a limit this tight fails. No anchor is recorded since block 20,274,031.

## Evidence

- A [real anchoring transaction](https://etherscan.io/tx/0xe54b971f60dd7cdc5a22e8992448bf28e4e368ade9e8e37ac767dc767a267f1a) succeeded with 1,040 gas spare, below the 3,100 EIP-8151 adds for an untouched signer.
- [ManagedValidator](https://etherscan.io/address/0xd42284814389978dc43c53f8807e8bc0ac6bd5fe#code) recovers each signature with all remaining gas; no gas amount is fixed in code.

## Reviewer notes

### Mechanism

The anchoring contract 0x27925011 stores this address in slot 0 and its code holds the isValidSignatures selector. isValidSignatures (BaseManagedValidator.sol lines 82-101) requires every signer to be in the stored set (one validator at the block, 0x7e87...2ca8, so one valid signature is required) and, per signature, _isValidSignature (line 111) recovers the prefixed hash and, if that does not match, the plain hash, through EC._ecrecover, which uses Solidity's ecrecover (ECDSA.sol line 60): a STATICCALL to address 1 with all remaining gas. Tx 0xe54b971f (block 20,226,799, selector 0xb8ff3d80) from the plain account 0xa48581b2 to 0x27925011 had a limit of 116,163 and used 115,123, leaving 1,040. The recovered validator is neither the sender nor the target and the access list is empty, so it is cold; under EIP-8151 a successful cold recovery costs 3,100 more, so this transaction as sent would run out of gas. The code fixes no gas amount, so the sender's limit decides. The anchoring contract's slot 1 (it held 0x1e8a0 after this transaction, the height its event logged) was 0x39399 at block 20,274,030 and has been 0x396b3 from block 20,274,031 to the review block, sampled at blocks 21-26 million: the anchoring path is dormant at the block; nothing read shows it closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: A gas amount fixed in code: the only STATICCALL to address 1 passes GAS (bytecode 60019060a0016020604051602081039080840390855afa), so this is not a fixed-gas card.
- Ruled out: That this address is unused code: it is initialized (blockchainRid set, one validator, previousUpdateSerial 2) and is the validator stored by the anchoring contract 0x27925011.
- Ruled out: The study's two failing replays (0x2bc53321..., 0x1ab9e287...) call 0xeb6915f7 and 0xb1632e7d, whose validators are the copies 0x988414f2 and 0x58d384e2, not this address; they are not cited here and belong to those copies' rows.
- Ruled out: updateValidators checks signatures through the directory validator 0x18d808d6, not through this address's own recovery; it is not the path of the failing transaction.

### Questions

- No replay of 0xe54b971f60dd7cdc5a22e8992448bf28e4e368ade9e8e37ac767dc767a267f1a (block 20,226,799) is in the dossier; that it fails under EIP-8151 rests on 1,040 spare against 3,100 more, and that more gas fixes it rests on the code forwarding all gas. If the study can replay it (today, eip8151, eip8151_more_gas), please add the runs.
- The anchoring contract 0x27925011's source is not in the dossier; that it calls this validator's isValidSignatures rests on its slot 0 and the selector in its code. Who runs the anchoring, and whether it will resume, is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
