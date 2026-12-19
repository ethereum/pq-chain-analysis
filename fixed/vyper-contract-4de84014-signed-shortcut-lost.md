---
id: vyper-contract-4de84014-signed-shortcut-lost
format: 2
title: Percent IOU permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Permit is a shortcut: holders still approve spenders by a direct call, so nothing is locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4de840147db6d0655917f43da8a2e86c26aafb0a'
  name: Vyper_contract
  code: verified
  code_url: https://etherscan.io/address/0x4de840147db6d0655917f43da8a2e86c26aafb0a#code
  copies: 2
  family: 48a0e823e59238f721aacf3d6ce5a65e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly instead of signing permits once their accounts take real code.
evidence_level: source
checks:
- id: permit
  source: '0x4de840147db6d0655917f43da8a2e86c26aafb0a'
  file: Vyper_contract.vy
  line: 184
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit accepts only a signature that recovers to the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x4de840147db6d0655917f43da8a2e86c26aafb0a'
  file: Vyper_contract.vy
  lines:
  - 105
  - 106
  has: self.allowances[msg.sender][spender] = amount
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: allgas
  bytecode: '0x4de840147db6d0655917f43da8a2e86c26aafb0a'
  has: 60015afa
  says: the recovery is a STATICCALL to precompile 1 with all remaining gas
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4de840147db6d0655917f43da8a2e86c26aafb0a'
  is: '0'
  says: the contract holds no DAI
  for:
  - what
- id: rate
  call: '0x4de840147db6d0655917f43da8a2e86c26aafb0a'
  fn: rate()(uint256)
  is: '0'
  says: one token redeems for zero DAI
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4de84014-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: permit (lines 174-189) builds the EIP-712 digest, recovers the signer with ecrecover and requires
    it to equal owner (line 184), then sets allowances[owner][spender]. approve (lines 104-108) sets the same allowance
    for msg.sender with no signature. The recovery forwards all remaining gas to the precompile (STATICCALL with
    GAS, no constant). INFORMATIONAL PQ-19 (was LOW), as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit requires ecrecover==owner (line 184) beside a direct approve (105-106); PQ-19 migration-notice INFORMATIONAL fits, all checks re-ran ok, token name confirmed by row refuter."
  claims: "356faf0e1b6c77c0f00dbab13d623d7f360261c053dc435269e1db2a97aa9499"
related: []
---

## What happens

This token lets a holder approve a spender with an ECDSA-signed permit, and the recovered address must be the holder. A holder whose account takes real code loses permit (an EIP-7702 delegation keeps it); approve by direct call stays open. The DAI it redeems against is empty, so its rate is zero.

## Evidence

- [permit](https://etherscan.io/address/0x4de840147db6d0655917f43da8a2e86c26aafb0a#code) requires ecrecover of the signed digest to equal the owner; approve sets the allowance for the caller.

## Reviewer notes

### Mechanism

permit (lines 174-189) builds the EIP-712 digest, recovers the signer with ecrecover and requires it to equal owner (line 184), then sets allowances[owner][spender]. approve (lines 104-108) sets the same allowance for msg.sender with no signature. The recovery forwards all remaining gas to the precompile (STATICCALL with GAS, no constant).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: permit has none (lines 174-189).
- Ruled out: a fixed gas amount: the bytecode calls precompile 1 with all gas (60015afa), no constant 3000.
- Ruled out: an upgrade or admin: the contract has no owner or upgrade function in its source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
