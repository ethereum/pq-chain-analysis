---
id: contract-a26b9621-signed-shortcut-lost
format: 2
title: SY srReUSDe holders must approve directly before their account takes real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit path is lost for a holder whose account takes real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa26b9621fb842d7e19c1c46db79706b85f174807'
  code: bytecode
  code_url: https://etherscan.io/address/0xa26b9621fb842d7e19c1c46db79706b85f174807#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7fb7c22d4a4ff9dcff0eaa8b534cdf98488b4aa3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, before moving your account to real
  code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0xa26b9621fb842d7e19c1c46db79706b85f174807'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the token has a signed permit function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0xa26b9621fb842d7e19c1c46db79706b85f174807'
  fn: approve(address,uint256)
  says: the token has a direct approve function
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xa26b9621fb842d7e19c1c46db79706b85f174807'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 selector, so a signer with code is not asked
  for:
  - justification
  - what
- id: permit-err
  call: '0xa26b9621fb842d7e19c1c46db79706b85f174807'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit with a signature not from the owner is refused as an invalid signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a26b9621, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SY srReUSDe holders must approve directly before their account takes real code. A permit that
    recovers the holder with ECDSA only, with a direct approve beside it: PQ-19 INFORMATIONAL (a migration notice:
    it breaks only when a holder moves its own account to code), was LOW. Filed as a candidate (unverified code,
    bytecode evidence). Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit(0xd505accf) and approve(0x095ea7b3) are in the bytecode, 0x1626ba7e is absent, and permit reverts 'ERC20Permit: invalid signature'; this is PQ-19, as the card says."
  claims: "7e084011cde0d194b3d3b6efae668451798fc5504f3b5f1e8ec8191932729ad2"
- who: "skylenet:T-01a264c0-4d6e-76d1-84f9-c207fa419123, Anthropic Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit passes for a fresh key's own signature, 'ERC20Permit: invalid signature' for another owner; approve present; no 1271 selector in either form"
  claims: "7e084011cde0d194b3d3b6efae668451798fc5504f3b5f1e8ec8191932729ad2"
related: []
---

## What happens

This token lets a holder set an allowance with an ECDSA permit signature or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [Code at the token](https://etherscan.io/address/0xa26b9621fb842d7e19c1c46db79706b85f174807#code) is unverified; its bytecode has the permit and approve functions.

## Reviewer notes

### Mechanism

Unverified bytecode matches OpenZeppelin ERC20Permit: permit(owner,spender,value,deadline,v,r,s) (0xd505accf) reverts 'ERC20Permit: expired deadline' past the deadline and 'ERC20Permit: invalid signature' when the ECDSA-recovered address is not owner. The ERC-1271 selector 0x1626ba7e is absent, so a signer with real code is never asked. approve (0x095ea7b3) needs no signature. Judged from bytecode and error strings only; the recovered address was not traced to the owner comparison.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: selector 0x1626ba7e is not in the code.
- Ruled out: Unpriced assets held by the token were not read; the card makes no claim about what it holds.
- Ruled out: The owner (an EIP-7702 delegated account) was not judged; it is not part of the permit path.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
