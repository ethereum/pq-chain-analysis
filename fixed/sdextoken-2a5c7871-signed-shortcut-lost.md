---
id: sdextoken-2a5c7871-signed-shortcut-lost
format: 2
title: Delegation by signature stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses delegateBySig; the holder's own delegate call still
  delegates.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a5c78712006e777ac89e7423c26c892a0103dc2'
  name: SdexToken
  code: verified
  code_url: https://etherscan.io/address/0x2a5c78712006e777ac89e7423c26c892a0103dc2#code
  copies: 2
  family: 8b586e4531f3606a93e492f8b263ff47
  upgradeable: 'no'
  admin: '0xa1f2fb8b77a7d5651c59b44f7a509785cdc49ed5'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Delegate with the holder's own delegate call before moving the account to real code.
evidence_level: source
checks:
- id: sigfn
  source: '0x2a5c78712006e777ac89e7423c26c892a0103dc2'
  file: SdexToken.sol
  line: 877
  has: function delegateBySig(
  says: the signed function is delegateBySig
  for:
  - evidence-1
  - justification
  - what
- id: sigbody
  source: '0x2a5c78712006e777ac89e7423c26c892a0103dc2'
  file: SdexToken.sol
  lines:
  - 877
  - 918
  has: address signatory = ecrecover(digest, v, r, s);
  says: the whole delegateBySig body recovers the signatory with ecrecover
  for:
  - notes
- id: ecrecover
  source: '0x2a5c78712006e777ac89e7423c26c892a0103dc2'
  file: SdexToken.sol
  line: 913
  has: address signatory = ecrecover(digest, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: sigact
  source: '0x2a5c78712006e777ac89e7423c26c892a0103dc2'
  file: SdexToken.sol
  line: 917
  has: return _delegate(signatory, delegatee);
  says: the recovered signer's votes are delegated
  for:
  - evidence-1
  - justification
  - what
- id: dirfn
  source: '0x2a5c78712006e777ac89e7423c26c892a0103dc2'
  file: SdexToken.sol
  line: 864
  has: function delegate(address delegatee) external {
  says: the direct function is delegate
  for:
  - action
  - evidence-2
  - justification
  - what
- id: diract
  source: '0x2a5c78712006e777ac89e7423c26c892a0103dc2'
  file: SdexToken.sol
  line: 865
  has: return _delegate(msg.sender, delegatee);
  says: the caller's votes are delegated
  for:
  - action
  - evidence-2
  - justification
  - what
- id: namesrc
  source: '0x2a5c78712006e777ac89e7423c26c892a0103dc2'
  file: SdexToken.sol
  line: 800
  has: contract SdexToken is
  says: the contract is named SdexToken
  for:
  - name
- id: no1271
  selector: '0x2a5c78712006e777ac89e7423c26c892a0103dc2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: supply
  call: '0x2a5c78712006e777ac89e7423c26c892a0103dc2'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply reads 0
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x2a5c7871, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses delegateBySig; the holder''s
    own delegate call still delegates.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every sentence is backed: delegateBySig (SdexToken.sol:877-918) recovers with ecrecover at 913 and delegates at 917; delegate (864-865) delegates msg.sender; 1626ba7e absent; totalSupply 0"
  claims: "2ce63e22d2f1e9abdca31e998be8d6f420a4408e0d6e5fb6c9213d02092a9952"
related: []
---

## What happens

delegateBySig recovers the signer with ECDSA and delegates that signer's votes to the delegatee. The holder's own delegate call delegates the holder's votes. The contract has no ERC-1271 selector. Total supply reads 0.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x2a5c78712006e777ac89e7423c26c892a0103dc2#code) recovers the signer with ECDSA and delegates for that signer.
- [delegate](https://etherscan.io/address/0x2a5c78712006e777ac89e7423c26c892a0103dc2#code) delegates for the caller.

## Reviewer notes

### Mechanism

sigbody shows the whole delegateBySig body; ecrecover shows the recovery; sigact the delegation for the recovered signer; dirfn and diract the caller's own delegation; no1271 the absent selector.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: no1271 shows the selector absent from the runtime code, and sigbody covers the whole signed function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
