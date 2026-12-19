---
id: contract-803c8c66-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x803c8c66c1974b680670f1b67ac2a99ab60130d2'
  code: bytecode
  code_url: https://etherscan.io/address/0x803c8c66c1974b680670f1b67ac2a99ab60130d2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, once the account takes real code.
evidence_level: bytecode
checks:
- id: selectors
  selector: '0x803c8c66c1974b680670f1b67ac2a99ab60130d2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code holds the permit selector
  for:
  - notes
- id: supply
  call: '0x803c8c66c1974b680670f1b67ac2a99ab60130d2'
  fn: totalSupply()(uint256)
  is: '63248886508598182426'
  says: total supply is 63248886508598182426 and the permit path runs below
  for:
  - notes
- id: live
  call: '0x803c8c66c1974b680670f1b67ac2a99ab60130d2'
  data: '0xd505accf000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c6b700f2d703fdbc9b09b7d5eca347bd722983b6a93fd0449a60660a85e168085599532630675cd71311d29fed3817c4b71b4d1b486cd8031f9d0669cc72ab073'
  is: 0x
  says: a permit signed by a throwaway key for its own address, an owner with no code, executes
  for:
  - what
- id: wrong
  call: '0x803c8c66c1974b680670f1b67ac2a99ab60130d2'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000bb00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c6b700f2d703fdbc9b09b7d5eca347bd722983b6a93fd0449a60660a85e168085599532630675cd71311d29fed3817c4b71b4d1b486cd8031f9d0669cc72ab073'
  reverts_with: BAL#504
  says: the same signature for a different owner reverts, so the signature is what is checked
  for:
  - notes
- id: nocode
  call: '0x803c8c66c1974b680670f1b67ac2a99ab60130d2'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000cc00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c6b700f2d703fdbc9b09b7d5eca347bd722983b6a93fd0449a60660a85e168085599532630675cd71311d29fed3817c4b71b4d1b486cd8031f9d0669cc72ab073'
  reverts_with: BAL#504
  says: an owner address with no code and a signature that is not its own is refused
  for:
  - notes
- id: stub
  call: '0x803c8c66c1974b680670f1b67ac2a99ab60130d2'
  data: '0xd505accf00000000000000000000000000000000000000000000000000000000000000cc00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c6b700f2d703fdbc9b09b7d5eca347bd722983b6a93fd0449a60660a85e168085599532630675cd71311d29fed3817c4b71b4d1b486cd8031f9d0669cc72ab073'
  override:
    '0x00000000000000000000000000000000000000cc':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: BAL#504
  says: 'the same call with ERC-1271-answering code at the owner is still refused: no ERC-1271 branch'
  for:
  - evidence-1
  - what
- id: today
  call: '0x803c8c66c1974b680670f1b67ac2a99ab60130d2'
  data: '0xd505accf000000000000000000000000cf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c6b700f2d703fdbc9b09b7d5eca347bd722983b6a93fd0449a60660a85e168085599532630675cd71311d29fed3817c4b71b4d1b486cd8031f9d0669cc72ab073'
  is: 0x
  override:
    '0xcf03dd0a894ef79cb5b601a43c4b25e3ae4c67ed':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: today a valid signature of an owner whose account holds code is accepted, which EIP-8151 would refuse
  for:
  - evidence-1
  - justification
  - what
- id: approve
  call: '0x803c8c66c1974b680670f1b67ac2a99ab60130d2'
  data: '0x095ea7b300000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x00000000000000000000000000000000000000cc'
  override:
    '0x00000000000000000000000000000000000000cc':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: an owner address that holds code can still approve directly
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
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works (candidate, bytecode evidence: unverified code). The refuter was unsure only
    about checks that cannot run on unverified bytecode (children, EIP-8151 replay); no claim was objected to.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks live, today, stub, nocode and approve back each sentence: permit by owner signature runs, code-holding owner accepted today, ERC-1271 stub refused, direct approve returns true."
  claims: "9c5176d52cce8aa60ef189317490b977667f610465c5e8d3e7fa5141f9b262b6"
related: []
---

## What happens

The token accepts a permit signed by the owner's key. A key that moves to real code stops being recovered under EIP-8151. Code at the owner that answers ERC-1271 is not asked. A direct approve still works.

## Evidence

- [Code page](https://etherscan.io/address/0x803c8c66c1974b680670f1b67ac2a99ab60130d2#code): a permit signed by an owner address that holds code is accepted today, and refused when code answers ERC-1271 instead.

## Reviewer notes

### Mechanism

selectors shows the permit selector. live and wrong show the signature decides; today shows an owner that holds code is accepted on its own signature; stub and nocode show code answering ERC-1271 changes nothing; approve shows the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a closed path: live runs the permit for an owner with no code, and supply is nonzero.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
