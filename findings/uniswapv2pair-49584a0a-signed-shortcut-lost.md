---
id: uniswapv2pair-49584a0a-signed-shortcut-lost
format: 2
title: Pair token permit signatures use ecrecover with no ERC-1271 branch
status: confirmed
severity: INFORMATIONAL
justification: Permit recovers with ECDSA and has no ERC-1271 branch; the direct approve call is declared.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede'
  name: UniswapV2Pair
  code: verified
  code_url: https://etherscan.io/address/0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede#code
  copies: 1
  admin: '0x57866ed63ca5f9744cef9aa270bd1f1dce935831'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: permit-head
  source: '0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede'
  file: contracts/UniswapV2ERC20.sol
  has: function permit(
  says: the permit function is declared here
  line: 79
  for:
  - what
- id: permit-body
  source: '0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede'
  file: contracts/UniswapV2ERC20.sol
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: the whole permit function recovers the signer with ecrecover
  lines:
  - 79
  - 91
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede'
  file: contracts/UniswapV2ERC20.sol
  has: recoveredAddress == owner
  says: line 89 compares the recovered address with owner
  line: 89
  for:
  - evidence-1
  - what
- id: permit-act
  source: '0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede'
  file: contracts/UniswapV2ERC20.sol
  has: _approve(owner, spender, value);
  says: a matching permit calls _approve for owner and spender
  line: 90
  for:
  - evidence-2
- id: permit-deadline
  source: '0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede'
  file: contracts/UniswapV2ERC20.sol
  has: require(deadline >= block.timestamp
  says: line 80 requires the deadline not to be before the block time
  line: 80
  for:
  - notes
- id: approve-head
  source: '0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede'
  file: contracts/UniswapV2ERC20.sol
  has: function approve(address spender, uint value)
  says: the direct approve function is declared here
  line: 61
  for:
  - evidence-2
  - what
- id: approve-act
  source: '0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede'
  file: contracts/UniswapV2ERC20.sol
  has: _approve(msg.sender, spender, value);
  says: the direct approve call approves for its caller
  line: 62
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede'
  has: 1626ba7e
  absent: true
  says: the selector of ERC-1271 isValidSignature is absent from the runtime code
  for:
  - justification
- id: supply
  call: '0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede'
  fn: totalSupply()(uint256)
  is: 0
  says: total supply reads 0
  for:
  - what
- id: token0
  call: '0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede'
  fn: token0()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: token0 reads the zero address
  for:
  - what
- id: token1
  call: '0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede'
  fn: token1()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: token1 reads the zero address
  for:
  - what
- id: permit-valid
  call: '0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e8ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bc5c948bafc5171e3cfe6b921b4acb50e852580d102bc9b62b7c90d5dc883611260f7fa4bb11ce24c39b66f55bb348c89d8205ba061d6468715c6359fb3d1ae38'
  is: ''
  says: permit called with a throwaway owner's valid signature for value 1000 does not revert
  for:
  - what
- id: permit-bad
  call: '0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede'
  data: '0xd505accf00000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000003e9ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001bc5c948bafc5171e3cfe6b921b4acb50e852580d102bc9b62b7c90d5dc883611260f7fa4bb11ce24c39b66f55bb348c89d8205ba061d6468715c6359fb3d1ae38'
  reverts_with: INVALID_SIGNATURE
  says: the same call with the value changed to 1001 reverts with INVALID_SIGNATURE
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
- who: r-0x49584a0a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: Permit recovers with ECDSA and has no ERC-1271 branch; the direct approve
    call is declared.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (UniswapV2ERC20.sol:79-91) recovers with ecrecover and compares to owner (line 89), approve (61-62) is the direct twin via _approve, 1626ba7e absent; supply/token0/token1 reads stated."
  claims: "d0b1622ea2cb642cfc2d1fd37e8be9b482fb5fc43a1dc425417ece6d26356186"
related: []
---

## What happens

The pair's permit function recovers the signer with ECDSA and compares it with the owner. The holder's direct approve call is declared. Total supply reads 0 and both token addresses read zero; a permit call with a valid signature does not revert.

## Evidence

- [permit](https://etherscan.io/address/0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede#code) recovers the signer with ECDSA and compares it with the owner.
- [approve](https://etherscan.io/address/0x49584a0ae7e0a3a53cd96e8dadfae7e4326dbede#code) approves for the caller through the same internal call.

## Reviewer notes

### Mechanism

permit-body recovers the signer with ecrecover; permit-compare compares the recovered address with owner; permit-act approves. approve-act is the direct twin. no1271 shows the selector is absent. permit-valid and permit-bad differ in one argument.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a deadline guard: permit-deadline reads the line; the differential permit-valid runs with the largest deadline.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
