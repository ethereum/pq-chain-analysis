---
id: erc20permitmock-1c4262d4-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder that moves to real code loses permit only; the direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c4262d422280c93f5dd05ed49427203c69972ab'
  name: ERC20PermitMock
  code: verified
  code_url: https://etherscan.io/address/0x1c4262d422280c93f5dd05ed49427203c69972ab#code
  copies: 31
  family: 1f39471a9656d778b77ae96a0fa1eae2
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call before moving the account to real code.
evidence_level: source
checks:
- id: permit-src
  source: '0x1c4262d422280c93f5dd05ed49427203c69972ab'
  file: contracts/mocks/ERC20PermitMock.sol
  line: 92
  has: function permit(
  says: permit takes an owner and an ECDSA signature
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1c4262d422280c93f5dd05ed49427203c69972ab'
  file: contracts/mocks/ERC20PermitMock.sol
  line: 81
  has: recoveredAddress != address(0) && recoveredAddress == signer,
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: good
  call: '0x1c4262d422280c93f5dd05ed49427203c69972ab'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x3333333333333333333333333333333333333333'
  - 5
  - 1099511627776
  - 28
  - '0x0a17b140667b5fdbfdbae4a72a43fc0dd97ee1429feb9d528ebad54e9d8f0a6b'
  - '0x33157326b420088deeb105db0754c86a9017db1c0fef1218629800161bd050ad'
  is: null
  from: '0x3333333333333333333333333333333333333333'
  says: a valid signature by the owner's key passes permit
  for:
  - what
- id: bad-nostub
  call: '0x1c4262d422280c93f5dd05ed49427203c69972ab'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x3333333333333333333333333333333333333333'
  - 5
  - 1099511627776
  - 28
  - '0x34cdb0ca62612bce4f5b3700eeadcf9842b94f3807b1af26c045c0d066f8f596'
  - '0x3a485629f8beef4f16136a5c2c390f1442a4cda67ac3b85579b518826792565e'
  reverts_with: 'HEZ::_validateSignedData: INVALID_SIGNATURE'
  says: a signature by another key is refused
  for:
  - justification
  - what
- id: bad-stub
  call: '0x1c4262d422280c93f5dd05ed49427203c69972ab'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  - '0x3333333333333333333333333333333333333333'
  - 5
  - 1099511627776
  - 28
  - '0x34cdb0ca62612bce4f5b3700eeadcf9842b94f3807b1af26c045c0d066f8f596'
  - '0x3a485629f8beef4f16136a5c2c390f1442a4cda67ac3b85579b518826792565e'
  reverts_with: 'HEZ::_validateSignedData: INVALID_SIGNATURE'
  override:
    '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same wrong signature is still refused when the owner has code that answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: direct
  call: '0x1c4262d422280c93f5dd05ed49427203c69972ab'
  fn: approve(address,uint256)(bool)
  args:
  - '0x3333333333333333333333333333333333333333'
  - 5
  is: true
  from: '0x19E7E376E7C213B7E7e7e46cc70A5dD086DAff2A'
  says: the owner's direct approve works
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
- who: r-0x1c4262d4, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the permit accepts only an ECDSA recovery equal to the owner, approve works;
    refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover (ERC20PermitMock.sol:78) and requires recoveredAddress == signer (line 81); no ERC-1271 anywhere in source; bad-stub equals bad-nostub; direct approve passes"
  claims: "956d75a81062e8b7533d2e4e30021615b04a876f40eb645ed21cc8946412cbfd"
related: []
---

## What happens

The token's permit approves a spender when the signature recovers to the named owner by ecrecover. It never asks the owner's account through ERC-1271, so a holder whose account takes real code can no longer permit; a direct approve still works.

## Evidence

- [permit and its recovery](https://etherscan.io/address/0x1c4262d422280c93f5dd05ed49427203c69972ab#code) compare the ecrecover result with the owner.

## Reviewer notes

### Mechanism

permit-src and recover show permit recovering with ecrecover and requiring the result to equal the owner. good shows a valid signature passing; bad-nostub and bad-stub show a wrong signature failing identically with and without an ERC-1271-answering stub at the owner; direct shows approve working from the owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 31 addresses run this code.
- Ruled out: An ERC-1271 path for owners with real code: bad-stub gives the same revert as bad-nostub, so the stub is never asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
