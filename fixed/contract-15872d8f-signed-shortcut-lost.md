---
id: contract-15872d8f-signed-shortcut-lost
format: 2
title: Sudo Inu LP permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed route stops for such a holder; approve still works from its own account, and the
  total supply is 0.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15872d8f94d62205e557c91ade9e6b44c81c0e8b'
  code: bytecode
  code_url: https://etherscan.io/address/0x15872d8f94d62205e557c91ade9e6b44c81c0e8b#code
  copies: 5
  family: c8e2e9beaefa08bf1586a04856a250fc
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve from your own account instead of permit before moving your account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x15872d8f94d62205e557c91ade9e6b44c81c0e8b'
  fn: name()(string)
  is: Sudo Inu LP
  says: the contract's name() returns Sudo Inu LP
  for:
  - what
- id: supply
  call: '0x15872d8f94d62205e557c91ade9e6b44c81c0e8b'
  fn: totalSupply()(uint256)
  is: '0'
  says: the total supply is 0 at the block
  for:
  - justification
  - what
- id: valid
  call: '0x15872d8f94d62205e557c91ade9e6b44c81c0e8b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xf39Fd6e51aad88F6F4ce6aB8827279cffFb92266'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0xbe4c9e35cb8fa7d8a3c98761855fd12e3e7890f4ae23027770456fe7ecc4de4e'
  - '0x511096724b63f53b9661b42619af7cc046e73a4b81e864ef7dbc14b60097ff89'
  says: permit runs without reverting for a signature made by the named owner's key
  is: []
  for:
  - evidence-1
  - what
- id: wrong
  call: '0x15872d8f94d62205e557c91ade9e6b44c81c0e8b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0xbe4c9e35cb8fa7d8a3c98761855fd12e3e7890f4ae23027770456fe7ecc4de4e'
  - '0x511096724b63f53b9661b42619af7cc046e73a4b81e864ef7dbc14b60097ff89'
  says: the same signature with another owner reverts with INVALID_SIGNER
  reverts_with: INVALID_SIGNER
  for:
  - what
- id: nocode
  call: '0x15872d8f94d62205e557c91ade9e6b44c81c0e8b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000001234'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0xbe4c9e35cb8fa7d8a3c98761855fd12e3e7890f4ae23027770456fe7ecc4de4e'
  - '0x511096724b63f53b9661b42619af7cc046e73a4b81e864ef7dbc14b60097ff89'
  says: with the owner an account with no code, the signature of another key reverts with INVALID_SIGNER
  reverts_with: INVALID_SIGNER
  for:
  - notes
- id: stub
  call: '0x15872d8f94d62205e557c91ade9e6b44c81c0e8b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000001234'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0xbe4c9e35cb8fa7d8a3c98761855fd12e3e7890f4ae23027770456fe7ecc4de4e'
  - '0x511096724b63f53b9661b42619af7cc046e73a4b81e864ef7dbc14b60097ff89'
  says: 'the same call with the owner given code that answers the ERC-1271 magic value reverts with INVALID_SIGNER
    too: no ERC-1271 path'
  reverts_with: INVALID_SIGNER
  override:
    '0x0000000000000000000000000000000000001234':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: stubok
  call: '0x0000000000000000000000000000000000001234'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0x
  is: '0x1626ba7e'
  override:
    '0x0000000000000000000000000000000000001234':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub code does answer the ERC-1271 magic value
  for:
  - what
- id: approve
  call: '0x15872d8f94d62205e557c91ade9e6b44c81c0e8b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x0000000000000000000000000000000000001234'
  is: 'true'
  says: approve succeeds when called from the holder's own account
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
- who: r-0x15872d8f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL candidate at bytecode level: permit accepts only the named owner''s signature,
    approve works; dormant (total supply 0); refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts INVALID_SIGNER for an owner with ERC-1271 stub code exactly as for no code (stub vs nocode, one variable); approve from own account succeeds; totalSupply reads 0"
  claims: "e12a213c6cbbd17248b110cb9fabd47715d619791ba334440a75b55b64b02428"
related: []
---

## What happens

The contract named Sudo Inu LP accepts a permit only for a signature by the named owner; owner code that answers ERC-1271 is not asked. A holder whose account takes real code loses permit; approve still works. The total supply is 0, so the signed route is dormant.

## Evidence

- [Contract code page](https://etherscan.io/address/0x15872d8f94d62205e557c91ade9e6b44c81c0e8b#code): unverified code, read by calls at the block.

## Reviewer notes

### Mechanism

valid: permit passes for a signature by the owner's key; wrong: the same signature with another owner reverts; nocode and stub: identical calls, one with ERC-1271-answering code at the owner (stubok shows it answers), both revert with the same reason.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: stub reverts the same as nocode.
- Ruled out: a closed path: supply shows 0, but a mint route is not read, so it is not called closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
