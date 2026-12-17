---
id: ptoken-ab960f71-signed-shortcut-lost
format: 2
title: ParaSpace pFRAX holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Permit fails for a holder whose account takes real code; a direct approve call still sets the same
  allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xab960f71a011733b2d375b33b00ea546da1db1fa'
  name: PToken
  project: paraspace
  code: verified
  code_url: https://etherscan.io/address/0x2c337f74a52005edbfb931f82ba7743189fc8024#code
  proxy_of: '0x2c337f74a52005edbfb931f82ba7743189fc8024'
  copies: 1
value:
  usd: 10
  basis: held
activity: {}
impact: liveness
action: Tell pFRAX holders to set allowances with a direct approve call instead of permit before moving their accounts
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2c337f74a52005edbfb931f82ba7743189fc8024'
  file: contracts/protocol/tokenization/PToken.sol
  line: 279
  has: require(owner == ecrecover(digest, v, r, s), Errors.INVALID_SIGNATURE);
  says: permit accepts only an ECDSA signature that recovers to the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve-src
  source: '0x2c337f74a52005edbfb931f82ba7743189fc8024'
  file: contracts/protocol/tokenization/base/IncentivizedERC20.sol
  lines:
  - 169
  - 177
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0xab960f71a011733b2d375b33b00ea546da1db1fa'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1'
  from: '0x0000000000000000000000000000000000000001'
  is: true
  says: a direct approve call succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-try
  call: '0xab960f71a011733b2d375b33b00ea546da1db1fa'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '1'
  - '99999999999'
  - '27'
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000023739000000000000000000000000000000000000000000000000000000000000'
  says: permit with a signature that does not recover to the owner reverts with error 79
  for:
  - what
- id: impl
  storage: '0xab960f71a011733b2d375b33b00ea546da1db1fa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000002c337f74a52005edbfb931f82ba7743189fc8024'
  says: the proxy runs the PToken implementation at the block
  for:
  - evidence-1
- id: name
  call: '0xab960f71a011733b2d375b33b00ea546da1db1fa'
  fn: name()(string)
  is: ParaSpace Derivative Token FRAX
  says: the token names itself ParaSpace Derivative Token FRAX on chain
  for:
  - project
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
- who: r-ab960f71b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-151, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ParaSpace pFRAX proxy (PToken 0x2c337f74), 10.6 pFRAX against 10.17 FRAX held: permit is ecrecover
    only, approve stays open: PQ-19 INFORMATIONAL notice, candidate while whose is unread. Refuter agreed. No correction
    by the reader.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires owner == ecrecover (PToken.sol:279) with only deadline and nonce guards, and approve (IncentivizedERC20.sol:169-177) succeeds by direct call at the block"
  claims: "05c47b2f8fd998d5835e4bb60305174d44994e7a938061885d3fc9b3af27c8bc"
related: []
---

## What happens

ParaSpace's pFRAX token lets a holder grant an allowance with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x2c337f74a52005edbfb931f82ba7743189fc8024#code) requires the owner to equal the address ecrecover returns, with no other way to sign.
- [approve](https://etherscan.io/address/0x2c337f74a52005edbfb931f82ba7743189fc8024#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation slot names PToken 0x2c337f74 at the block. PToken.permit (lines 250-283) checks the deadline and the owner's nonce, builds the EIP-712 digest and requires owner == ecrecover(digest, v, r, s), reverting with error 79 otherwise; it then bumps the nonce and calls _approve. IncentivizedERC20.approve (lines 169-177) calls _approve(_msgSender(), spender, amount) with no signature, and increaseAllowance does the same. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner while approve stays open. The token holds 10.17 FRAX, the underlying of its 10.6 pFRAX supply.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none, and ecrecover appears once in the verified source (PToken.sol line 279).
- Ruled out: a rated issue: no gas amount is fixed for the recovery and no one else's signature is checked later; permit only sets an allowance that approve also sets.
- Ruled out: dormancy: a direct approve from an arbitrary address returns true at the block, and permit with a bad signature reverts with error 79, so both paths run.
- Ruled out: other copies: the reader lists eleven other ParaSpace proxies running this implementation on its own task; this card covers only this address.

### Questions

- Whose money are the 10.17 FRAX this token holds? It is likely suppliers' deposits behind the 10.6 pFRAX supply, but no funding read (FRAX transfers into this address) was made; the reader can settle it from the FRAX Transfer logs to this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
