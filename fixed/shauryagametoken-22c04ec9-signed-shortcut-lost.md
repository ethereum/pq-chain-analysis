---
id: shauryagametoken-22c04ec9-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses the permit signature; the holder's own approve call
  remains.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22c04ec9dc02cce60c586461a6769aaa3f414fd2'
  name: ShauryaGameToken
  code: verified
  code_url: https://etherscan.io/address/0x22c04ec9dc02cce60c586461a6769aaa3f414fd2#code
  copies: 1
  admin: '0x7cee7c120e529c0576c191d2e142d3381833a873'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, before moving the account to real code.
evidence_level: source
checks:
- id: name
  source: '0x22c04ec9dc02cce60c586461a6769aaa3f414fd2'
  file: contracts/ShauryaGameToken.sol
  line: 8
  has: contract ShauryaGameToken is
  says: the contract's declared name
  for:
  - name
- id: permit-head
  source: '0x22c04ec9dc02cce60c586461a6769aaa3f414fd2'
  file: ERC20Permit.sol
  line: 54
  has: function permit(
  says: the signed function is permit
  for:
  - what
- id: permit-body
  source: '0x22c04ec9dc02cce60c586461a6769aaa3f414fd2'
  file: ERC20Permit.sol
  lines:
  - 54
  - 73
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the whole permit body recovers the signer through the ECDSA library
  for:
  - evidence-1
  - justification
  - what
- id: permit-ecrecover
  source: '0x22c04ec9dc02cce60c586461a6769aaa3f414fd2'
  file: ECDSA.sol
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x22c04ec9dc02cce60c586461a6769aaa3f414fd2'
  file: ERC20Permit.sol
  line: 70
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered signer must equal the owner
  for:
  - evidence-1
  - what
- id: permit-approve
  source: '0x22c04ec9dc02cce60c586461a6769aaa3f414fd2'
  file: ERC20Permit.sol
  line: 72
  has: _approve(owner, spender, value);
  says: a matching signature approves the spender
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x22c04ec9dc02cce60c586461a6769aaa3f414fd2'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: valid-permit
  call: '0x22c04ec9dc02cce60c586461a6769aaa3f414fd2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x3bdFE0BeB5CaE5D340Ee10c2788ae0EcD02b826c'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - 4102444800
  - 27
  - '0xb29f91eb499844b1915b082894a1c7ba7ff16a6f00c74896b4af72b4d5d4de20'
  - '0x11018b19aafe90dc570616ed746ce435773fa51096cba8e41c9704790b9d1e09'
  is: ''
  says: a permit signed by the owner's key is accepted
  for:
  - notes
- id: bad-sig
  call: '0x22c04ec9dc02cce60c586461a6769aaa3f414fd2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000b2'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - 4102444800
  - 27
  - '0xb29f91eb499844b1915b082894a1c7ba7ff16a6f00c74896b4af72b4d5d4de20'
  - '0x11018b19aafe90dc570616ed746ce435773fa51096cba8e41c9704790b9d1e09'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a signature that is not the owner's reverts
  for:
  - what
- id: bad-sig-stub
  call: '0x22c04ec9dc02cce60c586461a6769aaa3f414fd2'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000b2'
  - '0x00000000000000000000000000000000000000a1'
  - 1
  - 4102444800
  - 27
  - '0xb29f91eb499844b1915b082894a1c7ba7ff16a6f00c74896b4af72b4d5d4de20'
  - '0x11018b19aafe90dc570616ed746ce435773fa51096cba8e41c9704790b9d1e09'
  override:
    '0x00000000000000000000000000000000000000b2':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call reverts the same way when the owner address holds code that answers the ERC-1271 magic value
  for:
  - what
- id: approve-head
  source: '0x22c04ec9dc02cce60c586461a6769aaa3f414fd2'
  file: ERC20.sol
  line: 136
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) {
  says: the direct approve function
  for:
  - action
  - what
- id: approve-act
  source: '0x22c04ec9dc02cce60c586461a6769aaa3f414fd2'
  file: ERC20.sol
  line: 138
  has: _approve(owner, spender, amount);
  says: approve approves the spender for the caller
  for:
  - action
  - justification
  - what
- id: approve-call
  call: '0x22c04ec9dc02cce60c586461a6769aaa3f414fd2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - 1
  from: '0x3bdFE0BeB5CaE5D340Ee10c2788ae0EcD02b826c'
  is: true
  says: a holder's direct approve call succeeds
  for:
  - action
  - what
- id: supply
  call: '0x22c04ec9dc02cce60c586461a6769aaa3f414fd2'
  fn: totalSupply()(uint256)
  is: 0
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
- who: r-0x22c04ec9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses the permit signature; the holder''s
    own approve call remains.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Permit.sol 54-73) recovers via ecrecover (ECDSA.sol:139), requires signer == owner (line 70), approves (72); selector 1626ba7e absent; approve (ERC20.sol 136-138) does the same act."
  claims: "200203db5e55b55b7cdf2fb7dab5f48164ea42741d396df2004523dfd0991672"
related: []
---

## What happens

The token's permit recovers the signer with ECDSA, requires it to equal the owner, then approves the spender. It asks no ERC-1271 contract. The holder's own approve call does the same act. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x22c04ec9dc02cce60c586461a6769aaa3f414fd2#code) recovers the signer with ECDSA and requires it to equal the owner before approving.

## Reviewer notes

### Mechanism

permit-head and permit-body show the signed function; permit-ecrecover shows the library recovery it calls; permit-compare compares the result with the owner and permit-approve approves. valid-permit shows a correct signature is accepted. approve-head and approve-act show the direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271 reads that selector 0x1626ba7e is absent from the code; bad-sig and bad-sig-stub differ only by code at the owner address and both give the same revert.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
