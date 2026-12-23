---
id: dmmpool-61639d6e-signed-shortcut-lost
format: 2
title: DMM-LP WETH-KNC holders whose accounts take real code lose permit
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
  address: '0x61639d6ec06c13a96b5eb9560b359d7c648c7759'
  name: DMMPool
  code: verified
  code_url: https://etherscan.io/address/0x61639d6ec06c13a96b5eb9560b359d7c648c7759#code
  copies: 73
  family: dc99b09419bdec28ac03f02c50d09012
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0x61639d6ec06c13a96b5eb9560b359d7c648c7759'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x61639d6ec06c13a96b5eb9560b359d7c648c7759'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0x61639d6ec06c13a96b5eb9560b359d7c648c7759'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x61639d6ec06c13a96b5eb9560b359d7c648c7759'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x61639d6ec06c13a96b5eb9560b359d7c648c7759'
  file: DMMPool.sol
  line: 1188
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x61639d6ec06c13a96b5eb9560b359d7c648c7759'
  file: DMMPool.sol
  line: 938
  has: approve
  says: approve is a direct call of the holder
  for:
  - action
  - evidence-2
- id: match
  source: '0x61639d6ec06c13a96b5eb9560b359d7c648c7759'
  file: DMMPool.sol
  line: 1190
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address must be the holder
  for:
  - evidence-1
  - what
- id: symbol
  call: '0x61639d6ec06c13a96b5eb9560b359d7c648c7759'
  fn: symbol()(string)
  is: DMM-LP WETH-KNC
  says: the token's symbol is DMM-LP WETH-KNC
  for:
  - what
- id: supply-early
  call: '0x61639d6ec06c13a96b5eb9560b359d7c648c7759'
  fn: totalSupply()(uint256)
  at: 20000000
  is: 209181462666611308860
  says: the supply at block 20,000,000
  for:
  - notes
- id: supply-now
  call: '0x61639d6ec06c13a96b5eb9560b359d7c648c7759'
  fn: totalSupply()(uint256)
  is: 191025895971091599887
  says: the supply at the pinned block differs, so the token moved in between
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ecrecover (DMMPool.sol:1188) and requires owner match (:1190); direct approve (:938-939) remains; no ERC-1271 path or admin allowance setter; fits PQ-19."
  claims: "5de22367f292a3ef1c898558725ab94beedd0b9271a3928f646b9d142e98f6ed"
related: []
---

## What happens

The DMM-LP WETH-KNC token lets a holder approve a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x61639d6ec06c13a96b5eb9560b359d7c648c7759#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x61639d6ec06c13a96b5eb9560b359d7c648c7759#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit (DMMPool.sol, line 1169) recovers the signer on line 1188; the recovered address must equal the holder (line 1190) before the allowance is set. approve (line 938) sets the caller's own allowance. Neither isValidSignature selector is in the code. Under EIP-8151 the recovery returns no address for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 73 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither selector is in the deployed code.
- Ruled out: an unused copy: the supply differs between block 20,000,000 and the pinned block (supply-early, supply-now), so the token moved and is in use here.
- Ruled out: the code is the parent card's code, not another: the runtime code of this address and of the parent's contract hash the same when read at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
