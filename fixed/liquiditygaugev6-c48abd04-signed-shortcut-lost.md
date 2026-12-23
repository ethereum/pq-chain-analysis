---
id: liquiditygaugev6-c48abd04-signed-shortcut-lost
format: 2
title: crv2USDaf-gauge holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct call
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc48abd0446e7d637588a6342c5ef14e97eed0d94'
  name: LiquidityGaugeV6
  code: verified
  code_url: https://etherscan.io/address/0xc48abd0446e7d637588a6342c5ef14e97eed0d94#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 956
  basis: held
activity:
  txs_90d: 4
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xc48abd0446e7d637588a6342c5ef14e97eed0d94'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc48abd0446e7d637588a6342c5ef14e97eed0d94'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xc48abd0446e7d637588a6342c5ef14e97eed0d94'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xc48abd0446e7d637588a6342c5ef14e97eed0d94'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0xc48abd0446e7d637588a6342c5ef14e97eed0d94'
  file: LiquidityGaugeV6.vy
  line: 534
  has: permit
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0xc48abd0446e7d637588a6342c5ef14e97eed0d94'
  file: LiquidityGaugeV6.vy
  line: 573
  has: assert ecrecover(digest, _v, _r, _s) == _owner
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xc48abd0446e7d637588a6342c5ef14e97eed0d94'
  file: LiquidityGaugeV6.vy
  line: 514
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
  - what
- id: killed
  call: '0xc48abd0446e7d637588a6342c5ef14e97eed0d94'
  fn: is_killed()(bool)
  is: true
  says: the gauge is killed
  for:
  - what
- id: supply
  call: '0xc48abd0446e7d637588a6342c5ef14e97eed0d94'
  fn: totalSupply()(uint256)
  is: 0
  says: the token supply is zero at the block
  for:
  - what
- id: supply-earlier
  call: '0xc48abd0446e7d637588a6342c5ef14e97eed0d94'
  fn: totalSupply()(uint256)
  is: 0
  at: 25800000
  says: the token supply was zero at block 25,800,000
  for:
  - what
- id: supply-earliest
  call: '0xc48abd0446e7d637588a6342c5ef14e97eed0d94'
  fn: totalSupply()(uint256)
  is: 0
  at: 23500000
  says: the token supply was zero at block 23,500,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c48abd04, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: crv2USDaf-gauge holders whose accounts take real code lose permit. The gauge token lets a holder
    approve a spender with an ECDSA-signed permit or by a direct approve call. A holder whose account takes real
    code loses permit; an EIP-7702 delegation keeps working. The gauge is killed and its token supply is zero, so
    no holder exists today. Filed INFORMATIONAL PQ-19 (signed-shortcut-lost), impact liveness, whose None. Refuter:
    agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LiquidityGaugeV6.vy:573 asserts ecrecover == _owner, no ERC-1271 call, approve direct at line 514; checks pass, no duplicate."
  claims: "52567eba4d81fe9fb69984fae0670b31292c226b609c8fa809e5c0995946dfca"
related: []
---

## What happens

The gauge token lets a holder approve a spender with an ECDSA-signed permit or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working. The gauge is killed and its token supply is zero, so no holder exists today.

## Evidence

- [permit](https://etherscan.io/address/0xc48abd0446e7d637588a6342c5ef14e97eed0d94#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xc48abd0446e7d637588a6342c5ef14e97eed0d94#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (LiquidityGaugeV6.vy, line 534) builds its digest and recovers the signer on line 573; the recovered address must equal the holder before the allowance is set. The docstring says ERC-1271 wallets are supported, but the body never calls the holder's account: the ERC1271 interface is declared and unused, and neither isValidSignature selector is in the code. approve (line 514) sets the caller's own allowance. Under EIP-8151 the recovery returns no address for an account with real code, so its permit is refused; a delegated account still recovers. The gauge is killed (is_killed true) and its totalSupply is zero at the block and at three earlier blocks sampled since deployment; deposit has no kill gate, so a holder could still appear. The 956 USD of DAI it holds is its reward token, not deposits.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and permit has no such branch (lines 534-580).
- Ruled out: another signed function: ecrecover appears once in the source, in permit (line 573).
- Ruled out: a copy: the dossier lists no copies of this code at other addresses.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
