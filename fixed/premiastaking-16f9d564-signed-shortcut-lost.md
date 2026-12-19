---
id: premiastaking-16f9d564-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for such holders; approve by the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16f9d564df80376c61ac914205d3fdff7057d610'
  name: PremiaStaking
  code: verified
  code_url: https://etherscan.io/address/0x16f9d564df80376c61ac914205d3fdff7057d610#code
  copies: 2
  family: 2abf674985034f74d4c54cbeeb7794d1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Approve spenders directly with approve instead of a signed permit before moving the account to real code.
evidence_level: source
checks:
- id: name
  call: '0x16f9d564df80376c61ac914205d3fdff7057d610'
  fn: name()(string)
  is: PremiaStaking
  says: the contract's name
  for:
  - what
- id: supply
  call: '0x16f9d564df80376c61ac914205d3fdff7057d610'
  fn: totalSupply()(uint256)
  is: '304999231381877502196809'
  says: total supply is not 0
  for:
  - what
- id: ctr
  source: '0x16f9d564df80376c61ac914205d3fdff7057d610'
  file: contracts/PremiaStaking.sol
  line: 14
  has: contract PremiaStaking is ERC20Permit
  says: the contract is PremiaStaking and inherits the permit
  for:
  - what
- id: ec
  source: '0x16f9d564df80376c61ac914205d3fdff7057d610'
  file: contracts/ERC20Permit.sol
  line: 184
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x16f9d564df80376c61ac914205d3fdff7057d610'
  file: contracts/ERC20Permit.sol
  line: 103
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: appr
  source: '0x16f9d564df80376c61ac914205d3fdff7057d610'
  file: contracts/ERC20Permit.sol
  line: 106
  has: _approve(owner, spender, amount);
  says: a valid permit sets the allowance
  for:
  - notes
- id: ok
  call: '0x16f9d564df80376c61ac914205d3fdff7057d610'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '5'
  - '1099511627776'
  - '28'
  - '0x6977903940e6340de3c006fedf63902064188e96fbe3e1a88fc44bf53caeaea3'
  - '0x6aa36bb5ac74fe4b058e196774348289ba251d7dd10bcf7f9d1002e2841d17c5'
  says: a valid signature from the owner's key is accepted
  is: []
  for:
  - what
- id: bad
  call: '0x16f9d564df80376c61ac914205d3fdff7057d610'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '6'
  - '1099511627776'
  - '28'
  - '0x6977903940e6340de3c006fedf63902064188e96fbe3e1a88fc44bf53caeaea3'
  - '0x6aa36bb5ac74fe4b058e196774348289ba251d7dd10bcf7f9d1002e2841d17c5'
  says: a signature that does not match is refused
  reverts_with: 'ERC20Permit: invalid signature'
  for:
  - notes
- id: badstub
  call: '0x16f9d564df80376c61ac914205d3fdff7057d610'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x2222222222222222222222222222222222222222'
  - '6'
  - '1099511627776'
  - '28'
  - '0x6977903940e6340de3c006fedf63902064188e96fbe3e1a88fc44bf53caeaea3'
  - '0x6aa36bb5ac74fe4b058e196774348289ba251d7dd10bcf7f9d1002e2841d17c5'
  says: the same refused call, with code that answers the ERC-1271 magic value at the owner, is refused the same
    way
  reverts_with: 'ERC20Permit: invalid signature'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  for:
  - justification
  - what
- id: direct
  call: '0x16f9d564df80376c61ac914205d3fdff7057d610'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '5'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 'true'
  says: the holder's own approve works
  for:
  - action
- id: directstub
  call: '0x16f9d564df80376c61ac914205d3fdff7057d610'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '5'
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  is: 'true'
  says: the holder's own approve works with code at the owner
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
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
- who: r-0x16f9d564, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the token''s permit has no ERC-1271 branch, approve works; live (supply
    nonzero, a valid signature accepted); refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover (ERC20Permit.sol:184) and requires signer == owner (:103); badstub refuses as bad does; approve works with code at the owner; supply and a valid permit read live."
  claims: "fec04f304b3c08b6a96fbb08b1d9e46eccd482a667dcbdedf9f66ae8acfb24c9"
related: []
---

## What happens

PremiaStaking is a token whose permit accepts a signature only if ecrecover returns the owner. Total supply is not 0 and a valid signature is accepted. An owner whose account takes real code is not asked through ERC-1271, so its permit fails; its own approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x16f9d564df80376c61ac914205d3fdff7057d610#code) compares the ecrecover result with the owner.

## Reviewer notes

### Mechanism

ec recovers the signer and cmp requires it to equal the owner; appr then sets the allowance. badstub shows an owner with code answering the magic value is not asked: the call is refused as in bad. ok shows a valid signature passes; direct and directstub show approve from the holder works.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 branch: badstub refuses exactly as bad does, so no owner with code is asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
