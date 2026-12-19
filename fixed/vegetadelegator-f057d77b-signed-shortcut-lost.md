---
id: vegetadelegator-f057d77b-signed-shortcut-lost
format: 2
title: VEGETA holders lose gasless delegation when their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: An account with real code loses the signature path; an EIP-7702 delegation keeps working and the
  direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf057d77ba8ca6dc51427c1dfd66ddba0664fed54'
  name: VEGETADelegator
  code: verified
  code_url: https://etherscan.io/address/0x6805008a6195b1937b97206ae5a15e5ae9426ed4#code
  proxy_of: '0x6805008a6195b1937b97206ae5a15e5ae9426ed4'
  copies: 1
  upgradeable: 'yes'
  admin: '0x82b1726ec594265285476b46106b26a4d6db7025'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell VEGETA holders to delegate by sending a transaction, or to delegate by signature before their account
  takes real code.
evidence_level: source
checks:
- id: impl
  call: '0xf057d77ba8ca6dc51427c1dfd66ddba0664fed54'
  fn: implementation()(address)
  is: '0x6805008a6195b1937b97206ae5a15e5ae9426ed4'
  says: the delegator names 0x6805008a6195b1937b97206ae5a15e5ae9426ed4 as the code it runs
  for:
  - evidence-3
  - proxy_of
- id: slot11
  storage: '0xf057d77ba8ca6dc51427c1dfd66ddba0664fed54'
  slot: '0x11'
  is: '0x6805008a6195b1937b97206ae5a15e5ae9426ed4'
  says: slot 0x11 holds that same implementation address
  for:
  - evidence-3
  - proxy_of
- id: ecdsa
  source: '0x6805008a6195b1937b97206ae5a15e5ae9426ed4'
  file: VEGETADelegate.sol
  line: 426
  has: address signatory = ecrecover(digest, v, r, s);
  says: delegateBySig recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: reject
  source: '0x6805008a6195b1937b97206ae5a15e5ae9426ed4'
  file: VEGETADelegate.sol
  line: 427
  has: 'require(signatory != address(0), "VEGETA::delegateBySig: invalid signature");'
  says: a recovery that returns no address makes the call revert
  for:
  - evidence-1
  - justification
  - what
- id: votes
  source: '0x6805008a6195b1937b97206ae5a15e5ae9426ed4'
  file: VEGETADelegate.sol
  lines:
  - 492
  - 502
  has: _delegates[delegator] = delegatee;
  says: the delegatee is stored for the holder and the holder's votes move to it
  for:
  - what
- id: direct
  source: '0x6805008a6195b1937b97206ae5a15e5ae9426ed4'
  file: VEGETADelegate.sol
  lines:
  - 377
  - 379
  has: return _delegate(msg.sender, delegatee);
  says: delegate stores the caller's own delegatee without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: wrapper
  source: '0xf057d77ba8ca6dc51427c1dfd66ddba0664fed54'
  file: VEGETADelegator.sol
  line: 1403
  has: (bool success, ) = implementation.delegatecall(msg.data);
  says: the delegator runs the implementation's code on its own storage
  for:
  - evidence-2
- id: sig
  call: '0xf057d77ba8ca6dc51427c1dfd66ddba0664fed54'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000bEEF'
  - 0
  - 4102444800
  - 27
  - '0x48cc02a9f201a0e6acab63da775eac7a78f105fbc15fcf28ea22fdbeb452d394'
  - '0x3888dcd4205a7862a32ec324173c9b2d4e64a63952fd1e5247783f678f60b836'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 0x
  says: a signature from a fresh account, sent by another address, is accepted at the block
  for:
  - what
- id: name
  call: '0xf057d77ba8ca6dc51427c1dfd66ddba0664fed54'
  fn: name()(string)
  is: VEGETA
  says: the delegator answers with the token name VEGETA
  for:
  - what
- id: supply
  call: '0xf057d77ba8ca6dc51427c1dfd66ddba0664fed54'
  fn: totalSupply()(uint256)
  is: 19708921613951001878998
  says: the token's whole supply is recorded at the delegator
  for:
  - what
- id: gov
  call: '0xf057d77ba8ca6dc51427c1dfd66ddba0664fed54'
  fn: gov()(address)
  is: '0x82b1726ec594265285476b46106b26a4d6db7025'
  says: the delegator's gov is 0x82b1726ec594265285476b46106b26a4d6db7025
  for:
  - admin
  - upgradeable
