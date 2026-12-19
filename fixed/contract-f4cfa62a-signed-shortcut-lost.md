---
id: contract-f4cfa62a-signed-shortcut-lost
format: 2
title: Blade LP holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its own account to real code, and that holder can still approve
  by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  code: bytecode
  code_url: https://etherscan.io/address/0xf4cfa62aff5cf62954c072753acd260dac0dab91#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa372e7f8ba1f0377667c8c52fea2bc3e271a0e68'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve from their own account instead of permit once their accounts take real code.
evidence_level: bytecode
checks:
- id: name
  call: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  fn: name()(string)
  is: Blade LP Token
  says: the token is the Blade LP token
  for:
  - what
- id: permit-sel
  selector: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has permit
  for:
  - justification
  - what
- id: no1271
  selector: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - notes
- id: permit-ecdsa
  call: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x4b800e460000000000000000000000003c5b0a0a7956457ba55d75c9954d50212bced6200000000000000000000000001111111111111111111111111111111111111111'
  says: permit recovers the ECDSA signer and reverts when it is not the owner argument
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  call: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a holder can approve by a direct call
  for:
  - action
  - justification
  - what
- id: supply
  call: '0xf4cfa62aff5cf62954c072753acd260dac0dab91'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-f4cfa62a, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Blade LP token (unverified, sibling of 0x2e8625cb): permit accepts only an ECDSA signature from the
    owner named in the call (ERC2612InvalidSigner otherwise), no ERC-1271; approve from the holder works. Kept INFORMATIONAL
    PQ-19 (re-rated from LOW). totalSupply is 0; the pool can mint again. Candidate on bytecode evidence. Refuter
    agreed; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts with ERC2612InvalidSigner(recovered, owner), no 1271 selector, and approve from the holder returns true: PQ-19 shape confirmed on node"
  claims: "a45514f773eab80e80fb18c04879f0702fe71ae4400fe400d1bc709d1467a85c"
related: []
---

## What happens

The Blade LP token lets a holder grant an allowance by an ECDSA-signed permit, compared with the holder's address. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve still works. At the block the token has no supply.

## Evidence

- [Bytecode](https://etherscan.io/address/0xf4cfa62aff5cf62954c072753acd260dac0dab91#code): a bad permit signature reverts with ERC2612InvalidSigner, naming the recovered signer and the owner.

## Reviewer notes

### Mechanism

Unverified bytecode with OpenZeppelin 5 ERC20Permit selectors (permit 0xd505accf, nonces, DOMAIN_SEPARATOR, eip712Domain). A permit call with a dummy signature for owner 0x1111...1111 reverts with ERC2612InvalidSigner(recovered 0x3c5b0a0a7956457ba55d75c9954d50212bced620, owner) (0x4b800e46), so permit recovers the signer with ecrecover and requires it to equal the owner argument; no ERC-1271 selector 0x1626ba7e is in the code. approve(address,uint256) called from the same owner returns true, so the direct path stays. totalSupply is 0 at block 26,438,999: no holder is affected today, but the pool can mint again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: selector 0x1626ba7e is absent from the bytecode.
- Ruled out: The pool's DESIGNATED_SIGNER check on swaps and deposits is a separate row (fixed-signer) for this address and is not judged here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
