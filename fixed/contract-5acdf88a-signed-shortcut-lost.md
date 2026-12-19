---
id: contract-5acdf88a-signed-shortcut-lost
format: 2
title: TEST token holders lose permit if their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; approve and transfer still work by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5acdf88a6a9676f40add48b87c0c53a393932998'
  code: bytecode
  code_url: https://etherscan.io/address/0x5acdf88a6a9676f40add48b87c0c53a393932998#code
  copies: 17
  family: ae8c0a4a94ba1e394ff920825b4b6305
  upgradeable: 'no'
  admin: '0x800f624835d37eafb2d2dfc009da78069913a44e'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders by a direct approve call, not a permit signature, before moving an account to real code.
evidence_level: executed
checks:
- id: permit
  call: '0x5acdf88a6a9676f40add48b87c0c53a393932998'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x800F624835d37EAFb2D2dfC009dA78069913a44E'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0xf645eedf'
  says: a bad permit signature fails with ECDSAInvalidSignature, so the signer is recovered by ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  selector: '0x5acdf88a6a9676f40add48b87c0c53a393932998'
  fn: approve(address,uint256)
  says: approve exists and needs no signature
  for:
  - action
  - justification
  - what
- id: no1271
  selector: '0x5acdf88a6a9676f40add48b87c0c53a393932998'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - evidence-1
  - what
- id: supply
  call: '0x5acdf88a6a9676f40add48b87c0c53a393932998'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: the supply is 1e26 units of a token named TEST
  for:
  - what
  - whose
- id: ownerbal
  call: '0x5acdf88a6a9676f40add48b87c0c53a393932998'
  fn: balanceOf(address)(uint256)
  args:
  - '0x800F624835d37EAFb2D2dfC009dA78069913a44E'
  is: '100000000000000000000000000'
  says: the owner address holds the entire supply
  for:
  - what
  - whose
- id: ownercode
  code: '0x800f624835d37eafb2d2dfc009da78069913a44e'
  is: empty
  says: the holder is an externally owned account
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5acdf88a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TEST token holders lose permit if their accounts take real code. A signed shortcut (permit, signed
    relay or vote) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19 INFORMATIONAL (a
    migration notice: it breaks only when a holder moves its own account to code), was LOW. Filed as confirmed.
    Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit call reverts ECDSAInvalidSignature (0xf645eedf), so the signer is recovered by ECDSA; no 0x1626ba7e; approve 0x095ea7b3 present; supply and EOA holder re-read: PQ-19 fits."
  claims: "af7bc43f2de8427a72b10f063aff885ef0075daaaabab274cd13ad25b5fe420d"
- who: "skylenet:T-01a264c0-4d6e-76d1-84f9-c207fa419123, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit passes for a fresh key's own signature, fails ERC2612InvalidSigner for another owner; no 0x1626ba7e or shifted 0x0b135d3f; one EOA holds all 1e26 (100M at 18 dec)"
  claims: "af7bc43f2de8427a72b10f063aff885ef0075daaaabab274cd13ad25b5fe420d"
related: []
---

## What happens

This token (named TEST) lets a holder approve a spender by ECDSA permit signature, with no ERC-1271 path. A holder whose account takes real code can no longer sign permits; approve still works, and so does an EIP-7702 delegation. One externally owned account holds the whole supply.

## Evidence

- [Code](https://etherscan.io/address/0x5acdf88a6a9676f40add48b87c0c53a393932998#code) answers permit with an invalid-signature error for a bad signature, so it recovers the signer itself.

## Reviewer notes

### Mechanism

Unverified bytecode of a standard OpenZeppelin-5-style ERC-20 with permit, pause, mint and burn. permit(owner, spender, value, deadline, v, r, s) rejects an expired deadline, then recovers the signer with ECDSA and fails with ECDSAInvalidSignature on a bad signature; the 1271 selector is absent from the code. approve (0x095ea7b3) is present and needs no signature. Judged from simulated calls and selectors, not source.

### Checks

- Header facts: this address alone, at block 26,438,999; 17 addresses run this code.
- Ruled out: an ERC-1271 path: selector 0x1626ba7e is absent from the code.
- Ruled out: direct path: approve is present, so the act stays open to the holder.
- Ruled out: paused: paused() is false at the block, so the permit path is open.
- Ruled out: this card does not cover the 16 other addresses running the same code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
