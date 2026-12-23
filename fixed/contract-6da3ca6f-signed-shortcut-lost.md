---
id: contract-6da3ca6f-signed-shortcut-lost
format: 2
title: GOODog token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Holders whose accounts take real code lose signed approvals and delegation; direct calls still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6da3ca6fcf5489d333d860072a6f40edec8f1efc'
  code: bytecode
  code_url: https://etherscan.io/address/0x6da3ca6fcf5489d333d860072a6f40edec8f1efc#code
  copies: 3
  family: 6d509b09829cf268cab0e252b084182d
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 133
impact: liveness
action: Use approve and delegate by direct call instead of permit and delegateBySig once an account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x6da3ca6fcf5489d333d860072a6f40edec8f1efc'
  fn: name()(string)
  is: GOODog
  says: the token's name on chain is GOODog
  for:
  - what
- id: permit-ok
  call: '0x6da3ca6fcf5489d333d860072a6f40edec8f1efc'
  data: '0xd505accf000000000000000000000000229858219256f68eb7c0c174dcbc6f1580d5a80c000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b826dec636d92fa289a727e08875baead7fdd24b39298e3e61cdbda416f3bbeb5282ba0ae77a80d3a073a857f03e48152bf663ecdf9ecf398ddb85f974c3ae2da'
  is: 0x
  says: permit for owner 0x2298…a80c, signed by that address's ECDSA key, succeeds
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x6da3ca6fcf5489d333d860072a6f40edec8f1efc'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b826dec636d92fa289a727e08875baead7fdd24b39298e3e61cdbda416f3bbeb5282ba0ae77a80d3a073a857f03e48152bf663ecdf9ecf398ddb85f974c3ae2da'
  reverts_with: '0x4b800e46'
  says: 'the same signature for another owner reverts with ERC2612InvalidSigner: the recovered address must equal
    the owner'
  for:
  - evidence-1
  - what
- id: dbs-ok
  call: '0x6da3ca6fcf5489d333d860072a6f40edec8f1efc'
  data: '0xc3cda520000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001ca02d8ad9e3f6e4b0f663fb0df3785dcdbba3a3339757b6732c1acbbe8005418867fa42e5bd37114148bf81ffe7755255a7fb2b9b54aa40a4924109b43772eeb9'
  is: 0x
  says: delegateBySig signed with an ECDSA key succeeds
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0x6da3ca6fcf5489d333d860072a6f40edec8f1efc'
  has: 1626ba7e
  absent: true
  says: the code never builds an ERC-1271 isValidSignature call
  for:
  - evidence-1
  - what
- id: approve
  call: '0x6da3ca6fcf5489d333d860072a6f40edec8f1efc'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x229858219256f68eb7c0c174dcbc6f1580d5a80c'
  is: true
  says: a holder can approve by a direct call
  for:
  - action
  - justification
  - what
- id: delegate
  call: '0x6da3ca6fcf5489d333d860072a6f40edec8f1efc'
  data: '0x5c19a95c000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x229858219256f68eb7c0c174dcbc6f1580d5a80c'
  is: 0x
  says: a holder can delegate votes by a direct call
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6da3ca6f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GOODog (unverified OZ v5-style ERC20Permit/Votes): permit and delegateBySig accept only the holder''s
    ECDSA signature; direct approve and delegate stay open; INFORMATIONAL PQ-19, candidate on bytecode. Refuter
    agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig succeed with ECDSA signatures and permit reverts ERC2612InvalidSigner for another owner; no ERC-1271 selector; approve and delegate succeed by direct call"
  claims: "f2d7d1a3c7f29af270290eee708df4f808012a06c235f0324bef1295b8bdf860"
related: []
---

## What happens

The GOODog token accepts approvals (permit) and vote delegation (delegateBySig) signed with ECDSA by the holder. A holder whose account takes real code loses both signed paths; an EIP-7702 delegation keeps working. The holder can still call approve and delegate directly.

## Evidence

- In the [contract's code](https://etherscan.io/address/0x6da3ca6fcf5489d333d860072a6f40edec8f1efc#code), permit reverts unless the recovered signer is the owner, and holds no ERC-1271 call.

## Reviewer notes

### Mechanism

The code is unverified. Its interface and revert errors match an OpenZeppelin v5 ERC20 with ERC20Permit and ERC20Votes (eip712Domain, CLOCK_MODE blocknumber, nonces). A permit signed by a fresh key for its own address succeeds in a call at the block; the same signature with another owner reverts with ERC2612InvalidSigner(recovered, owner), so the recovered address is compared with the owner argument. delegateBySig signed by a fresh key succeeds the same way. The ERC-1271 selector 0x1626ba7e does not occur in the bytecode, so a holder with real code has no signature path. approve and delegate called directly by the holder succeed.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a lost right: approve and delegate succeed as direct calls from a holder at the block, so only the signed path is lost.
- Ruled out: a failure under EIP-8151 with nobody migrating: the study's scan of this code reports no constant gas amount for the recovery, and the family lists no replays (a lead, not re-run).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
