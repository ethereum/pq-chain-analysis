---
id: contract-1197a9c0-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit accepts only the owner's own key signature; approve still works for the holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1197a9c00ad14369c297bbee75d75d01fde3d403'
  code: bytecode
  code_url: https://etherscan.io/address/0x1197a9c00ad14369c297bbee75d75d01fde3d403#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Use approve directly instead of permit before moving the holder's account to real code.
evidence_level: bytecode
checks:
- id: supply
  call: '0x1197a9c00ad14369c297bbee75d75d01fde3d403'
  fn: totalSupply()(uint256)
  args: []
  says: the total supply is 1,000,000,000 tokens at 18 decimals, so holders exist
  is: '1000000000000000000000000000'
  for:
  - what
- id: ok
  call: '0x1197a9c00ad14369c297bbee75d75d01fde3d403'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xC02EF33E0C88130F2B7623A6E9981f2891Ec22c1'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4000000000'
  - '27'
  - '0x5dd49dd72bea064494d54980ae4670d6938c5775295d689bdeaa2a26eaa82c68'
  - '0x2fa0261fcc0625627cbd8f5d97f82d5cf5e6aa8a51e023cab81211c95ceb154e'
  says: permit accepts a signature made by the owner's key (a throwaway key with no code) at nonce 0, so the signed
    path runs
  is: ''
  for:
  - evidence-1
  - justification
  - what
- id: bad
  call: '0x1197a9c00ad14369c297bbee75d75d01fde3d403'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xC02EF33E0C88130F2B7623A6E9981f2891Ec22c1'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4000000000'
  - '27'
  - '0x6751cda3b41a1429cd6e235d0ac8a9e6ce16eb04abb478c515b3f483df6aa1a6'
  - '0x1cd7358d505da61f878296adf4c58aaf606804e5a2ddb25bd896c5671ce03222'
  says: the same permit call with a signature from another key reverts
  reverts_with: '0x8baa579f'
  for:
  - evidence-1
  - what
- id: bad1271
  call: '0x1197a9c00ad14369c297bbee75d75d01fde3d403'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xC02EF33E0C88130F2B7623A6E9981f2891Ec22c1'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4000000000'
  - '27'
  - '0x6751cda3b41a1429cd6e235d0ac8a9e6ce16eb04abb478c515b3f483df6aa1a6'
  - '0x1cd7358d505da61f878296adf4c58aaf606804e5a2ddb25bd896c5671ce03222'
  says: 'the same call, with the owner given code that answers the ERC-1271 magic value, still reverts: no ERC-1271
    branch is asked'
  reverts_with: '0x8baa579f'
  override:
    '0xc02ef33e0c88130f2b7623a6e9981f2891ec22c1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x1197a9c00ad14369c297bbee75d75d01fde3d403'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0xC02EF33E0C88130F2B7623A6E9981f2891Ec22c1'
  says: the holder can still call approve itself
  is: 'true'
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x1197a9c0, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL (candidate, bytecode evidence: unverified code): permit is live and rejects
    a wrong-key signature even when the owner has ERC-1271 code, approve works; refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks ok/bad/bad1271/approve read that permit works with the owner's key, reverts 0x8baa579f for another key even with ERC-1271 code at the owner, and approve works; supply nonzero."
  claims: "379ae2261ae173592e862ff59bdd4a112e838f1d82d46902112bfb90662989d0"
related: []
---

## What happens

This token has a permit function and a nonzero supply, and it accepts a valid signature from the owner's key. Giving the owner code that answers the ERC-1271 magic value does not make a wrong signature pass. The holder can still call approve itself.

## Evidence

- [Contract bytecode](https://etherscan.io/address/0x1197a9c00ad14369c297bbee75d75d01fde3d403#code): permit accepts the owner's key signature and rejects a wrong one even when the owner has ERC-1271 code.

## Reviewer notes

### Mechanism

ok passes for a signature by the owner's key; bad and bad1271 are the same call with another key's signature, bad1271 adding ERC-1271 stub code at the owner, and both revert alike.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch for owners with code: bad1271 reverts like bad.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
