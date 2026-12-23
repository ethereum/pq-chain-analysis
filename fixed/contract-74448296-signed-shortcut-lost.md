---
id: contract-74448296-signed-shortcut-lost
format: 2
title: Gyroscope ECLP WETH/USDT0 permit is lost once a holder takes real code
status: candidate
severity: INFORMATIONAL
justification: Gasless permit asks only ECDSA and never the owner's account; approve by the holder still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7444829687cd9f3d6b377bc0d1dd1aeb90310de5'
  code: bytecode
  code_url: https://etherscan.io/address/0x7444829687cd9f3d6b377bc0d1dd1aeb90310de5#code
  copies: 1
  admin: '0xa14dcc773c94021d5a0006bef8862afc84b9b647'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell holders to approve themselves instead of signing a permit before their account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x7444829687cd9f3d6b377bc0d1dd1aeb90310de5'
  fn: name()(string)
  is: Gyroscope ECLP WETH/USDT0
  says: the token's own name
  for:
  - what
- id: permit-ok
  call: '0x7444829687cd9f3d6b377bc0d1dd1aeb90310de5'
  data: '0xd505accf00000000000000000000000078711fb50f46d933b68c8708caa6e7e418b88da100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b03a12e7de6eaf53abf2ae52834a0a19caf7e4abb912f1df46e0da1f1ff18e4d0676529d181779bfd5bb1a1421da74e47869a7485d0c5185d7c320330325d60ed'
  is: 0x
  says: a permit signed by a throwaway key for itself, value 5, runs
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: permit-wrong
  call: '0x7444829687cd9f3d6b377bc0d1dd1aeb90310de5'
  data: '0xd505accf00000000000000000000000078711fb50f46d933b68c8708caa6e7e418b88da100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b03a12e7de6eaf53abf2ae52834a0a19caf7e4abb912f1df46e0da1f1ff18e4d0676529d181779bfd5bb1a1421da74e47869a7485d0c5185d7c320330325d60ed'
  reverts_with: BAL#504
  says: 'the same signature with another value reverts: the recovered address is compared with the owner'
  for:
  - what
- id: permit-stub
  call: '0x7444829687cd9f3d6b377bc0d1dd1aeb90310de5'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001b03a12e7de6eaf53abf2ae52834a0a19caf7e4abb912f1df46e0da1f1ff18e4d0676529d181779bfd5bb1a1421da74e47869a7485d0c5185d7c320330325d60ed'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: BAL#504
  says: 'an owner with real code that answers the ERC-1271 magic value to any call is not asked: the permit reverts'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x7444829687cd9f3d6b377bc0d1dd1aeb90310de5'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the code
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0x7444829687cd9f3d6b377bc0d1dd1aeb90310de5'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the code
  for:
  - what
- id: approve
  call: '0x7444829687cd9f3d6b377bc0d1dd1aeb90310de5'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 5
  from: '0x78711Fb50F46D933b68c8708caA6e7e418B88DA1'
  is: true
  says: a holder's direct approve runs
  for:
  - action
  - justification
  - what
  - whose
- id: permit-expired
  call: '0x7444829687cd9f3d6b377bc0d1dd1aeb90310de5'
  data: '0xd505accf00000000000000000000000078711fb50f46d933b68c8708caa6e7e418b88da1000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000050000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b03a12e7de6eaf53abf2ae52834a0a19caf7e4abb912f1df46e0da1f1ff18e4d0676529d181779bfd5bb1a1421da74e47869a7485d0c5185d7c320330325d60ed'
  reverts_with: BAL#209
  says: a permit past its deadline reverts
  for:
  - notes
- id: nonce-zero
  call: '0x7444829687cd9f3d6b377bc0d1dd1aeb90310de5'
  fn: nonces(address)(uint256)
  args:
  - '0x78711Fb50F46D933b68c8708caA6e7e418B88DA1'
  is: 0
  says: the throwaway key's permit nonce is unused
  for:
  - notes
- id: supply
  call: '0x7444829687cd9f3d6b377bc0d1dd1aeb90310de5'
  fn: totalSupply()(uint256)
  is: 1000000
  says: the token's total supply is 1,000,000 units
  for:
  - what
- id: zero-bal
  call: '0x7444829687cd9f3d6b377bc0d1dd1aeb90310de5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000000
  says: the zero address holds the whole supply
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-74448296, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-19): permit accepts only an owner ECDSA signature (a stub
    with code is refused); a direct approve works; dormant as read (supply is held by the zero address, no real
    holder); unverified code, a candidate at bytecode level.'
- who: "reader-84"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok/permit-stub/no-1271 show ECDSA-only permit, approve still runs; supply==zero-bal shows no holder, and the card states the path is dormant (rule 6)."
  claims: "fd7c478e4b6216cf16acffa9d91177d94b735bdab5e373030f01a7c0ded6b0b9"
related: []
---

## What happens

Gyroscope ECLP WETH/USDT0 approves a spender by permit or by approve. The permit accepts only an ECDSA signature by the owner and never asks the owner's account (ERC-1271). A holder whose account takes real code keeps approve and loses the permit. Only the zero address holds tokens now.

## Evidence

- [Contract code](https://etherscan.io/address/0x7444829687cd9f3d6b377bc0d1dd1aeb90310de5#code) is not verified; a permit signed by a test key passes, and one whose owner answers ERC-1271 reverts.

## Reviewer notes

### Mechanism

permit-ok: a valid ECDSA permit by a test key runs; permit-wrong: a changed value reverts; permit-stub: owner with stub that answers the ERC-1271 magic value for any call still reverts; no-1271: both ERC-1271 selectors absent from the code; approve: the holder approves directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a dependence on an ERC-1271 branch: permit-stub and no-1271 show none.
- Ruled out: a closed path: permit-ok runs for a valid in-time signature (expired: permit-expired reverts), nonce used once (nonce-zero).
- Ruled out: a live balance: supply equals the zero address balance, so no holder exists at the block (supply, zero-bal); the path is dormant until a holder exists.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
