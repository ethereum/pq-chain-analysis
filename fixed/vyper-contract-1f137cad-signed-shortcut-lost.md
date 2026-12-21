---
id: vyper-contract-1f137cad-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: permit recovers with ecrecover; the holder's direct approve call remains, so only the signed way
  is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1f137cad48434a0bfd027490aa941c3f714caca5'
  name: Vyper_contract
  code: verified
  code_url: https://etherscan.io/address/0x1f137cad48434a0bfd027490aa941c3f714caca5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve with a direct call before moving the account to real code.
evidence_level: source
checks:
- id: permit-hdr
  source: '0x1f137cad48434a0bfd027490aa941c3f714caca5'
  file: Vyper_contract.vy
  line: 135
  has: def permit(
  says: the permit function header
  for:
  - evidence-1
  - what
- id: permit-body
  source: '0x1f137cad48434a0bfd027490aa941c3f714caca5'
  file: Vyper_contract.vy
  lines:
  - 135
  - 162
  has: self.allowance[owner][spender] = amount
  says: permit recovers the signer, requires it to equal owner, then writes the allowance
  for:
  - justification
  - what
- id: ecrec
  source: '0x1f137cad48434a0bfd027490aa941c3f714caca5'
  file: Vyper_contract.vy
  line: 159
  has: ecrecover(digest, v, r, s)
  says: the signature is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x1f137cad48434a0bfd027490aa941c3f714caca5'
  file: Vyper_contract.vy
  line: 159
  has: == owner
  says: the recovered address is compared with owner
  for:
  - evidence-1
  - what
- id: approve-hdr
  source: '0x1f137cad48434a0bfd027490aa941c3f714caca5'
  file: Vyper_contract.vy
  line: 104
  has: def approve(
  says: the direct approve header
  for:
  - action
  - evidence-2
  - what
- id: approve-do
  source: '0x1f137cad48434a0bfd027490aa941c3f714caca5'
  file: Vyper_contract.vy
  line: 105
  has: self.allowance[msg.sender][spender] = amount
  says: the direct call writes the allowance for the caller
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x1f137cad48434a0bfd027490aa941c3f714caca5'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - what
- id: supply
  call: '0x1f137cad48434a0bfd027490aa941c3f714caca5'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: total supply at the block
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
- who: r-0x1f137cad, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-117, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit recovers with ecrecover; the holder''s direct approve call remains,
    so only the signed way is lost.; the refuter was agree, with no objections.'
- who: "reader-117"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (Vyper_contract.vy:135-162) asserts ecrecover(...) == owner (line 159) with no 1271 selector; approve (line 105) writes allowance directly; all sentences backed"
  claims: "c931d618b59e30df9eb01af839b35248d00246a49ecf87d293268683dc96266f"
related: []
---

## What happens

permit recovers the signer with ecrecover and requires it to equal the owner; the code has no ERC-1271 selector. An owner whose account takes real code loses permit; the holder's direct approve call still writes the allowance. Total supply reads 0.

## Evidence

- [permit](https://etherscan.io/address/0x1f137cad48434a0bfd027490aa941c3f714caca5#code) recovers the signer with ecrecover and compares it with the owner.
- [approve](https://etherscan.io/address/0x1f137cad48434a0bfd027490aa941c3f714caca5#code) writes the allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit-body recovers the signer, cmp requires it to equal owner, permit-body then writes the allowance; no1271 shows the selector absent; approve-do shows the direct call; supply reads the total supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: no1271: the 1626ba7e selector is absent from the runtime code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
