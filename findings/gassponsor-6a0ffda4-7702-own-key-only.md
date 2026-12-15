---
id: gassponsor-6a0ffda4-7702-own-key-only
format: 2
title: Delegated account logic accepts only its own account's signature
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if an account takes this logic as real code; its holder can keep the delegation.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a0ffda4f70c0c1aea08d540092170352139428b'
  name: GasSponsor
  code: verified
  code_url: https://etherscan.io/address/0x6a0ffda4f70c0c1aea08d540092170352139428b#code
  copies: 2
  family: cd78cdd87ec50a67ea7eaa4a5355754d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to keep the EIP-7702 delegation to this logic instead of giving the account real code.
evidence_level: source
checks:
- id: name
  source: '0x6a0ffda4f70c0c1aea08d540092170352139428b'
  file: Sepholia/batchnew1.sol
  has: contract GasSponsor is ReentrancyGuard {
  says: the verified source names the contract GasSponsor
  line: 10
  for:
  - name
- id: rec
  source: '0x6a0ffda4f70c0c1aea08d540092170352139428b'
  file: Sepholia/batchnew1.sol
  has: address recovered = digest.toEthSignedMessageHash().recover(signature);
  says: the signed execute recovers its signer with ECDSA
  line: 44
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x6a0ffda4f70c0c1aea08d540092170352139428b'
  file: Sepholia/batchnew1.sol
  has: if (recovered != address(this)) revert GasSponsor__InvalidSigner();
  says: the recovered signer must equal the account running the code
  line: 45
  for:
  - action
  - evidence-1
  - justification
  - what
- id: own
  call: '0x4226610d220dd2fd92697bc9b7a3dd45e56b68c8'
  data: '0x39d180ad0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000418a123ed407b65d7032fb645d774948c0a6d136de80b1e6189a903c1d650bf69b3da2601420957a16dc5ab87b618cb488daa51735412e748491b8a94e9d8ab58b1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x4226610d220dd2fd92697bc9b7a3dd45e56b68c8':
      code: '0xef01006a0ffda4f70c0c1aea08d540092170352139428b'
  says: with the delegation code, a request signed by the account's own key is accepted
  is: 0x
  for:
  - justification
  - what
- id: other
  call: '0x4226610d220dd2fd92697bc9b7a3dd45e56b68c8'
  data: '0x39d180ad0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000411f6c9e95718201dc50017378be8ac1cc352d09a35412a0a252470030463182de341624cab9b358a7e457efd3677be1cb1923e0304cadfc35dcef4dc2fee6a4f21c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xc8c18cc7'
  override:
    '0x4226610d220dd2fd92697bc9b7a3dd45e56b68c8':
      code: '0xef01006a0ffda4f70c0c1aea08d540092170352139428b'
  says: the same request signed by another key reverts
  for:
  - evidence-1
  - justification
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - what
- id: hdr
  source: '0x6a0ffda4f70c0c1aea08d540092170352139428b'
  file: Sepholia/batchnew1.sol
  lines:
  - 26
  - 30
  has: address sponsor,
  says: this execute overload takes a call, a sponsor address and a signature
  for:
  - evidence-1
  - what
- id: sel
  selector: '0x6a0ffda4f70c0c1aea08d540092170352139428b'
  fn: execute((bytes,address,uint256),address,bytes)
  says: the runtime code has the selector of the execute overload that takes a call, a sponsor and a signature
  for:
  - evidence-1
  - what
- id: whole
  source: '0x6a0ffda4f70c0c1aea08d540092170352139428b'
  file: Sepholia/batchnew1.sol
  lines:
  - 26
  - 49
  has: if (recovered != address(this)) revert GasSponsor__InvalidSigner();
  says: across the whole overload, the recovered signer must equal the account itself or it reverts
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-0x6a0ffda4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-124, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-20 INFORMATIONAL: Breaks only if an account takes this logic as real code; its holder can
    keep the delegation.; the refuter was agree, with no objections.'
- who: "reader-124"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: execute (batchnew1.sol:26-30) reverts unless recovered == address(this) (line 45, whole 26-49); the own and other differentials change only the signature."
  claims: "9758e36b7ed10e8156e15e8cd56940a6fc792a832cf2d40304378023254b6b80"
related: []
---

## What happens

An account given this code by an EIP-7702 delegation runs a signed request to its execute overload that takes a call, a sponsor and a signature when the signature recovers to the account itself. Signed by another key, it reverts. As real code, the account could no longer sign for itself.

## Evidence

- [execute](https://etherscan.io/address/0x6a0ffda4f70c0c1aea08d540092170352139428b#code) with a call, a sponsor and a signature requires the recovered signer to equal the account; another key reverts.

## Reviewer notes

### Mechanism

rec and cmp: the execute overload with a call, a sponsor and a signature (hdr, sel) recovers its signer with ECDSA and requires it to equal the account running the code. own and other: with the delegation code on a throwaway account, the same request signed by that account is accepted and signed by another key reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
