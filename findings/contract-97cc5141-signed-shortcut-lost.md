---
id: contract-97cc5141-signed-shortcut-lost
format: 2
title: 'CREATE token: permit stops for holders whose accounts take real code'
status: candidate
severity: INFORMATIONAL
justification: Breaks only the signed approval; a holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97cc5141306321c88856ef7cb4cf4fd479c902f4'
  code: bytecode
  code_url: https://etherscan.io/address/0x97cc5141306321c88856ef7cb4cf4fd479c902f4#code
  copies: 10
  family: 085917be67d8fa3e4198ad1579b76cbf
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Tell holders to approve spenders by a direct call, not permit, once their account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x97cc5141306321c88856ef7cb4cf4fd479c902f4'
  fn: name()(string)
  is: CREATE
  says: the token's name is CREATE
  for:
  - what
- id: supply
  call: '0x97cc5141306321c88856ef7cb4cf4fd479c902f4'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply at this address
  for:
  - what
- id: permit-fn
  selector: '0x97cc5141306321c88856ef7cb4cf4fd479c902f4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x97cc5141306321c88856ef7cb4cf4fd479c902f4'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x97cc5141306321c88856ef7cb4cf4fd479c902f4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x97cc5141306321c88856ef7cb4cf4fd479c902f4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: ecrecover-shape
  bytecode: '0x97cc5141306321c88856ef7cb4cf4fd479c902f4'
  has: 82805260015afa
  says: a STATICCALL to address 1 (ecrecover) that forwards all gas (GAS then STATICCALL)
  for:
  - evidence-1
  - what
- id: permit-signer
  call: '0x97cc5141306321c88856ef7cb4cf4fd479c902f4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000001'
  - '0'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0x4b800e460000000000000000000000007914aaea2339c93bf9a99380d73f085ab010af770000000000000000000000000000000000000000000000000000000000000001'
  says: permit recovers an address (0x7914...af77) from the signature and rejects it as not the holder (0x...01)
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
- who: r-97cc5141, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CREATE token (unverified, no owner): permit rejects any recovered signer that is not the holder,
    no ERC-1271; direct approve stays open. PQ-19, INFORMATIONAL (re-rated from LOW), candidate on bytecode evidence.
    Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts ERC2612InvalidSigner on an ECDSA mismatch, the only external call is one all-gas STATICCALL (ecrecover), no 1271 selector; approve works by direct call at block 26438999"
  claims: "5390b4f589c343c15e84a840fcbd97d6d9fb55dd99cc6e84fa8e64f2fe9532c4"
related: []
---

## What happens

The CREATE token lets a holder approve a spender by an ECDSA signature (permit) or by a direct call (approve). A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x97cc5141306321c88856ef7cb4cf4fd479c902f4#code) recovers a signer by ECDSA and rejects it unless it equals the holder; the holder's account is never asked.
- [approve](https://etherscan.io/address/0x97cc5141306321c88856ef7cb4cf4fd479c902f4#code) does the same act by a direct call, with no signature.

## Reviewer notes

### Mechanism

The code is unverified (3,462 bytes, no proxy, no owner function), read from bytecode and by calls at block 26,438,999. It is an OpenZeppelin v5-style ERC20Permit with EIP-5267 eip712Domain, a fixed SUPPLY of 1,000,000,000 tokens and a metadataURI pointing at a launchpad API. permit with an unexpired deadline builds the EIP-712 digest, recovers an address through ECDSA tryRecover, and reverts with ERC2612InvalidSigner(recovered, owner) unless they match; on a match it sets the allowance. The one STATICCALL in the code goes to the ecrecover precompile with all gas (PUSH1 1, GAS, STATICCALL). The code has no CALL or DELEGATECALL and neither isValidSignature selector, so a holder with real code is never asked. approve sets the allowance for the caller without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 10 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and the only external call is the one STATICCALL to the precompile.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL is preceded by GAS, so it forwards all gas.
- Ruled out: an unused implementation: the address is not a proxy and holds the token itself (name CREATE, supply 1,000,000,000 tokens).
- Ruled out: a missing direct path: the approve selector is in the code and acts for the caller.
- Ruled out: other copies of this code (9 more addresses per the study's tables) are not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
