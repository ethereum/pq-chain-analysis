---
id: bird-9f44da8c-signed-shortcut-lost
format: 2
title: BIRD holders whose accounts take real code lose permit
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
  address: '0x9f44da8cda4fce00f144a8a8fee04902971da889'
  name: BIRD
  code: verified
  code_url: https://etherscan.io/address/0x9f44da8cda4fce00f144a8a8fee04902971da889#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb898521119042628edbcd947c89abfc459affb66'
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
  bytecode: '0x9f44da8cda4fce00f144a8a8fee04902971da889'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9f44da8cda4fce00f144a8a8fee04902971da889'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x9f44da8cda4fce00f144a8a8fee04902971da889'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x9f44da8cda4fce00f144a8a8fee04902971da889'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x9f44da8cda4fce00f144a8a8fee04902971da889'
  file: BIRD.sol
  line: 4199
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9f44da8cda4fce00f144a8a8fee04902971da889'
  file: BIRD.sol
  line: 4228
  has: require(owner == ecrecover(digest, v, r, s), "BIRD/invalid-permit");
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x9f44da8cda4fce00f144a8a8fee04902971da889'
  file: BIRD.sol
  line: 4138
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: approve-sets
  source: '0x9f44da8cda4fce00f144a8a8fee04902971da889'
  file: BIRD.sol
  line: 4143
  has: '_allowances[msg.sender][spender] = value;'
  says: the token's own approve sets the caller's allowance where permit sets it
  for:
  - action
  - evidence-2
  - notes
- id: supply
  call: '0x9f44da8cda4fce00f144a8a8fee04902971da889'
  fn: totalSupply()(uint256)
  is: 1000000000000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x9f44da8cda4fce00f144a8a8fee04902971da889'
  fn: symbol()(string)
  is: BIRD
  says: the token's symbol is BIRD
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
  note: "tools/verify_card.py, another model, from --prepare: BIRD.approve (BIRD.sol:4138) overrides ERC20.approve and writes _allowances (line 4143), which permit writes (line 4229)"
  claims: "6db1b2d21ff622240145d70670d595bfa2e15839b1f54b39b63f518e72de6360"
related: []
---

## What happens

The BIRD token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x9f44da8cda4fce00f144a8a8fee04902971da889#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x9f44da8cda4fce00f144a8a8fee04902971da889#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (BIRD.sol, line 4199) builds its digest and recovers the signer on line 4228; the recovered address must equal the holder (line 4228) before the allowance is set. approve (BIRD.sol, line 4138), the token's own approve, sets the caller's allowance on line 4143, the allowance permit sets. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 1,000,000,000,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: second reading: approve now cites the function that runs at this address, not another body of it in the source.
