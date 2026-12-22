---
id: contract-1cc303b4-signed-shortcut-lost
format: 2
title: Luffyswap LP token permits stop working for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder's account takes real code; approve stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1cc303b4fc64f9c658818e762328ecda39b0df14'
  code: bytecode
  code_url: https://etherscan.io/address/0x1cc303b4fc64f9c658818e762328ecda39b0df14#code
  copies: 13
  family: 311bea60a6a49e55e8abdff9a8dfaa30
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Call approve directly instead of signing a permit once your account takes real code.
evidence_level: bytecode
checks:
- id: permit
  selector: '0x1cc303b4fc64f9c658818e762328ecda39b0df14'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x1cc303b4fc64f9c658818e762328ecda39b0df14'
  fn: approve(address,uint256)
  says: the code has approve, a direct call for the same act
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x1cc303b4fc64f9c658818e762328ecda39b0df14'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call
  for:
  - what
- id: typehash
  call: '0x1cc303b4fc64f9c658818e762328ecda39b0df14'
  fn: PERMIT_TYPEHASH()(bytes32)
  is: '0x6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9'
  says: the permit uses the EIP-2612 Permit type hash
  for:
  - evidence-1
  - what
- id: name
  call: '0x1cc303b4fc64f9c658818e762328ecda39b0df14'
  fn: name()(string)
  is: Luffyswap LP
  says: the token is named Luffyswap LP
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1cc303b4-sign, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2 pair code (name Luffyswap LP). The runtime code has the permit selector
    0xd505accf and PERMIT_TYPEHASH() returns the EIP-2612 Permit type hash; in Uniswap V2 pairs permit recovers
    the signer with ecrecover and requires it to equal the owner argument, then approves. approve (0x095ea7b3) does
    the same act by a direct call. The ERC-1271 selector is absent. INFORMATIONAL PQ-19 (was LOW); a candidate on
    bytecode evidence, as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Candidate PQ-19 migration notice: permit with the EIP-2612 type hash, approve beside it and no ERC-1271 are each re-run and true; INFORMATIONAL/liveness and the approve action follow the rules."
  claims: "c2f4a3927311d4b011f6338d0c3b2afca02671d36cc6e87e2ae2fc6934ac71d7"
related: []
---

## What happens

This Luffyswap LP token lets a holder approve a spender by a signed permit or by calling approve directly. It does not ask a signer with code through ERC-1271, so a holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x1cc303b4fc64f9c658818e762328ecda39b0df14#code) holds permit with the standard Permit type hash, and approve beside it.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair code (name Luffyswap LP). The runtime code has the permit selector 0xd505accf and PERMIT_TYPEHASH() returns the EIP-2612 Permit type hash; in Uniswap V2 pairs permit recovers the signer with ecrecover and requires it to equal the owner argument, then approves. approve (0x095ea7b3) does the same act by a direct call. The ERC-1271 selector is absent.

### Checks

- Header facts: this address alone, at block 26,438,999; 13 addresses run this code.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent from the runtime code.
- Ruled out: Fixed gas: the scan reports no constant gas on the recovery.
- Ruled out: Proxy: the tool read no proxy; the code is not upgradeable.

### Questions

- The code is unverified and the decompiler returned nothing: that permit compares the recovered address with the owner argument rests on the Uniswap V2 pair template, not on a read of this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
