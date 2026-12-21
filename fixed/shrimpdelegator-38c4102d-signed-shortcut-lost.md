---
id: shrimpdelegator-38c4102d-signed-shortcut-lost
format: 2
title: SHRIMP holders whose accounts take real code lose delegation by signature
status: confirmed
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: a holder still delegates its votes by calling delegate directly.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38c4102d11893351ced7ef187fcf43d33eb1abe6'
  name: SHRIMPDelegator
  code: verified
  code_url: https://etherscan.io/address/0x9468dec2e19240d6e287f27e1d757ae7b9f15f7d#code
  proxy_of: '0x9468dec2e19240d6e287f27e1d757ae7b9f15f7d'
  copies: 3
  family: a9c5bbf64bfacdc6807828febf2be178
  upgradeable: 'yes'
  admin: '0xf07b484dc9b5bf755ecadd2f24d8fef6a2e4a6ca'
value:
  usd: 15
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Delegate votes by calling delegate from the account itself once it runs real code; a signed delegation no
  longer counts then.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9468dec2e19240d6e287f27e1d757ae7b9f15f7d'
  file: SHRIMPDelegate.sol
  lines:
  - 406
  - 410
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signatory with ecrecover and delegates that signatory's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x9468dec2e19240d6e287f27e1d757ae7b9f15f7d'
  file: SHRIMPDelegate.sol
  lines:
  - 357
  - 358
  has: return _delegate(msg.sender, delegatee);
  says: delegate lets the caller delegate its own votes without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: proxy-slot
  storage: '0x38c4102d11893351ced7ef187fcf43d33eb1abe6'
  slot: '0x10'
  is: '0x0000000000000000000000009468dec2e19240d6e287f27e1d757ae7b9f15f7d'
  says: the token's implementation slot holds the SHRIMPDelegate code
  for:
  - evidence-2
  - proxy_of
  - what
- id: forward
  source: '0x38c4102d11893351ced7ef187fcf43d33eb1abe6'
  file: SHRIMPDelegator.sol
  line: 748
  has: implementation.delegatecall(msg.data);
  says: the token forwards calls to its implementation by delegatecall
  for:
  - evidence-2
  - proxy_of
  - what
- id: setimpl
  source: '0x38c4102d11893351ced7ef187fcf43d33eb1abe6'
  file: SHRIMPDelegator.sol
  lines:
  - 413
  - 421
  has: 'require(msg.sender == gov, "YAMDelegator::_setImplementation: Caller must be gov");'
  says: gov can replace the implementation
  for:
  - admin
  - evidence-2
  - upgradeable
- id: gov
  call: '0x38c4102d11893351ced7ef187fcf43d33eb1abe6'
  fn: gov()(address)
  is: '0xF07B484Dc9B5bf755Ecadd2F24d8fEf6a2e4a6ca'
  says: the token's gov at the block
  for:
  - admin
  - evidence-2
  - upgradeable
- id: gov-code
  code: '0xf07b484dc9b5bf755ecadd2f24d8fef6a2e4a6ca'
  is: contract
  says: gov is a contract (a Safe proxy), not a zero or dead address
  for:
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-38c4102d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SHRIMPDelegator is a YAM-style token proxy (slot 16 holds implementation 0x9468dec2, replaceable
    by gov). delegateBySig in the implementation recovers an ECDSA signer and moves its votes; delegate does the
    same for the caller with no signature, and no ERC-1271 path or permit exists. A signed shortcut only: PQ-19,
    re-rated LOW to INFORMATIONAL as a migration notice. Fix: holders moving to real code delegate by direct call.
    The author added proxy_of, upgradeable and admin with checks where the scaffold read none; refuter agrees; no
    correction by the reader.'
- who: "reader-47"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig ecrecovers the signatory and calls _delegate (SHRIMPDelegate.sol:406-410); delegate does it for msg.sender (357-358); delegator forwards both (SHRIMPDelegator.sol:660-679, 748)"
  claims: "e1747a5f862fe1901b6bc9a80b57bab18ef05812019ba35b45804b9ac6083386"
related: []
---

## What happens

The SHRIMP token lets a holder pick who gets its votes by calling delegate, or by an ECDSA-signed delegateBySig message. A holder whose account takes real code loses the signed way only; an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x9468dec2e19240d6e287f27e1d757ae7b9f15f7d#code) recovers the signer with ecrecover and moves its votes; delegate does the same for the caller.
- The [token](https://etherscan.io/address/0x38c4102d11893351ced7ef187fcf43d33eb1abe6#code) forwards calls to the implementation in its storage, which its gov can replace.

## Reviewer notes

### Mechanism

The address is a YAM-style delegator: storage slot 16 (implementation) holds 0x9468…5f7d and every function, including delegateBySig and delegate, is forwarded by delegatecall (SHRIMPDelegator.sol line 748). In the implementation (SHRIMPDelegate.sol), delegateBySig (lines 370-411) builds an EIP-712 digest, recovers the signatory with ecrecover (line 406), checks it is non-zero, its nonce and the expiry, and calls _delegate(signatory, delegatee) (line 410). delegate (lines 357-359) calls _delegate(msg.sender, delegatee) with no signature. Under EIP-8151 ecrecover returns zero for a signer whose account has real code, so delegateBySig reverts with 'invalid signature' for it, while delegate from that account still works. _setImplementation (delegator lines 413-426) lets gov replace the implementation; gov is a contract at 0xf07b…a6ca at block 26,438,999.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path in delegateBySig: none, the recovered address is used directly (SHRIMPDelegate.sol lines 406-410).
- Ruled out: another signed path: ecrecover appears only in delegateBySig in the implementation source; the token has no permit.
- Ruled out: a fixed gas amount for the recovery: the study's scan records no gas constant for this code, and the dossier lists no replay.
- Ruled out: not in use: the dossier counts 24 transactions to the address in the 90 days to the block; the token is initialized (name() returns SHRIMP.FINANCE).
- Ruled out: a funds or rights loss: nothing is locked, delegate keeps the same act open to the holder itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
