---
id: elmio-1200da7d-signed-shortcut-lost
format: 2
title: ELM holders whose accounts take real code lose permit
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
  address: '0x1200da7d19570e7474aab533abf0ae67f89b46ef'
  name: Elmio
  code: verified
  code_url: https://etherscan.io/address/0x1200da7d19570e7474aab533abf0ae67f89b46ef#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x1200da7d19570e7474aab533abf0ae67f89b46ef'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1200da7d19570e7474aab533abf0ae67f89b46ef'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x1200da7d19570e7474aab533abf0ae67f89b46ef'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x1200da7d19570e7474aab533abf0ae67f89b46ef'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x1200da7d19570e7474aab533abf0ae67f89b46ef'
  file: Elmio.sol
  line: 3866
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x1200da7d19570e7474aab533abf0ae67f89b46ef'
  file: Elmio.sol
  line: 3892
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x1200da7d19570e7474aab533abf0ae67f89b46ef'
  file: Elmio.sol
  line: 3782
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: approve-sets
  source: '0x1200da7d19570e7474aab533abf0ae67f89b46ef'
  file: Elmio.sol
  line: 3808
  has: '_allowances[owner][spender] = amount;'
  says: the token's own approve sets the caller's allowance where permit sets it
  for:
  - action
  - evidence-2
  - notes
- id: match
  source: '0x1200da7d19570e7474aab533abf0ae67f89b46ef'
  file: Elmio.sol
  line: 3893
  has: if (signer != owner) {
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x1200da7d19570e7474aab533abf0ae67f89b46ef'
  fn: totalSupply()(uint256)
  is: 10500000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x1200da7d19570e7474aab533abf0ae67f89b46ef'
  fn: symbol()(string)
  is: ELM
  says: the token's symbol is ELM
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
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Elmio does not inherit the ERC20 at Elmio.sol:523; its own approve (line 3782) calls _approve, which writes _allowances (line 3808), as permit does (line 3897)"
  claims: "6604b0a640ce00051438cdf54379ed9d9f2df78f4861f826ddf6bf03ba24b8ae"
related: []
---

## What happens

The ELM token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x1200da7d19570e7474aab533abf0ae67f89b46ef#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x1200da7d19570e7474aab533abf0ae67f89b46ef#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (Elmio.sol, line 3866) builds its digest and recovers the signer on line 3892; the recovered address must equal the holder (line 3893) before the allowance is set. approve (Elmio.sol, line 3782), the token's own approve, sets the caller's allowance on line 3808, the allowance permit sets. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 10,500,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: second reading: approve now cites the function that runs at this address, not another body of it in the source.
