---
id: contract-6e9f45f1-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder whose account takes real code loses permit; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e9f45f165c0a126c82bb45b560fb26b77558216'
  code: bytecode
  code_url: https://etherscan.io/address/0x6e9f45f165c0a126c82bb45b560fb26b77558216#code
  copies: 2
  family: 594ba1b70f3c04958a10b1ca674d33d0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve by a direct call instead of permit before moving an account to real code.
evidence_level: bytecode
checks:
- id: supply
  call: '0x6e9f45f165c0a126c82bb45b560fb26b77558216'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000'
  says: total supply is 1e18
  for:
  - what
- id: valid
  call: '0x6e9f45f165c0a126c82bb45b560fb26b77558216'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xCf03Dd0a894Ef79CB5b601A43C4b25E3Ae4c67eD'
  - '0x00000000000000000000000000000000000b0b00'
  - '1'
  - '99999999999'
  - '27'
  - '0x3482894065cfe18f5872a9722e66b389b5676f2d6fa06cf1cdf8c4efc949e70c'
  - '0x29660bab1929159459b09653f8e071a280222bcc03d21fc529b8f4ba2aff4f97'
  is: []
  says: permit with a valid signature of the throwaway key 0xCf03…67eD runs to its end
  for:
  - justification
  - what
- id: plain
  call: '0x6e9f45f165c0a126c82bb45b560fb26b77558216'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000a11ce'
  - '0x00000000000000000000000000000000000b0b00'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: '0xf645eedf'
  says: permit with a bad signature for an account with no code reverts with 0xf645eedf
  for:
  - what
- id: stub
  call: '0x6e9f45f165c0a126c82bb45b560fb26b77558216'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000a11ce'
  - '0x00000000000000000000000000000000000b0b00'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  reverts_with: '0xf645eedf'
  override:
    '0x00000000000000000000000000000000000a11ce':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: 'the same call with the owner given code that answers the ERC-1271 magic value reverts the same way: the
    code is never asked'
  for:
  - justification
  - what
- id: direct
  call: '0x6e9f45f165c0a126c82bb45b560fb26b77558216'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000b0b00'
  - '1'
  from: '0x00000000000000000000000000000000000a11ce'
  is: 'true'
  says: the holder can approve by a direct call
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x6e9f45f165c0a126c82bb45b560fb26b77558216'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector 0x1626ba7e does not occur in the runtime code
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x6e9f45f1, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-100, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works; refuter agreed, no objections.'
- who: "reader-100"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is a plain read: totalSupply 1e18, valid permit runs, bad-signature permit reverts the same with an ERC-1271 stub at the owner, direct approve works, selector 1626ba7e absent."
  claims: "86d69b68368c60718dfce0a6634a9ba9e1630c14f29346398d403258918603fb"
related: []
---

## What happens

Total supply is 1e18. A valid permit signature is accepted. An owner given code that answers the ERC-1271 magic value is not asked: the same bad signature reverts. A holder whose account takes real code loses permit; approve still works.

## Evidence

- [Contract code](https://etherscan.io/address/0x6e9f45f165c0a126c82bb45b560fb26b77558216#code): the ERC-1271 selector does not occur in the runtime code.

## Reviewer notes

### Mechanism

valid: a valid signature is accepted. plain and stub: a bad signature reverts the same with or without answering code at the owner. no1271: selector absent. direct: approve works from the holder.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch: stub shows it is not asked, no1271 shows the selector absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
