---
id: charm-97af4b32-signed-shortcut-lost
format: 2
title: Charm token holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Permit stops for a holder whose account takes real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x97af4b32037c065700799cadb9adaab6ee1acf86'
  name: Charm
  code: bytecode
  code_url: https://etherscan.io/address/0x97af4b32037c065700799cadb9adaab6ee1acf86#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: clonecode
  code: '0x97af4b32037c065700799cadb9adaab6ee1acf86'
  is: contract
  bytes: 125
  says: the address holds a 125-byte clone
  for:
  - evidence-2
- id: clonelogic
  bytecode: '0x97af4b32037c065700799cadb9adaab6ee1acf86'
  has: 631903975a31d42a8d15bd5d3babfb0d6c09f926
  says: the clone's code names the logic it runs
  for:
  - evidence-2
  - what
- id: permitsel
  selector: '0x631903975a31d42a8d15bd5d3babfb0d6c09f926'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the logic carries the permit selector
  for:
  - evidence-1
  - what
- id: approvesel
  selector: '0x631903975a31d42a8d15bd5d3babfb0d6c09f926'
  fn: approve(address,uint256)
  says: the logic carries the approve selector
  for:
  - action
  - what
- id: ecrec
  bytecode: '0x631903975a31d42a8d15bd5d3babfb0d6c09f926'
  has: 60015afa
  says: the logic calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x631903975a31d42a8d15bd5d3babfb0d6c09f926'
  has: 6001600160a01b0316141590
  says: permit compares the recovered address with the owner argument
  for:
  - justification
  - what
- id: no1271
  bytecode: '0x631903975a31d42a8d15bd5d3babfb0d6c09f926'
  has: 1626ba7e
  absent: true
  says: the logic has no ERC-1271 isValidSignature check
  for:
  - evidence-1
  - what
- id: approvedirect
  bytecode: '0x631903975a31d42a8d15bd5d3babfb0d6c09f926'
  has: 6024359033610bef56
  says: approve writes the caller's allowance with no signature
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x97af4b32037c065700799cadb9adaab6ee1acf86'
  fn: totalSupply()(uint256)
  is: 1000
  says: the clone reports a total supply of 1000 base units
  for:
  - evidence-2
- id: name
  call: '0x97af4b32037c065700799cadb9adaab6ee1acf86'
  fn: name()(string)
  is: Charm
  says: the token name the clone reports is Charm
  for:
  - evidence-2
  - name
- id: domain
  call: '0x97af4b32037c065700799cadb9adaab6ee1acf86'
  fn: DOMAIN_SEPARATOR()(bytes32)
  is: '0x806238c011977c458c76b61d372e40788488a12c3c8160542d78126e900efee6'
  says: the clone answers a permit domain separator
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
- who: r-97af4b32, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Charm clone of unverified logic 0x63190397, read from its bytes: permit recovers with ECDSA and
    must equal the owner, beside approve for the caller. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration
    notice; a candidate at bytecode level. The refuter agreed. Correction by the reader: the action now tells the
    team what to tell holders; no claim changed.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytes of the logic show ecrecover with all gas and the owner compare (ecrec, cmp), no ERC-1271 (no1271); approve direct (approvedirect)"
  claims: "1bb83bfd7096f8c4f5e2adfb020ccc929458b5592f03a02bef66580ced996d82"
related: []
---

## What happens

This token clone lets a holder approve a spender by a signed permit, which it recovers with ECDSA and compares with the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and a direct approve still works.

## Evidence

- [The logic's bytecode](https://etherscan.io/address/0x631903975a31d42a8d15bd5d3babfb0d6c09f926#code) recovers the permit signer with ecrecover and has no ERC-1271 check.
- [The clone](https://etherscan.io/address/0x97af4b32037c065700799cadb9adaab6ee1acf86#code) runs that logic and reports the name Charm and a total supply of 1000 in its smallest unit.

## Reviewer notes

### Mechanism

The address is a 125-byte clone that copies its calldata, appends 70 bytes of immutable arguments and delegatecalls the logic 0x631903975a31d42a8d15bd5d3babfb0d6c09f926, which has no verified source. In the logic's bytecode, permit (selector 0xd505accf, dispatch at 0x00a8, body at 0x0113) reverts when the block time is past the deadline, increments the owner's nonce, builds the EIP-712 digest with a domain separator over the chain id and the clone's own address (0x0b27), and calls the ecrecover precompile with all remaining gas (0x0c96). It reverts unless the recovery succeeds and the recovered address equals the owner argument (0x024b), then writes the allowance in the clone's own storage and emits Approval (0x0bef). approve (0x08cf) writes the same allowance for the caller with no signature. No pause flag, owner or other stored guard sits on the permit path, so it is live at the block for any holder. Balances and transfers are kept by the hub 0xb7bf53a8f4870df4d4be66e5c019882be4490c96, which the logic calls; permit and approve do not call it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with real code: neither selector 0x1626ba7e nor the legacy 0x20c13b0b appears in the logic's bytecode.
- Ruled out: an exit locked behind the signature: approve sets the same allowance by a direct call, so nothing is locked and the root issue is the lost signed shortcut, not an own-signature-only exit.
- Ruled out: a fixed gas amount for the recovery: the precompile call forwards all remaining gas (PUSH1 0x01, GAS, STATICCALL at 0x0c93).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