- id: setimpl
  source: '0xf057d77ba8ca6dc51427c1dfd66ddba0664fed54'
  file: VEGETADelegator.sol
  line: 1062
  has: 'require(msg.sender == gov, "VEGETADelegator::_setImplementation: Caller must be gov");'
  says: only gov can replace the implementation the delegator runs
  for:
  - admin
  - upgradeable
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f057d77b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-90, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The VEGETA token lives at the delegator 0xf057d77b, a UUPS proxy whose implementation slot 0x11 and
    implementation() name 0x6805008a. Its verified delegateBySig rebuilds the EIP-712 digest from the token''s name,
    chain id and address(this), recovers the signatory with ecrecover and reverts when nothing recovers, then records
    that signatory''s own delegation; delegate(address) does the same for msg.sender with no signature. The token''s
    whole supply (19,708.92 VEGETA) is recorded here and getCurrentVotes reads it, so the signed path is live. A
    holder whose account takes real code loses only the signature path, and an EIP-7702 delegation keeps working:
    PQ-19 migration notice, INFORMATIONAL.'
- who: "reader-90"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block. The delegator's implementation slot 0x11 and implementation() both name 0x6805008a, and its verified code's delegateBySig rebuilds the EIP-712 digest from the token's name, chain id and address(this), recovers the signatory with ecrecover and reverts when nothing recovers, while delegate(address) sets the caller's own delegation with no signature. The token's whole supply is recorded at the delegator and getCurrentVotes reads it, so the signed path is live. A holder whose account takes real code loses only the signature path, and an EIP-7702 delegation keeps working: PQ-19 migration notice, INFORMATIONAL."
  claims: "593faeb0452859d85b4d2015a41317ddb34dfabbf26766ab2207814e53c05df4"
related: []
---

## What happens

This is the VEGETA token: its whole supply is recorded here. A holder gives its votes to a delegate with an off-chain signature that anyone may submit. Once the holder's account takes real code, the recovery is empty and the call reverts. The direct call still sets a delegate, so nothing is locked.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x6805008a6195b1937b97206ae5a15e5ae9426ed4#code) recovers the signer with ECDSA and reverts when the recovery returns no address.
- [delegate](https://etherscan.io/address/0xf057d77ba8ca6dc51427c1dfd66ddba0664fed54#code) gives the caller the same delegation without a signature.
- The delegator runs that code: its [implementation](https://etherscan.io/address/0xf057d77ba8ca6dc51427c1dfd66ddba0664fed54#code) is 0x6805008a6195b1937b97206ae5a15e5ae9426ed4.

## Reviewer notes

### Mechanism

The address users call, 0xf057d77ba8ca6dc51427c1dfd66ddba0664fed54, is the delegator that holds the VEGETA token's state: name() answers VEGETA, totalSupply() the whole supply, and slot 0x11 holds the implementation 0x6805008a6195b1937b97206ae5a15e5ae9426ed4 that its functions delegatecall (VEGETADelegator.sol lines 1315-1334 and the fallback; delegateAndReturn at line 1403 forwards msg.data). The implementation's delegateBySig (VEGETADelegate.sol lines 390-431) rebuilds an EIP-712 digest from the name, chain id 1 and address(this), calls ecrecover (line 426), requires the recovered address to be non-zero (line 427), the nonce (428) and the expiry (429), then records the delegation for the signatory (line 430). Under EIP-8151 ecrecover returns nothing for an account with real code, so line 427 reverts for a holder whose account takes real code; an EIP-7702 delegation still recovers. delegate(delegatee) (line 377) stores the same delegation for msg.sender with no signature, and the holder's votes move with it (_delegate, lines 492-502). The source has one ecrecover call (line 426); no other function recovers a signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No gas amount is fixed: the delegator forwards all gas to the implementation (VEGETADelegator.sol line 1403) and the recovery gets all of it, so the extra cost cannot fail a call that has gas.
- Ruled out: The same act stays open by a direct call: delegate(address) stores the caller's delegatee (VEGETADelegate.sol line 377, _delegate at 492-502), so the verdict is the shortcut notice, not a lock.
- Ruled out: The signed path is live at the block: a signature from an account that never sent a transaction, submitted by a third address, returns without reverting (check sig), and the nonce guard sits on the same path (line 428).
- Ruled out: 0x6805008a6195b1937b97206ae5a15e5ae9426ed4 is the implementation this delegator runs (checks impl, slot11), and the token's name and whole supply are at the delegator (checks name, supply), so the card is the delegator's own.
- Ruled out: The implementation can be replaced by the delegator's gov, 0x82b1726ec594265285476b46106b26a4d6db7025, a verified Timelock (VEGETADelegator.sol line 1062): the team could change this path by an upgrade, and the card describes the code that runs at the block.
- Ruled out: Delegation writes the delegatee and the vote checkpoints only (VEGETADelegate.sol lines 492-521), and the transfer and approval functions take no signature, so no funds move by signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
