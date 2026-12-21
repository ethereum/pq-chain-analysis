---
id: dmmpool-ce9874c4-signed-shortcut-lost
format: 2
title: DMM-LP WETH-USDT holders whose accounts take real code lose permit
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
  address: '0xce9874c42dce7fffbe5e48b026ff1182733266cb'
  name: DMMPool
  code: verified
  code_url: https://etherscan.io/address/0xce9874c42dce7fffbe5e48b026ff1182733266cb#code
  copies: 73
  family: dc99b09419bdec28ac03f02c50d09012
  upgradeable: 'no'
value:
  usd: 22693
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xce9874c42dce7fffbe5e48b026ff1182733266cb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xce9874c42dce7fffbe5e48b026ff1182733266cb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xce9874c42dce7fffbe5e48b026ff1182733266cb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xce9874c42dce7fffbe5e48b026ff1182733266cb'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xce9874c42dce7fffbe5e48b026ff1182733266cb'
  file: DMMPool.sol
  line: 1188
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xce9874c42dce7fffbe5e48b026ff1182733266cb'
  file: DMMPool.sol
  line: 1190
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0xce9874c42dce7fffbe5e48b026ff1182733266cb'
  file: DMMPool.sol
  line: 938
  has: function approve(address spender, uint256 amount)
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
- id: supply
  call: '0xce9874c42dce7fffbe5e48b026ff1182733266cb'
  fn: totalSupply()(uint256)
  is: 221017370916726
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: symbol
  call: '0xce9874c42dce7fffbe5e48b026ff1182733266cb'
  fn: symbol()(string)
  is: DMM-LP WETH-USDT
  says: the token's symbol is DMM-LP WETH-USDT
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-53"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ecrecover and requires owner match (DMMPool.sol:1188,1190); no isValidSignature in source; direct approve (line 938) remains, which fits PQ-19."
  claims: "8dc9d15fbaa84a99a97789e98918e019b06bda798c42483b65bf6c0dd9728add"
related: []
---

## What happens

The DMM-LP WETH-USDT token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xce9874c42dce7fffbe5e48b026ff1182733266cb#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xce9874c42dce7fffbe5e48b026ff1182733266cb#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (DMMPool.sol, line 1169) builds its digest and recovers the signer on line 1188; the recovered address must equal the holder (line 1190) before the allowance is set. approve (line 938) sets the caller's own allowance. Neither isValidSignature selector is in the code, so the holder's account is never asked. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 73 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither selector is in the code.
- Ruled out: an unused copy: totalSupply() at this address is 221,017,370,916,726 base units at the block.
- Ruled out: the parent card's pool (USDC-EURS) is a different deployment; this one is the WETH-USDT pool.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
