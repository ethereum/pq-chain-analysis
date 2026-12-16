---
id: fytoken-82ac37a7-signed-shortcut-lost
format: 2
title: FYETH2312 holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only gasless approvals stop, for holders who move to real code; approve from their own account still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x82ac37a79d83f8c6e3b55e5e72e1f4acb1e4fe9f'
  name: FYToken
  code: verified
  code_url: https://etherscan.io/address/0x82ac37a79d83f8c6e3b55e5e72e1f4acb1e4fe9f#code
  copies: 8
  family: 160224e6882bb540c5b81370bba8ea70
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve spenders by a direct call instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x82ac37a79d83f8c6e3b55e5e72e1f4acb1e4fe9f'
  file: '@yield-protocol/utils-v2/src/token/ERC20Permit.sol'
  lines:
  - 77
  - 81
  has: signer != address(0) && signer == owner
  says: permit recovers the signer with ecrecover and accepts only the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x82ac37a79d83f8c6e3b55e5e72e1f4acb1e4fe9f'
  file: '@yield-protocol/utils-v2/src/token/ERC20.sol'
  lines:
  - 69
  - 71
  has: return _setAllowance(msg.sender, spender, wad);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x82ac37a79d83f8c6e3b55e5e72e1f4acb1e4fe9f'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a direct approve succeeds at the block
  for:
  - action
  - justification
  - what
- id: permit-live
  call: '0x82ac37a79d83f8c6e3b55e5e72e1f4acb1e4fe9f'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'permit is open at the block: a call passes the deadline check and fails only at the signature check'
  for:
  - what
- id: maturity
  call: '0x82ac37a79d83f8c6e3b55e5e72e1f4acb1e4fe9f'
  fn: maturity()(uint256)
  is: '1703862000'
  says: the series matured at 2023-12-29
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
- who: r-82ac37a7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Yield FYToken FYETH2312: permit checks only ecrecover against the owner (no ERC-1271, no maturity
    gate); approve stays open. Matured 2023-12-29, small supply. LOW to INFORMATIONAL PQ-19. Refuter agrees; no
    corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "a3289ebd056d7426c2df6c9e1a045a0ef772b11625c8b851037ef985f02e4afb"
related: []
---

## What happens

This token, a fixed-maturity series that matured in December 2023, lets a holder set an allowance by signing a permit with ECDSA. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve stays open by a direct call.

## Evidence

- [permit](https://etherscan.io/address/0x82ac37a79d83f8c6e3b55e5e72e1f4acb1e4fe9f#code) recovers the signer with ecrecover and requires it to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol lines 55-84) checks only the deadline, builds the EIP-712 hash with the owner's nonce, recovers the signer with ecrecover and requires it to be non-zero and equal to owner, then sets the allowance. There is no pause, role or maturity guard on permit; a call at the block with a dummy signature and the largest deadline runs to the recovery and reverts with 'invalid signature'. approve (ERC20.sol lines 69-71) sets the allowance of msg.sender with no signature, so a holder whose account has real code can still grant allowances, and transfer, redeem(receiver, amount) and the other holder functions take msg.sender. The series matured (maturity 1703862000, chiAtMaturity recorded) and its total supply at the block is 10,207,076,646,409 base units. No ERC-1271 path exists.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: a fixed gas amount: permit calls ecrecover through Solidity's builtin, which forwards all gas (line 77).
- Ruled out: a check that someone else holds and acts on later: the permit is used at once to set an allowance, and the holder can reset it by approve.
- Ruled out: a path closed for good: permit has no maturity or pause guard, and the call at the block reaches the signature check.
- Ruled out: a proxy or upgrade: the tool read no proxy slot and no upgrade selector; the card says nothing about upgrades.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
