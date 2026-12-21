---
id: contract-b058b261-signed-shortcut-lost
format: 2
title: FORM-LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct approve still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb058b2612d4cd6e548438b10cb57371bbae13328'
  code: bytecode
  code_url: https://etherscan.io/address/0xb058b2612d4cd6e548438b10cb57371bbae13328#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 485
  basis: held
activity:
  txs_90d: 19
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0xb058b2612d4cd6e548438b10cb57371bbae13328'
  fn: symbol()(string)
  is: FORM-LP-V1
  says: the pool token's symbol is FORM-LP-V1
  for:
  - what
- id: supply
  call: '0xb058b2612d4cd6e548438b10cb57371bbae13328'
  fn: totalSupply()(uint256)
  is: '154120951804916921'
  says: 'the pool token has a supply at this address: it is in use here'
  for:
  - what
- id: permit-fn
  selector: '0xb058b2612d4cd6e548438b10cb57371bbae13328'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xb058b2612d4cd6e548438b10cb57371bbae13328'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: recover
  bytecode: '0xb058b2612d4cd6e548438b10cb57371bbae13328'
  has: '600060018286868660405160008152'
  says: permit prepares a static call to the ecrecover precompile at address 1
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  bytecode: '0xb058b2612d4cd6e548438b10cb57371bbae13328'
  has: 1415801561274e57508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b6127c057
  says: permit requires the recovered address to be nonzero and equal to the owner argument before approving
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  bytecode: '0xb058b2612d4cd6e548438b10cb57371bbae13328'
  has: 60006112b933848461315e56
  says: approve calls the internal approve with the caller as owner, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb058b2612d4cd6e548438b10cb57371bbae13328'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb058b2612d4cd6e548438b10cb57371bbae13328'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b058b261, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified FORM/USDT Uniswap V2 pair: permit accepts only the holder''s own ECDSA signature,
    direct approve stays. PQ-19, INFORMATIONAL (re-rated from LOW), candidate on bytecode. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode: permit staticcalls ecrecover (0x26c8) and at 0x2716-0x2752 requires recovered != 0 and == owner else INVALID_SIGNATURE; approve calls internal approve with CALLER; no 1271 selectors"
  claims: "128f2380c03dbb71dbdd313ed0fe54738e0c79c38a0c8c8eb282e1e05fe6a76a"
related: []
---

## What happens

The FORM-LP pool token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xb058b2612d4cd6e548438b10cb57371bbae13328#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xb058b2612d4cd6e548438b10cb57371bbae13328#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair code (FORM/USDT, name FORM LP Token V1). permit (selector 0xd505accf) builds the EIP-712 digest and calls the ecrecover precompile (address 1) with all remaining gas at byte 0x26c8; at 0x2716-0x2752 it requires the recovered address to be nonzero and equal to the owner argument, else reverts with 'UniswapV2: INVALID_SIGNATURE', then calls the internal approve at 0x315e. approve (selector 0x095ea7b3) jumps to 0x12ac, which calls the same internal approve with CALLER as owner, so the holder sets its own allowance directly. No ERC-1271 selector is present. Under EIP-8151 the recovery returns nothing for an account with real code, so such a holder's permit reverts; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount for the recovery: the staticcall to address 1 forwards GAS (byte 0x26c8), so the higher recovery price breaks nothing by itself.
- Ruled out: an unused address: totalSupply is 154,120,951,804,916,921 and the pool holds 485,223,657 USDT base units at the block.
- Ruled out: another signed function: the study's scanner counts one recovery call in this code, and the one read here (byte 0x26c8) is permit's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
