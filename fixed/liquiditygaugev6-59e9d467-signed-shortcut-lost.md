---
id: liquiditygaugev6-59e9d467-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; the direct approve still works, so the holder can act by another
  path.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x59e9d4672aaeb08c250f9c61484c9447456495a8'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0x59e9d4672aaeb08c250f9c61484c9447456495a8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve with a direct call, not a signature, once the account takes real code.
evidence_level: source
checks:
- id: permitsrc
  source: '0x59e9d4672aaeb08c250f9c61484c9447456495a8'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit accepts a signature only when ecrecover returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: approvesrc
  source: '0x59e9d4672aaeb08c250f9c61484c9447456495a8'
  file: LiquidityGaugeV6.vy
  line: 527
  has: self.allowance[msg.sender][_spender] = _value
  says: approve sets the caller's allowance directly
  for:
  - action
  - justification
- id: permitok
  call: '0x59e9d4672aaeb08c250f9c61484c9447456495a8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 99999999999
  - 27
  - '0xd8c816fc9fe80cafb1235094ffcc5418a2719773517085a9820ec33f42ba8cfa'
  - '0x5efa49357d3eba58a4737c3401a3e2e7de77a77080310fe41ff505128435c51a'
  is: true
  says: a valid permit signature of a throwaway key is accepted
  for:
  - what
- id: permitstub
  call: '0x59e9d4672aaeb08c250f9c61484c9447456495a8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 99999999999
  - 27
  - '0xd8c816fc9fe80cafb1235094ffcc5418a2719773517085a9820ec33f42ba8cfa'
  - '0x5efa49357d3eba58a4737c3401a3e2e7de77a77080310fe41ff505128435c51a'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: an owner whose code answers the ERC-1271 magic value is refused when the signature is not its own
  for:
  - what
- id: approvecall
  call: '0x59e9d4672aaeb08c250f9c61484c9447456495a8'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  from: '0x00000000000000000000000000000000000000bb'
  is: true
  says: approve works from a holder's own address
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x59e9d4672aaeb08c250f9c61484c9447456495a8'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply is 0
  for:
  - what
- id: killed
  call: '0x59e9d4672aaeb08c250f9c61484c9447456495a8'
  fn: is_killed()(bool)
  is: true
  says: the killed flag reads true
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x59e9d467, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-99, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    supply 0, killed flag true; refuter agreed, no objections.'
- who: "reader-99"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover == _owner (LiquidityGaugeV6.vy:573); permitstub reverts for an ERC-1271 owner; approve works directly (line 527, approvecall); supply 0 and is_killed true were read."
  claims: "2459a2dd7866149af8a5ec56ebbcb3c5c36c88b816056296265b0b887a372e72"
related: []
---

## What happens

Permit approves a spender when ecrecover returns the owner. An owner whose code answers the ERC-1271 magic value is not asked, so holders whose accounts take real code lose permit; approve still works. Total supply is 0 and no one holds a balance at the block; the killed flag reads true.

## Evidence

- [permit](https://etherscan.io/address/0x59e9d4672aaeb08c250f9c61484c9447456495a8#code) requires ecrecover of the digest to equal the owner.

## Reviewer notes

### Mechanism

permitsrc: the permit function accepts only if ecrecover returns the owner. permitok: a valid signature by a throwaway key is accepted. permitstub: an owner whose code returns the ERC-1271 magic value is not accepted with another signer's signature, so no ERC-1271 branch is asked. approvesrc and approvecall: the direct approve sets the allowance for the caller.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permitstub shows an owner whose code answers the magic value is still refused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
