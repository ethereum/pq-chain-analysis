---
id: contract-acc96f93-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A bad signature reverts the same with or without ERC-1271-answering owner code; a direct approve
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xacc96f93cbc95f1a7f4ecb480303f69200de2dd0'
  code: bytecode
  code_url: https://etherscan.io/address/0xacc96f93cbc95f1a7f4ecb480303f69200de2dd0#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc15fcd4d0ad6cbda647127b62bc7a0ffb4511254'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: bytecode
checks:
- id: good
  call: '0xacc96f93cbc95f1a7f4ecb480303f69200de2dd0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xfc3baDf85d6bb5Ca06E3b30Fb2De569041E61D11'
  - '0x000000000000000000000000000000000000dEaD'
  - '5'
  - '1099511627776'
  - '27'
  - '0xab106bd36d65d955bed0b8d7d48f9af1e989699e8eaa5e3de4053c97f25956b2'
  - '0x6902b55201136304a3af09a3680bc8a6b50c1629a2af17dd9f12736d4f4cb8f0'
  is: []
  says: a permit signed by the owner's own key is accepted
  for:
  - what
- id: bad
  call: '0xacc96f93cbc95f1a7f4ecb480303f69200de2dd0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xfc3baDf85d6bb5Ca06E3b30Fb2De569041E61D11'
  - '0x000000000000000000000000000000000000dEaD'
  - '5'
  - '1099511627776'
  - '27'
  - '0xd7c2c753b0d9f07610a2568f900633922cf7ab07cdb132fcbc20df51b29dfe63'
  - '0x0b282cab9655fb86f8af24a5cbb04a23e93de39877814d040e145b69505a19fe'
  reverts_with: '0x4b800e46000000000000000000000000b040f2c54b80cde9e60c4e13c9f18c94ac0e77d3000000000000000000000000fc3badf85d6bb5ca06e3b30fb2de569041e61d11'
  says: a signature by another key is refused
  for:
  - evidence-1
  - justification
  - what
- id: badstub
  call: '0xacc96f93cbc95f1a7f4ecb480303f69200de2dd0'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xfc3baDf85d6bb5Ca06E3b30Fb2De569041E61D11'
  - '0x000000000000000000000000000000000000dEaD'
  - '5'
  - '1099511627776'
  - '27'
  - '0xd7c2c753b0d9f07610a2568f900633922cf7ab07cdb132fcbc20df51b29dfe63'
  - '0x0b282cab9655fb86f8af24a5cbb04a23e93de39877814d040e145b69505a19fe'
  override:
    '0xfc3badf85d6bb5ca06e3b30fb2de569041e61d11':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46000000000000000000000000b040f2c54b80cde9e60c4e13c9f18c94ac0e77d3000000000000000000000000fc3badf85d6bb5ca06e3b30fb2de569041e61d11'
  says: the same call with code at the owner that answers the ERC-1271 magic value is refused the same way
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xacc96f93cbc95f1a7f4ecb480303f69200de2dd0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: approve
  call: '0xacc96f93cbc95f1a7f4ecb480303f69200de2dd0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '5'
  from: '0xfc3baDf85d6bb5Ca06E3b30Fb2De569041E61D11'
  is: true
  says: a direct approve from the owner succeeds
  for:
  - justification
  - what
- id: supply
  call: '0xacc96f93cbc95f1a7f4ecb480303f69200de2dd0'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: total supply reads 1e27
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xacc96f93, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: badstub uses a signature by another key, so it shows nothing about a permit by a holder
    with code; no check supports the sentence; what-3: no check gives the owner EIP-7702 delegation code; the ''unaffected''
    sentence is unsupported; evidence-1 says nothing about the change; header says ''Code: bytecode'' with no function
    names, fine, but token has no named source so what-2/what-3 should be dropped or made a question (the card was
    edited after this answer)'
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works (candidate, bytecode evidence: unverified code). The first refuter objected
    to two sentences no check backed (a holder-with-code reading of the differential, EIP-7702); the author reworded
    the card and resubmitted.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: good/bad/badstub/no1271/approve/supply checks back each sentence: valid permit accepted, bad signature reverts identically with ERC-1271-answering owner code, direct approve succeeds."
  claims: "265dcda81d15ca54912f55c151e7f99d337be85efe21fb78e683a2b9a4fc8341"
related: []
---

## What happens

This token accepts a signed permit when the signature is valid, and its total supply is 1e27. A permit whose signature does not recover to the owner reverts, with and without owner code that answers the ERC-1271 magic value. A direct approve from the owner succeeds.

## Evidence

- [Contract code](https://etherscan.io/address/0xacc96f93cbc95f1a7f4ecb480303f69200de2dd0#code): a bad signature reverts the same with and without ERC-1271-answering owner code.

## Reviewer notes

### Mechanism

good shows a valid permit signature is accepted; bad and badstub show a signature that does not recover to the owner reverts identically with and without code at the owner that returns the ERC-1271 magic value; no1271 shows the final ERC-1271 selector is absent from the code; approve shows the direct call works from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch for owners with code: badstub reverts like bad, and no1271 shows the selector absent.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
