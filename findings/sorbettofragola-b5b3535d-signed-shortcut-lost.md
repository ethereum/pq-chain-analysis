---
id: sorbettofragola-b5b3535d-signed-shortcut-lost
format: 2
title: Popsicle LP V3 DAI/WETH permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed route stops for such a holder; approve still works from its own account, and the
  total supply is 0.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5b3535d78535b39c2094cd5f9ab442dacdc2a7b'
  name: SorbettoFragola
  code: verified
  code_url: https://etherscan.io/address/0xb5b3535d78535b39c2094cd5f9ab442dacdc2a7b#code
  copies: 7
  family: f75b6875eea15c8054da910b14be5546
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve from your own account instead of permit before moving your account to real code.
evidence_level: source
checks:
- id: cname
  source: '0xb5b3535d78535b39c2094cd5f9ab442dacdc2a7b'
  file: SorbettoFragola.sol
  line: 2262
  has: contract SorbettoFragola is ERC20Permit
  says: the contract is named SorbettoFragola
  for:
  - name
  - what
- id: name
  call: '0xb5b3535d78535b39c2094cd5f9ab442dacdc2a7b'
  fn: name()(string)
  says: name() returns Popsicle LP V3 DAI/WETH
  is: Popsicle LP V3 DAI/WETH
  for:
  - notes
- id: supply
  call: '0xb5b3535d78535b39c2094cd5f9ab442dacdc2a7b'
  fn: totalSupply()(uint256)
  says: the total supply is 0 at the block
  is: '0'
  for:
  - justification
  - what
- id: src
  source: '0xb5b3535d78535b39c2094cd5f9ab442dacdc2a7b'
  file: SorbettoFragola.sol
  lines:
  - 1712
  - 1713
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - evidence-1
  - what
- id: valid
  call: '0xb5b3535d78535b39c2094cd5f9ab442dacdc2a7b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0xB59E2985C1dF1DE297E7f68cA02a4E81850b0CD0'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0xaafc153a190a68b9c54f200991320511da4e4d582844a60eab0c369ddd4f7fc3'
  - '0x27ece6a32a3839387984b4f4704cb7709be2bd0b18cd75ab11da3411f322bfa9'
  says: permit runs without reverting for a signature made by the owner's key
  is: []
  for:
  - what
- id: wrong
  call: '0xb5b3535d78535b39c2094cd5f9ab442dacdc2a7b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000001234'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0xaafc153a190a68b9c54f200991320511da4e4d582844a60eab0c369ddd4f7fc3'
  - '0x27ece6a32a3839387984b4f4704cb7709be2bd0b18cd75ab11da3411f322bfa9'
  says: the same signature with another owner reverts with IS
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000024953000000000000000000000000000000000000000000000000000000000000'
  for:
  - what
- id: stub
  call: '0xb5b3535d78535b39c2094cd5f9ab442dacdc2a7b'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000001234'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '4102444800'
  - '27'
  - '0xaafc153a190a68b9c54f200991320511da4e4d582844a60eab0c369ddd4f7fc3'
  - '0x27ece6a32a3839387984b4f4704cb7709be2bd0b18cd75ab11da3411f322bfa9'
  says: 'the same call with the owner given code that answers the ERC-1271 magic value reverts with IS too: no ERC-1271
    path'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000024953000000000000000000000000000000000000000000000000000000000000'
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
  override:
    '0x0000000000000000000000000000000000001234':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the stub code does answer the ERC-1271 magic value
  is: '0x1626ba7e'
  for:
  - what
- id: approve
  call: '0xb5b3535d78535b39c2094cd5f9ab442dacdc2a7b'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x0000000000000000000000000000000000001234'
  says: approve succeeds when called from the holder's own account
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
- who: r-0xb5b3535d, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit or signed route is ECDSA-only (no ERC-1271 branch: a same-call
    differential with and without code at the owner) while the direct call (approve, delegate or vote) still works;
    the card states its live or dormant state from the guards read; unverified code stays a candidate at bytecode
    level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires signer == owner (SorbettoFragola.sol:1712-1713); stub with ERC-1271 code reverts IS like wrong; approve works directly; totalSupply 0 read, closed not claimed"
  claims: "622557900f03fc6800943848fb3668a6d786e8596dda52b4057521091e5aec2a"
related: []
---

## What happens

SorbettoFragola accepts a permit only for a signature by the named owner's key; owner code that answers ERC-1271 is not asked. A holder whose account takes real code loses permit; approve still works. The total supply is 0, so the signed route is dormant.

## Evidence

- [Contract code](https://etherscan.io/address/0xb5b3535d78535b39c2094cd5f9ab442dacdc2a7b#code) recovers the permit signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

src: permit recovers with ECDSA and compares to the owner; valid and wrong: the same signature passes for its key's owner and reverts for another; wrong and stub: identical calls, one with ERC-1271-answering code at the owner (stubok shows it answers), both revert with the same reason; approve: the direct call works from the holder; supply: total supply is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: stub reverts the same as wrong.
- Ruled out: a closed path: supply shows 0, but the routes that mint are not read, so it is not called closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
