---
id: vyper-contract-109b0e91-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x109b0e91144dbd06bd1d253d7d9200b39ef89757'
  name: Vyper_contract
  code: verified
  code_url: https://etherscan.io/address/0x109b0e91144dbd06bd1d253d7d9200b39ef89757#code
  copies: 10
  family: a710df487fdb2f75972e4f5b0ff645bd
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0x109b0e91144dbd06bd1d253d7d9200b39ef89757'
  fn: permit(address,address,uint256,uint256,bytes)
  says: the code has the permit function
  for:
  - what
- id: recover
  source: '0x109b0e91144dbd06bd1d253d7d9200b39ef89757'
  file: Vyper_contract.vy
  line: 818
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit requires the recovered signer to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set-allow
  source: '0x109b0e91144dbd06bd1d253d7d9200b39ef89757'
  file: Vyper_contract.vy
  line: 819
  has: self.allowance[owner][spender] = amount
  says: a valid permit sets the allowance
  for:
  - what
- id: approve-body
  source: '0x109b0e91144dbd06bd1d253d7d9200b39ef89757'
  file: Vyper_contract.vy
  line: 746
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the caller's allowance directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x109b0e91144dbd06bd1d253d7d9200b39ef89757'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x109b0e91144dbd06bd1d253d7d9200b39ef89757'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - evidence-1
  - what
- id: supply
  call: '0x109b0e91144dbd06bd1d253d7d9200b39ef89757'
  fn: totalSupply()(uint256)
  is: '3645505489'
  says: shares are outstanding at the block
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
- who: r-109b0e91, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Vyper vault (crvWSBTC ebtVault, verified): the share permit requires the ecrecover result to
    equal the owner (line 818, all gas, no ERC-1271); approve (line 746) sets the allowance directly; shares are
    outstanding. Re-rated from LOW to INFORMATIONAL PQ-19. The refuter agreed.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs on the node and backs its claims: permit asserts ecrecover == owner with no ERC-1271 path while approve sets the caller's allowance directly, which is PQ-19 as a migration notice rated INFORMATIONAL with liveness impact."
  claims: "02f0ab8dde3fec5a59efa818d29df6bd24f493894586d325309363774e8f7eaf"
related: []
---

## What happens

This vault's shares have a permit that sets an allowance when the recovered ECDSA signer equals the holder. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x109b0e91144dbd06bd1d253d7d9200b39ef89757#code) requires ecrecover of the signature to equal the owner, with no ERC-1271 path.
- [approve](https://etherscan.io/address/0x109b0e91144dbd06bd1d253d7d9200b39ef89757#code) sets the allowance directly for the caller.

## Reviewer notes

### Mechanism

permit (line 782) builds the EIP-712 digest, unpacks r, s, v from a 65-byte signature, asserts ecrecover(digest, v, r, s) == owner (line 818) and sets allowance[owner][spender] (line 819). approve (line 746) sets allowance[msg.sender][spender] directly. The vault holds shares outstanding at the block (totalSupply above zero).

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount for the recovery: Vyper emits a plain call to the precompile; no replay of this address fails under the change.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
