---
id: contract-77e7a066-signed-shortcut-lost
format: 2
title: 't2 token: permit stops for holders whose accounts take real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only the signed approval; a holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x77e7a066405d18b4576618ce2bc29f15d3697f73'
  code: bytecode
  code_url: https://etherscan.io/address/0x77e7a066405d18b4576618ce2bc29f15d3697f73#code
  copies: 1
  upgradeable: 'no'
  admin: '0xea271b4a190c0e650994bc194a970b69e0d0dfe8'
value:
  usd: 3
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders by a direct approve call before their account takes real code.
evidence_level: bytecode
checks:
- id: symbol
  call: '0x77e7a066405d18b4576618ce2bc29f15d3697f73'
  fn: symbol()(string)
  is: T2
  says: the token's symbol is T2
  for:
  - what
- id: supply
  call: '0x77e7a066405d18b4576618ce2bc29f15d3697f73'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply at this address
  for:
  - what
- id: permit-fn
  selector: '0x77e7a066405d18b4576618ce2bc29f15d3697f73'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x77e7a066405d18b4576618ce2bc29f15d3697f73'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x77e7a066405d18b4576618ce2bc29f15d3697f73'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '5'
  from: '0x0000000000000000000000000000000000001234'
  is: 'true'
  says: approve succeeds for an arbitrary caller with no signature
  for:
  - action
  - evidence-2
  - justification
- id: ecrecover-shape
  bytecode: '0x77e7a066405d18b4576618ce2bc29f15d3697f73'
  has: 6020806080600060015afa8c3d511461103c5763ddafbaef
  says: a STATICCALL to address 1 (ecrecover) with all gas, whose result is compared with the holder, reverting
    InvalidPermit on mismatch
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x77e7a066405d18b4576618ce2bc29f15d3697f73'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x77e7a066405d18b4576618ce2bc29f15d3697f73'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-signer
  call: '0x77e7a066405d18b4576618ce2bc29f15d3697f73'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0xddafbaef'
  says: permit with an unexpired deadline rejects a signature whose recovered address is not the holder (InvalidPermit)
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-77e7a066, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token T2: permit compares a full-gas ecrecover with the holder (InvalidPermit), no
    ERC-1271; approve writes the same allowance. PQ-19, candidate on bytecode. INFORMATIONAL (re-rated from LOW).
    Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit's ecrecover-to-holder compare with InvalidPermit revert and no 1271 selector are in the bytecode; direct approve succeeds for any caller at the block"
  claims: "58f36a15cba7eb50624699cf9e77196d9cc74c82ff0506511825c25204fb480a"
related: []
---

## What happens

The t2 token lets a holder approve a spender by an ECDSA signature (permit) or by a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x77e7a066405d18b4576618ce2bc29f15d3697f73#code) recovers a signer by ECDSA and reverts unless it equals the holder; the holder's account is never asked.
- [approve](https://etherscan.io/address/0x77e7a066405d18b4576618ce2bc29f15d3697f73#code) sets the same allowance by a direct call from the holder, with no signature.

## Reviewer notes

### Mechanism

The code is unverified (7,806 bytes, no proxy), read from bytecode and by calls at block 26,438,999. It is a Solady-style ERC20 named t2 (symbol T2, 18 decimals, supply 1e27) with permit, nonces and DOMAIN_SEPARATOR, and an owner. permit first reverts PermitExpired (0x1a15a3cc) past the deadline, then builds the EIP-712 digest, calls the ecrecover precompile with all gas (GAS then STATICCALL to address 1) and compares the returned address with the owner argument; on mismatch it reverts InvalidPermit (0xddafbaef). On a match it bumps the nonce, writes the allowance and emits Approval. No isValidSignature selector is in the code, so a holder whose account has real code is never asked. approve sets the caller's allowance with no signature. The code also gives Permit2 an infinite allowance by default; Permit2's own signature checks are Permit2's matter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount for the recovery: the ecrecover STATICCALL is preceded by GAS, so it forwards all gas.
- Ruled out: a missing direct path: approve is in the code and a call from an arbitrary holder returns true at the block.
- Ruled out: an unused implementation: the address is not a proxy target in the dossier, holds the token itself (supply 1e27) and has no copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
