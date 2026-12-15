---
id: contract-a15a573c-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A permit signature is not passed to an owner's ERC-1271 code; the holder's direct approve call stays
  open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa15a573c28e262954143558d22f6ce3b779359cc'
  code: bytecode
  code_url: https://etherscan.io/address/0xa15a573c28e262954143558d22f6ce3b779359cc#code
  proxy_of: '0x1cd4801af72fb6dfda3660feee4e284bca22477d'
  copies: 1
  upgradeable: 'yes'
  admin: '0x335c132e214a777dbe747ee81386adcdfdc460a0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Approve with a direct call instead of a permit signature before moving the account to real code.
evidence_level: bytecode
checks:
- id: good
  call: '0xa15a573c28e262954143558d22f6ce3b779359cc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2c74b7Bc45107849585956CF0c116dd424D18A80'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '27'
  - '0xbc510fb44b6420f53d9efc73c82d58d68dc4dd09ecd0a494011d5741ebac6caf'
  - '0x1a9095fc356f111e6783fa20cb0312499f674c68c79d0b0f18930df07a2f17f4'
  is: ''
  says: a permit signed by a throwaway key for itself is accepted
  for:
  - evidence-1
  - what
- id: bad
  call: '0xa15a573c28e262954143558d22f6ce3b779359cc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x2c74b7Bc45107849585956CF0c116dd424D18A80'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '27'
  - '0xde1a34a07e7cbfa05740deb66594025e1d307d68b31da9cd82d9885c16861b27'
  - '0x2807deb422e208f0a6207b79986d682682a934cfb3463ca76eadab301b17707b'
  reverts_with: '0x4b800e46000000000000000000000000e91dd180a801e1e8757fce8422dba63a8f1ae6540000000000000000000000002c74b7bc45107849585956cf0c116dd424d18a80'
  says: a permit signed by another key reverts with the recovered address and the owner
  for:
  - what
- id: stub-bad
  call: '0xa15a573c28e262954143558d22f6ce3b779359cc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x2c74b7Bc45107849585956CF0c116dd424D18A80'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '4102444800'
  - '27'
  - '0xde1a34a07e7cbfa05740deb66594025e1d307d68b31da9cd82d9885c16861b27'
  - '0x2807deb422e208f0a6207b79986d682682a934cfb3463ca76eadab301b17707b'
  override:
    '0x2c74b7bc45107849585956cf0c116dd424d18a80':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46000000000000000000000000e91dd180a801e1e8757fce8422dba63a8f1ae6540000000000000000000000002c74b7bc45107849585956cf0c116dd424d18a80'
  says: the same call with code at the owner that answers the ERC-1271 magic value reverts the same
  for:
  - justification
  - what
- id: stub-answers
  call: '0x2c74b7bc45107849585956cf0c116dd424d18a80'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  override:
    '0x2c74b7bc45107849585956cf0c116dd424d18a80':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e'
  says: the stub code answers the ERC-1271 magic value
  for:
  - what
- id: no1271
  bytecode: '0x1cd4801af72fb6dfda3660feee4e284bca22477d'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no isValidSignature selector
  for:
  - justification
  - what
- id: approve
  call: '0xa15a573c28e262954143558d22f6ce3b779359cc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x2c74b7bc45107849585956cf0c116dd424d18a80'
  is: 'true'
  says: a direct approve from the owner address returns true
  for:
  - action
  - evidence-1
  - what
- id: approve-stub
  call: '0xa15a573c28e262954143558d22f6ce3b779359cc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x2c74b7bc45107849585956cf0c116dd424d18a80'
  override:
    '0x2c74b7bc45107849585956cf0c116dd424d18a80':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: 'true'
  says: the same direct approve with that code at the owner address returns true
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xa15a573c28e262954143558d22f6ce3b779359cc'
  fn: totalSupply()(uint256)
  args: []
  is: '100000000000000000000000000000'
  says: total supply reads 1e29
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
- who: r-0xa15a573c, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: 'agree: wording (minor): header says unnamed while name() reads ChiliCoin; card does not use a wrong name,
    so no change required; Questions: the upgradeability question can be answered (UUPS selectors in the implementation,
    owner() 0x335c...), but the card may stay a candidate'
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A permit signature is not passed to an owner''s ERC-1271 code; the holder''s
    direct approve call stays open. (candidate); the refuter was agree, with these remarks the reader accepted as
    wording or stated limits: wording (minor): header says unnamed while name() reads ChiliCoin; card does not use
    a wrong name, so no change required; Questions: the upgradeability question can be answered (UUPS selectors
    in the implementation, owner() 0x335c...), but the card may stay a .'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: good/bad differentials, stub-bad changes only the owner's code and still reverts, no1271 finds no 1626ba7e in the implementation, approve and approve-stub return true, supply read."
  claims: "6843cf8339fd8598d123e1d165fbe9bcf9e153ce6839ad70edee9ddf886e6878"
related: []
---

## What happens

A permit with a valid signature succeeds; one signed by another key reverts. Code at the owner that answers the ERC-1271 magic value does not change that revert. The holder's direct approve call still succeeds. Total supply reads 100000000000000000000000000000 units.

## Evidence

- [The token](https://etherscan.io/address/0xa15a573c28e262954143558d22f6ce3b779359cc#code) runs the permit and approve calls read here.

## Reviewer notes

### Mechanism

good: a valid signature is accepted. bad: another key's signature reverts. stub-bad: the same call with code at the owner that returns the magic value (stub-answers) reverts the same. no1271: the implementation holds no isValidSignature selector. approve and approve-stub: the direct call returns true without and with that code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: stub-bad and no1271 show none.

### Questions

- Is the implementation upgradeable? Its source is not verified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
