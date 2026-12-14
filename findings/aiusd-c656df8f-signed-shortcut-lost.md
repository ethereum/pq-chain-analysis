---
id: aiusd-c656df8f-signed-shortcut-lost
format: 2
title: AIUSD holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still approve and delegate by
  direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  name: AIUSD
  code: bytecode
  code_url: https://etherscan.io/address/0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell holders whose accounts will take real code to approve and delegate by direct call, not by signature.
evidence_level: bytecode
checks:
- id: name
  call: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  fn: name()(string)
  args: []
  is: AIUSD
  says: the token's name is AIUSD
  for:
  - name
  - what
- id: supply
  call: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  fn: totalSupply()(uint256)
  args: []
  is: '47381229000000000000000000'
  says: the supply is 47,381,229 tokens of 18 decimals
  for:
  - evidence-2
- id: cap
  call: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  fn: cap()(uint256)
  args: []
  is: '47381229000000000000000000'
  says: 'the cap equals the supply: all of it is minted'
  for:
  - evidence-2
- id: dep-bal
  call: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x43296903cfbe16985a8827841b07bec64baa98a0'
  is: '47381228999999999999999999'
  says: the deployer holds the supply but one wei
  for:
  - evidence-2
- id: dep-code
  code: '0x43296903cfbe16985a8827841b07bec64baa98a0'
  is: empty
  says: the deployer's account has no code
  for:
  - evidence-2
- id: permit-sel
  selector: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - what
- id: permit-rev
  call: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000123400000000000000000000000000000000000000000000000000000000000056780000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e460000000000000000000000003bd79584e72d1ef097d7f3fe1c454268ac0dd53b0000000000000000000000000000000000000000000000000000000000001234'
  says: 'permit with a wrong signature reverts ERC2612InvalidSigner(recovered signer, owner): it compares the ECDSA-recovered
    address with the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecr
  bytecode: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - what
- id: ecdsa-err
  bytecode: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  has: 63f645eedf
  says: the code holds ECDSAInvalidSignature, the revert for a zero recovered signer
  for:
  - what
- id: no-1271
  selector: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not ask ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code does not ask legacy ERC-1271
  for:
  - evidence-1
  - what
- id: dbs-sel
  selector: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - what
- id: approve-sel
  selector: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  fn: approve(address,uint256)
  says: the code has approve, the direct path
  for:
  - action
  - justification
  - what
- id: approve-call
  call: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000005678'
  - '1'
  from: '0x0000000000000000000000000000000000001234'
  is: 'true'
  says: a direct approve by any account succeeds
  for:
  - justification
  - what
- id: delegate-sel
  selector: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  fn: delegate(address)
  says: the code has delegate, the direct path
  for:
  - action
  - justification
  - what
- id: no-pause
  selector: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  fn: paused()
  absent: true
  says: the code has no pause flag
  for:
  - what
- id: no-owner
  selector: '0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6'
  fn: owner()
  absent: true
  says: the code has no owner
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c656df8f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-94, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified AIUSD token, judged from bytecode and calls: permit and delegateBySig check only ECDSA
    (a bad delegateBySig signature reverts with InvalidAccountNonce(recovered, 0)), no ERC-1271; a holder whose
    account takes real code loses both and keeps approve and delegate. INFORMATIONAL PQ-19 candidate; live (no pause,
    owner or role). Refuter agreed; no corrections.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-rev shows permit compares the ECDSA-recovered signer, no ERC-1271 selector, approve-call works; no paused()/owner() so the signed path is live"
  claims: "b0ea242028fa45b6c35f9517f1c579dd29fb86e19563a955dc74b60606016b5e"
related: []
---

## What happens

AIUSD lets a holder approve a spender by a permit it checks only with ECDSA, and delegate votes by signature. A holder whose account takes real code loses both; approve and delegate by direct call still work, and an EIP-7702 delegation keeps working. Permit has no pause: the path is live.

## Evidence

- [The code](https://etherscan.io/address/0xc656df8fb0ea1d3a1c268af7f9b09ec604e38ac6#code) has permit and rejects a permit whose ECDSA-recovered signer is not the owner; it has no ERC-1271 check.
- [The deployer's account](https://etherscan.io/address/0x43296903cfbe16985a8827841b07bec64baa98a0), which has no code, holds all of the 47,381,229 AIUSD supply but one unit of its smallest denomination.

## Reviewer notes

### Mechanism

The code is an unverified ERC-20 named AIUSD with votes, permit, burn and a cap; the whole cap is minted and no mint selector exists. permit (d505accf) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer through the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL) and reverts with ERC2612InvalidSigner(recovered, owner) when they differ, as a call with a wrong signature shows. delegateBySig (c3cda520) recovers the signer the same way and delegates its votes; a zero result reverts with ECDSAInvalidSignature. Nothing asks the owner's code. Under EIP-8151 a holder whose account takes real code recovers nothing, so both signed paths fail for it; approve (095ea7b3) and delegate (5c19a95c) by direct call remain. No owner, pause or setter guards permit: its only guards are the deadline, the nonce and the signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas for ecrecover: the single precompile call forwards GAS, no constant.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: a replay or recoveries: none in the dossier; the address's own transactions up to the block are its deployment and one approve.
- Ruled out: transfers ask an external contract (0x868dbca261820328d79b310a7b452ba27cdd995b, unverified) whether each party is eligible; that gate does not touch permit or approve and has no EIP-8151 effect.
- Ruled out: an admin: no owner() selector; the tool reads it as not upgradeable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
