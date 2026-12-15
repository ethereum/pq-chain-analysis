---
id: contract-72bfffea-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; the holder's direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x72bfffeaea5a153e2e7a5882096d39fcd2705cca'
  code: bytecode
  code_url: https://etherscan.io/address/0x72bfffeaea5a153e2e7a5882096d39fcd2705cca#code
  proxy_of: '0x24e1a9a14c16071e40d525e42117774da95bf9bd'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: 'Holders who sign permits: approve the spender directly before moving the account to real code.'
evidence_level: bytecode
checks:
- id: impl
  storage: '0x72bfffeaea5a153e2e7a5882096d39fcd2705cca'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000024e1a9a14c16071e40d525e42117774da95bf9bd'
  says: the EIP-1967 implementation slot of the address holds the implementation whose code is read
  for:
  - notes
- id: name
  call: '0x72bfffeaea5a153e2e7a5882096d39fcd2705cca'
  fn: name()(string)
  is: BREWSKI Coin
  says: name() reads BREWSKI Coin
  for:
  - what
- id: supply
  call: '0x72bfffeaea5a153e2e7a5882096d39fcd2705cca'
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000
  says: total supply reads 10000000000000000000000000
  for:
  - what
- id: permit-sel
  selector: '0x24e1a9a14c16071e40d525e42117774da95bf9bd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code carries the permit selector
  for:
  - justification
  - what
- id: approve-sel
  selector: '0x24e1a9a14c16071e40d525e42117774da95bf9bd'
  fn: approve(address,uint256)
  says: the implementation code carries the approve selector
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x24e1a9a14c16071e40d525e42117774da95bf9bd'
  has: 1626ba7e
  absent: true
  says: the implementation code does not contain the ERC-1271 selector
  for:
  - justification
  - what
- id: permit-ok
  call: '0x72bfffeaea5a153e2e7a5882096d39fcd2705cca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '4102444800'
  - '28'
  - '0x446dbe05248541629c4447aaeaa81922d08be6a23c665edb63ddbc16bb999cb6'
  - '0x58bdbee5de8ede7a6308098c714792a4db3ec6861775d3cd6e96b71432522ba1'
  says: permit with a signature by a key, naming that key as owner, returns without reverting
  is: ''
  for:
  - notes
- id: permit-ok-stub
  call: '0x72bfffeaea5a153e2e7a5882096d39fcd2705cca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '4102444800'
  - '28'
  - '0x446dbe05248541629c4447aaeaa81922d08be6a23c665edb63ddbc16bb999cb6'
  - '0x58bdbee5de8ede7a6308098c714792a4db3ec6861775d3cd6e96b71432522ba1'
  says: the same permit call with the owner address holding code that returns the ERC-1271 magic value also returns
    without reverting
  is: ''
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - notes
- id: permit-wrong-owner
  call: '0x72bfffeaea5a153e2e7a5882096d39fcd2705cca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  - '4102444800'
  - '28'
  - '0x446dbe05248541629c4447aaeaa81922d08be6a23c665edb63ddbc16bb999cb6'
  - '0x58bdbee5de8ede7a6308098c714792a4db3ec6861775d3cd6e96b71432522ba1'
  says: the same signature with another owner argument reverts with the signature message
  reverts_with: 'ERC20Permit: invalid signature'
  for:
  - what
- id: permit-bad
  call: '0x72bfffeaea5a153e2e7a5882096d39fcd2705cca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000a1'
  - '1001'
  - '4102444800'
  - '28'
  - '0x446dbe05248541629c4447aaeaa81922d08be6a23c665edb63ddbc16bb999cb6'
  - '0x58bdbee5de8ede7a6308098c714792a4db3ec6861775d3cd6e96b71432522ba1'
  says: a permit whose value differs from the signed one reverts with the signature message
  reverts_with: 'ERC20Permit: invalid signature'
  for:
  - evidence-1
  - what
- id: permit-bad-stub
  call: '0x72bfffeaea5a153e2e7a5882096d39fcd2705cca'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - '0x00000000000000000000000000000000000000a1'
  - '1001'
  - '4102444800'
  - '28'
  - '0x446dbe05248541629c4447aaeaa81922d08be6a23c665edb63ddbc16bb999cb6'
  - '0x58bdbee5de8ede7a6308098c714792a4db3ec6861775d3cd6e96b71432522ba1'
  says: the same bad permit with the owner address holding code that returns the ERC-1271 magic value reverts with
    the same message
  reverts_with: 'ERC20Permit: invalid signature'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x72bfffeaea5a153e2e7a5882096d39fcd2705cca'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '1000'
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: approve called from an address holding code returns true
  for:
  - action
  - justification
  - what
- id: dbs-sel
  selector: '0x24e1a9a14c16071e40d525e42117774da95bf9bd'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation code carries the delegateBySig selector
  for:
  - what
- id: del-sel
  selector: '0x24e1a9a14c16071e40d525e42117774da95bf9bd'
  fn: delegate(address)
  says: the implementation code carries the delegate selector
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
- who: r-0x72bfffea, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: A holder whose account takes real code loses permit; the holder''s direct
    approve call still works. (candidate); the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok passes for the key's own owner, permit-wrong-owner/permit-bad revert, permit-bad-stub reverts with magic-value code at owner, no1271 absent, approve-call true."
  claims: "a798337e44b3c2ba25521322101fb67c8ae337a5e6a4b808e85581b8e5a3cc82"
related: []
---

## What happens

The token reads BREWSKI Coin; total supply reads 10000000000000000000000000. This card is about permit; an owner holding code that returns the ERC-1271 magic value changes nothing. The holder's direct approve call still returns true. The code also has delegateBySig and delegate selectors.

## Evidence

- [Calls to the address](https://etherscan.io/address/0x72bfffeaea5a153e2e7a5882096d39fcd2705cca#code) with a bad signature revert the same with and without code at the owner.

## Reviewer notes

### Mechanism

permit-sel and approve-sel show both selectors in the implementation named by impl. permit-ok and permit-ok-stub accept a valid signature; permit-wrong-owner and permit-bad revert with the signature message; permit-bad-stub shows the same revert when the owner holds code returning the magic value; no1271 shows no ERC-1271 selector in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: no1271 reads the code without selector 1626ba7e; permit-bad and permit-bad-stub give the same revert.
- Ruled out: a second signed function: dbs-sel and del-sel show the delegateBySig and delegate selectors in the code; nothing else is claimed about them.

### Questions

- The implementation is not verified; the card rests on bytecode reads and differential calls only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
