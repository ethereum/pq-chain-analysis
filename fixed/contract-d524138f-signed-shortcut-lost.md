---
id: contract-d524138f-signed-shortcut-lost
format: 2
title: ETFswap pool shares lose signed approvals for holders with real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves to real code loses the signed approval; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd524138f5d9eb98ce236753b14cff61f30349665'
  code: bytecode
  code_url: https://etherscan.io/address/0xd524138f5d9eb98ce236753b14cff61f30349665#code
  copies: 2
  family: 3f5a376477ac9fd87fcd1162db036613
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: bytecode
checks:
- id: name
  call: '0xd524138f5d9eb98ce236753b14cff61f30349665'
  fn: name()(string)
  is: ETFswap
  says: the token's name is ETFswap
  for:
  - what
- id: permit
  selector: '0xd524138f5d9eb98ce236753b14cff61f30349665'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0xd524138f5d9eb98ce236753b14cff61f30349665'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0xd524138f5d9eb98ce236753b14cff61f30349665'
  has: 4574667377617056323a20494e56414c49445f5349474e4154555245
  says: the code carries the invalid-signature revert of its permit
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
- who: r-d524138f, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-33, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ETFswap pool share token (unverified, read from bytecode and a decompile): permit beside approve,
    no ERC-1271 path, so a holder with real code loses only permit. Re-rated from LOW to INFORMATIONAL PQ-19; stays
    a candidate on unverified code. The refuter agrees and adds that the pool is idle since 2025-02-08.'
- who: "reader-33"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All four checks pass at the block (name ETFswap, permit and approve selectors, the permit's invalid-signature revert in the bytecode), and they back the card's PQ-19 claim: a signed permit is lost for holders with real code while approve stays open, INFORMATIONAL migration notice."
  claims: "5af42f66751d03acd16a5750165bf690773e95a693050e65240d83f5f82129a2"
related: []
---

## What happens

This ETFswap pool share token lets a holder approve a spender with an ECDSA signature (permit) or by calling approve directly. A holder whose account takes real code can no longer use the signed approval; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- The [contract code](https://etherscan.io/address/0xd524138f5d9eb98ce236753b14cff61f30349665#code) has permit and approve, and rejects a signature whose recovered address is not the holder.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. permit (0xd505accf) checks the deadline, increments the holder's nonce, recovers the signer with ecrecover and requires it to be non-zero and equal to the owner argument, else reverts with the invalid-signature message; then sets the allowance. approve (0x095ea7b3) sets the allowance for msg.sender with no signature.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 fallback: the decompiled permit has no call to the owner, only the recovery and the comparison.
- Ruled out: a fixed gas amount for the recovery: the scanner found no constant gas for it.

### Questions

- Who holds the pool shares, and is the pool still used? The dossier shows no call in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
