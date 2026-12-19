---
id: curvetwocryptooptimized-356d349d-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit needs ecrecover to return the owner; approve passes the caller as the owner.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x356d349da9add7efb56a35fab939a2c6d852f853'
  name: CurveTwocryptoOptimized
  code: verified
  code_url: https://etherscan.io/address/0x356d349da9add7efb56a35fab939a2c6d852f853#code
  copies: 1
  admin: '0xeda0108d5bb8cde2ba4a59e22f3ed5d211c77187'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x356d349da9add7efb56a35fab939a2c6d852f853'
  file: CurveTwocryptoOptimized.vy
  has: '@title CurveTwocryptoOptimized'
  says: the title line names the contract CurveTwocryptoOptimized
  line: 5
  for:
  - name
- id: permit-hdr
  source: '0x356d349da9add7efb56a35fab939a2c6d852f853'
  file: CurveTwocryptoOptimized.vy
  has: def permit(
  says: header of permit
  line: 1366
  for:
  - what
- id: permit-body
  source: '0x356d349da9add7efb56a35fab939a2c6d852f853'
  file: CurveTwocryptoOptimized.vy
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the whole permit function recovers with ecrecover and compares the result with _owner
  lines:
  - 1366
  - 1410
  for:
  - evidence-1
  - what
- id: permit-cmp
  source: '0x356d349da9add7efb56a35fab939a2c6d852f853'
  file: CurveTwocryptoOptimized.vy
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: the recovered address is compared with the _owner argument
  line: 1406
  for:
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x356d349da9add7efb56a35fab939a2c6d852f853'
  file: CurveTwocryptoOptimized.vy
  has: self._approve(_owner, _spender, _value)
  says: permit approves for _owner
  line: 1409
  for:
  - what
- id: approve-hdr
  source: '0x356d349da9add7efb56a35fab939a2c6d852f853'
  file: CurveTwocryptoOptimized.vy
  has: def approve(
  says: header of approve
  line: 1352
  for:
  - what
- id: approve-act
  source: '0x356d349da9add7efb56a35fab939a2c6d852f853'
  file: CurveTwocryptoOptimized.vy
  has: self._approve(msg.sender, _spender, _value)
  says: approve passes the caller as the owner
  line: 1361
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x356d349da9add7efb56a35fab939a2c6d852f853'
  has: 1626ba7e
  absent: true
  says: selector 1626ba7e is absent from the runtime code
  for:
  - what
- id: supply
  call: '0x356d349da9add7efb56a35fab939a2c6d852f853'
  fn: totalSupply()(uint256)
  is: '0'
  says: totalSupply() reads 0
  for:
  - what
- id: nm
  call: '0x356d349da9add7efb56a35fab939a2c6d852f853'
  fn: name()(string)
  is: ethcoinV2
  says: name() returns ethcoinV2
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x356d349da9add7efb56a35fab939a2c6d852f853'
  is: '0'
  says: the ETH balance reads 0
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0x356d349d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-135, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit needs ecrecover to return the owner; approve passes the caller as
    the owner.; the refuter was agree, with no objections.'
- who: "reader-135"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: permit recovers with ecrecover and compares with _owner (lines 1366-1410, 1406), approve passes msg.sender (1361), selector 1626ba7e absent, totalSupply() reads 0 (stated as a read, not as dormant), name/ETH balance in notes backed by call checks. No ERC-1271 branch in the whole-function source check; the card states reads plainly without claiming live/dormant."
  claims: "3a8557af444704e18ce4fba165c7491dea0a811539a239437f86352933e261e4"
related: []
---

## What happens

permit approves a spender when ecrecover returns the owner argument. approve passes the caller as the owner. The runtime code lacks selector 1626ba7e. totalSupply() reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x356d349da9add7efb56a35fab939a2c6d852f853#code) compares the ecrecover result with the owner argument.
- [approve](https://etherscan.io/address/0x356d349da9add7efb56a35fab939a2c6d852f853#code) passes msg.sender as the owner.

## Reviewer notes

### Mechanism

permit-hdr, permit-body, permit-cmp and permit-act show the signed path. approve-hdr and approve-act show the direct call. no1271 shows selector 1626ba7e absent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: no1271 reads selector 1626ba7e absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
