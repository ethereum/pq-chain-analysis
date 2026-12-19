---
id: contract-0caf0254-signed-shortcut-lost
format: 2
title: OMGSwap V2 pool token holders lose permit if their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval stops for such a holder; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0caf0254717a220b02a15d648b6c2762c882a72e'
  code: bytecode
  code_url: https://etherscan.io/address/0x0caf0254717a220b02a15d648b6c2762c882a72e#code
  copies: 10
  family: 79ae0ea0276a6e561cb9eb3396d9e882
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by a direct approve call, not by permit, before moving the account to real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x0caf0254717a220b02a15d648b6c2762c882a72e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - justification
  - what
- id: approve
  selector: '0x0caf0254717a220b02a15d648b6c2762c882a72e'
  fn: approve(address,uint256)
  says: the code has a direct approve function
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x0caf0254717a220b02a15d648b6c2762c882a72e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 function selector
  for:
  - what
- id: recover
  bytecode: '0x0caf0254717a220b02a15d648b6c2762c882a72e'
  has: 601f1981019281900390910190855afa1580156117fe573d6000803e3d6000fd5b50
  says: the recovery is a staticcall with all gas, as in the standard pair code
  for:
  - evidence-1
  - justification
  - what
- id: owner
  bytecode: '0x0caf0254717a220b02a15d648b6c2762c882a72e'
  has: 6001600160a01b038116158015906118345750886001600160a01b0316
  says: the recovered address must be nonzero and equal the owner argument
  for:
  - evidence-1
  - what
- id: token0
  call: '0x0caf0254717a220b02a15d648b6c2762c882a72e'
  fn: token0()(address)
  is: '0x9043d4d51C9d2e31e3F169de4551E416970c27Ef'
  says: the contract is a pair with a token0 and holds the pool's liquidity token
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0caf0254-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-43, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The unverified pool code contains the permit selector 0xd505accf. Its body hashes the permit
    data, runs ecrecover with all gas, then requires the recovered address to be nonzero and equal to the owner
    argument. No other staticcall targets the owner, so no ERC-1271 path exists. The selector 0x095ea7b3 (approve)
    is present, so the holder can approve by direct call. INFORMATIONAL PQ-19 (was LOW); a candidate on bytecode
    evidence, as the author found and the refuter agrees.'
- who: "reader-43"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Uniswap-V2-style pair (name OMGSwap V2 read on chain) whose permit recovers by ecrecover and compares to owner with no ERC-1271 path, approve present; PQ-19 INFORMATIONAL fits and every claim is backed."
  claims: "650b1bda3342b1350b9e4101ec8cf96914076a3ad95a9f975ce65d8659b77c88"
related: []
---

## What happens

The pool token has a signed approval, permit. Permit accepts a signature that recovers to the owner named in the call and never asks the owner's contract. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps working.

## Evidence

- [Pool bytecode](https://etherscan.io/address/0x0caf0254717a220b02a15d648b6c2762c882a72e#code) recovers the permit signer with ecrecover and compares it with the owner argument.

## Reviewer notes

### Mechanism

The unverified pool code contains the permit selector 0xd505accf. Its body hashes the permit data, runs ecrecover with all gas, then requires the recovered address to be nonzero and equal to the owner argument. No other staticcall targets the owner, so no ERC-1271 path exists. The selector 0x095ea7b3 (approve) is present, so the holder can approve by direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: ERC-1271: the selector 0x1626ba7e is absent from the code.
- Ruled out: fixed gas: the ecrecover call passes gas() (opcode 5a before staticcall).
- Ruled out: the 10 copies in the dossier are other addresses; this card is about this pool only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
