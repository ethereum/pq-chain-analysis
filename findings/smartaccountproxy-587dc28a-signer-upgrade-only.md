---
id: smartaccountproxy-587dc28a-signer-upgrade-only
format: 2
title: Smart account's owner key can only be replaced by upgrading its code
status: candidate
severity: INFORMATIONAL
justification: Signed calls stop once the owner's account takes real code; only a self-authorized upgrade replaces
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x587dc28ae5362565abb1735b31b697fe24fc3c1a'
  name: SmartAccountProxy
  code: verified
  code_url: https://etherscan.io/address/0x587dc28ae5362565abb1735b31b697fe24fc3c1a#code
  copies: 1515
  family: 775f9f4e73d3d81e75569bdf23921cf7
value:
  usd: 3202
  basis: held
activity: {}
impact: funds-locked
action: Before the owner's account takes real code, authorize an upgrade to post-quantum verification, or move the
  funds out.
evidence_level: bytecode
checks:
- id: slot0
  storage: '0x587dc28ae5362565abb1735b31b697fe24fc3c1a'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000005147ce3947a407c95687131be01a2b8d55fd0a40'
  says: slot 0 points to implementation 0x5147ce3947a407c95687131be01a2b8d55fd0a40
  for:
  - evidence-1
  - what
- id: setuponce
  call: '0x587dc28ae5362565abb1735b31b697fe24fc3c1a'
  data: '0xd1f57894000000000000000000000000000000000000000000000000000000000000beef00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Initialized already
  says: the one-time setup already ran and refuses to run again
  for:
  - evidence-1
  - what
- id: owner
  call: '0x587dc28ae5362565abb1735b31b697fe24fc3c1a'
  fn: getOwner()(address)
  is: '0xb47cdff37bbbe6b2a6a034e312858c3ca921a1ba'
  says: the stored owner at the block
  for:
  - what
- id: owncode
  code: '0xb47cdff37bbbe6b2a6a034e312858c3ca921a1ba'
  is: empty
  says: the owner has no code
  for:
  - action
  - justification
  - what
- id: ecrec
  bytecode: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  has: 20604051602081039080840390855afa
  says: a signature is recovered by a call to the ECDSA precompile
  for:
  - evidence-2
  - justification
  - what
- id: onlyself
  bytecode: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  has: 5b33301461
  says: state-changing functions require the caller to be the account itself
  for:
  - action
- id: noxfer
  selector: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: transferOwnership(address)
  absent: true
  says: no transferOwnership function is dispatched
  for:
  - evidence-2
  - justification
  - what
- id: nosetowner
  selector: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: setOwner(address)
  absent: true
  says: no setOwner function is dispatched
  for:
  - evidence-2
  - justification
  - what
- id: nochange
  selector: '0x5147ce3947a407c95687131be01a2b8d55fd0a40'
  fn: changeOwner(address)
  absent: true
  says: no changeOwner function is dispatched
  for:
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "reader-53"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 8 node checks hold: initialize reverts, owner 0xb47c has no code, implementation uses ecrecover with no owner setter; PQ-17 covers keys replaceable only by upgrade."
  claims: "aaef92c2ac96366815d83685aac9be3c50241bae343c58f6624cad19ba97d476"
related: []
---

## What happens

This smart account forwards calls to a shared implementation and recovers the stored owner's ECDSA signature. No function replaces that owner. Once the owner's account takes real code, signed calls fail.

## Evidence

- [The account](https://etherscan.io/address/0x587dc28ae5362565abb1735b31b697fe24fc3c1a) is a proxy whose one-time setup already ran; calling it again reverts "Initialized already".
- [The shared implementation](https://etherscan.io/address/0x5147ce3947a407c95687131be01a2b8d55fd0a40) recovers signatures with the ECDSA precompile and has no owner setter.

## Reviewer notes

### Mechanism

The proxy (SmartAccountProxy) stores its singleton in slot 0 and delegatecalls every other call to implementation 0x5147ce39..., the same implementation as the parent card's account. initialize cannot run twice. The implementation recovers the signature with ecrecover and compares it with the stored owner; transferOwnership, setOwner and changeOwner are not dispatched. Several functions need CALLER == ADDRESS, so the owner can only act by a signed call that authorizes an upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999; 1,515 addresses run this code.
- Ruled out: an owner already with code: the owner has no code at the block.
- Ruled out: use of this account was not established: no check reads its recent calls.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
