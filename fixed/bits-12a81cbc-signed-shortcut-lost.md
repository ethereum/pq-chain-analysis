---
id: bits-12a81cbc-signed-shortcut-lost
format: 2
title: BITS holders whose accounts take real code lose permit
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
  address: '0x12a81cbc86b2b41dd3a2c9af0b4ceb2436a70e2d'
  name: Bits
  code: verified
  code_url: https://etherscan.io/address/0x12a81cbc86b2b41dd3a2c9af0b4ceb2436a70e2d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6f20e9a170cf42983cc8ff5794a3a061d77908b7'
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
  bytecode: '0x12a81cbc86b2b41dd3a2c9af0b4ceb2436a70e2d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x12a81cbc86b2b41dd3a2c9af0b4ceb2436a70e2d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x12a81cbc86b2b41dd3a2c9af0b4ceb2436a70e2d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x12a81cbc86b2b41dd3a2c9af0b4ceb2436a70e2d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-body
  source: '0x12a81cbc86b2b41dd3a2c9af0b4ceb2436a70e2d'
  file: Bits.sol
  line: 3409
  has: permit
  says: permit is defined here
  for:
  - evidence-1
  - what
- id: recover
  source: '0x12a81cbc86b2b41dd3a2c9af0b4ceb2436a70e2d'
  file: Bits.sol
  line: 3438
  has: require(owner == ecrecover(digest, v, r, s), "bits/invalid-permit");
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x12a81cbc86b2b41dd3a2c9af0b4ceb2436a70e2d'
  file: Bits.sol
  line: 3348
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: approve-sets
  source: '0x12a81cbc86b2b41dd3a2c9af0b4ceb2436a70e2d'
  file: Bits.sol
  line: 3353
  has: '_allowedFragments[msg.sender][spender] = value;'
  says: the token's own approve sets the caller's allowance where permit sets it
  for:
  - action
  - evidence-2
  - notes
- id: supply
  call: '0x12a81cbc86b2b41dd3a2c9af0b4ceb2436a70e2d'
  fn: totalSupply()(uint256)
  is: 8888888888888000000000000000000
  says: the token has a supply at this address
  for:
  - what
- id: symbol
  call: '0x12a81cbc86b2b41dd3a2c9af0b4ceb2436a70e2d'
  fn: symbol()(string)
  is: BITS
  says: the token's symbol is BITS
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
  note: "tools/verify_card.py, another model, from --prepare: Bits.approve (Bits.sol:3348) overrides ERC20.approve and writes _allowedFragments (line 3353), which permit writes (line 3439)"
  claims: "22a1d1d19fe86a9c07d6d71ab0e6a83bd4a1f1dce126f18b5766454ad2fc86d8"
related: []
---

## What happens

The BITS token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x12a81cbc86b2b41dd3a2c9af0b4ceb2436a70e2d#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x12a81cbc86b2b41dd3a2c9af0b4ceb2436a70e2d#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (Bits.sol, line 3409) builds its digest and recovers the signer on line 3438; the recovered address must equal the holder (line 3438) before the allowance is set. approve (Bits.sol, line 3348), the token's own approve, sets the caller's allowance on line 3353, the allowance permit sets. Nothing in the code calls the holder's account: neither isValidSignature selector is present. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code, and the source of permit has no such branch.
- Ruled out: another signed function left out of this card: no function in the source recovers a signature except permit and the ECDSA library they call.
- Ruled out: an unused copy: totalSupply() at this address is 8,888,888,888,888,000,000,000,000,000,000 base units.
- Ruled out: Written by the shortcut recipe: the reasoning is that of the permit and delegateBySig cards authors wrote and refuters checked; the source lines, the symbol and the supply were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: second reading: approve now cites the function that runs at this address, not another body of it in the source.
