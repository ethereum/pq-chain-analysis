---
id: atokeninstance-68215b65-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68215b6533c47ff9f7125ac95adf00fe4a62f79e'
  name: ATokenInstance
  code: verified
  code_url: https://etherscan.io/address/0x9eb507147b99d3cde32a53bd5cd12bdeeac26e5c#code
  proxy_of: '0x9eb507147b99d3cde32a53bd5cd12bdeeac26e5c'
  copies: 1
value:
  usd: 332020
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name
  source: '0x9eb507147b99d3cde32a53bd5cd12bdeeac26e5c'
  file: src/contracts/instances/ATokenInstance.sol
  line: 13
  has: contract ATokenInstance is AToken
  says: the implementation is named ATokenInstance
  for:
  - name
- id: proxy
  storage: '0x68215b6533c47ff9f7125ac95adf00fe4a62f79e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009eb507147b99d3cde32a53bd5cd12bdeeac26e5c'
  says: the implementation slot names the implementation
  for:
  - proxy_of
  - what
- id: recover
  source: '0x9eb507147b99d3cde32a53bd5cd12bdeeac26e5c'
  file: src/contracts/protocol/tokenization/AToken.sol
  line: 161
  has: require(owner == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: permit recovers the signer with ECDSA and compares it to the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x9eb507147b99d3cde32a53bd5cd12bdeeac26e5c'
  file: src/contracts/protocol/tokenization/base/IncentivizedERC20.sol
  line: 136
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) {
  says: approve is a direct call that needs no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x68215b6533c47ff9f7125ac95adf00fe4a62f79e'
  fn: totalSupply()(uint256)
  is: '2721958839501'
  says: total supply at the block
  for:
  - what
- id: permit-ok
  call: '0x68215b6533c47ff9f7125ac95adf00fe4a62f79e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2B5AD5c4795c026514f8317c7a215E218DcCD6cF'
  - '0x00000000000000000000000000000000000000a1'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x78aa0921825b59f73a7a8446b74b3edb9780df5660bae13b340e5734efd2dfea'
  - '0x3ee5e8462527c58240eeef7b79a62f1bdc94c36c34d70664fbfc5e16119fa723'
  is: ''
  override:
    '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a valid signature of the holder is accepted even when the holder has code that answers the ERC-1271 magic
    value
  for:
  - justification
  - what
- id: bad-1271
  call: '0x68215b6533c47ff9f7125ac95adf00fe4a62f79e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x2B5AD5c4795c026514f8317c7a215E218DcCD6cF'
  - '0x00000000000000000000000000000000000000a1'
  - '5'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x78aa0921825b59f73a7a8446b74b3edb9780df5660bae13b340e5734efd2dfea'
  - '0x78aa0921825b59f73a7a8446b74b3edb9780df5660bae13b340e5734efd2dfea'
  reverts: true
  override:
    '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: a bad signature still reverts when the holder has code that answers the ERC-1271 magic value
  for:
  - evidence-1
  - what
- id: approve-ok
  call: '0x68215b6533c47ff9f7125ac95adf00fe4a62f79e'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '5'
  from: '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf'
  is: 'true'
  override:
    '0x2b5ad5c4795c026514f8317c7a215e218dccd6cf':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the holder with that code can approve directly
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x68215b65, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-101, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the signed path accepts only an ECDSA recovery equal to the holder and the
    holder''s direct call still works (candidate, bytecode evidence: unverified code); refuter agreed, no objections.'
- who: "reader-101"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner == ecrecover (AToken.sol:161), approve is direct (IncentivizedERC20.sol:136); permit-ok shows a valid signature accepted at the block (path live); supply and name read."
  claims: "0c3dfdbab65f1f8525917710e557246a975fbb869e2dc0b782c9026ed3ce376d"
related: []
---

## What happens

This token proxy lets a holder approve a spender by an ECDSA-signed permit or by a direct approve call. Total supply is 2721958839501 and a valid signature is accepted. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9eb507147b99d3cde32a53bd5cd12bdeeac26e5c#code) requires the holder to equal the ECDSA-recovered signer; the holder's account is never asked.
- [approve](https://etherscan.io/address/0x9eb507147b99d3cde32a53bd5cd12bdeeac26e5c#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit recovers the signer with ECDSA and requires it to equal the holder (check recover); the call with a bad signature still reverts when the holder has code that answers the ERC-1271 magic value (bad-1271), while a valid signature is accepted (permit-ok). The direct approve works from a holder with that code (approve-ok).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: bad-1271 shows a bad signature still reverts when the owner has code that answers the magic value.

### Questions

- Whose money is the value held at this address (users or operator)? No check shows it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
