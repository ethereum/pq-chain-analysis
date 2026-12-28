---
id: lexicus-collerius-05c3b095-signed-shortcut-lost
format: 2
title: Lexicus Collerius permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost for a holder with real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05c3b095adbe351fc904a362e7917ad5100d3a0c'
  name: Lexicus_Collerius
  code: verified
  code_url: https://etherscan.io/address/0x05c3b095adbe351fc904a362e7917ad5100d3a0c#code
  copies: 2
  family: 00af1ad6021e8c0ab4a82e6ad6925601
  upgradeable: 'no'
  admin: '0x8e479343a2b242319fb37fedb54ad2295b536439'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Approve spenders with a direct approve call, not permit, once the holding account moves to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x05c3b095adbe351fc904a362e7917ad5100d3a0c'
  file: ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x05c3b095adbe351fc904a362e7917ad5100d3a0c'
  file: ERC20Permit.sol
  lines:
  - 62
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner, then sets the allowance
  for:
  - evidence-1
- id: approve
  source: '0x05c3b095adbe351fc904a362e7917ad5100d3a0c'
  file: ERC20.sol
  lines:
  - 132
  - 136
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x05c3b095adbe351fc904a362e7917ad5100d3a0c'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the total supply is 1e27 units
  for:
  - what
  - whose
- id: owner-balance
  call: '0x05c3b095adbe351fc904a362e7917ad5100d3a0c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8e479343a2b242319fb37fedb54ad2295b536439'
  is: '1000000000000000000000000000'
  says: the owner's account holds the whole supply
  for:
  - what
  - whose
- id: owner
  call: '0x05c3b095adbe351fc904a362e7917ad5100d3a0c'
  fn: owner()(address)
  is: '0x8e479343a2b242319fb37fedb54ad2295b536439'
  says: the owner is the account that holds the supply
  for:
  - what
  - whose
- id: trading
  call: '0x05c3b095adbe351fc904a362e7917ad5100d3a0c'
  fn: tradingEnabled()(bool)
  is: 'false'
  says: trading is not enabled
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
- who: r-05c3b095, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Lexicus Collerius, an ERC-20 token with an ECDSA-only permit. PQ-19, INFORMATIONAL. Its owner''s
    account holds the whole supply and trading is off. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit takes only the holder's ECDSA signature, approve sets the same allowance directly, both cited: PQ-19, INFORMATIONAL. Owner balance equals the supply."
  claims: "b13b396cbbc6b56b82e917a11cc18dfc5e284d6d8d07d2587142c3c8781c0449"
related: []
---

## What happens

The Lexicus Collerius token lets a holder approve a spender through a permit signed with ECDSA, or by calling approve directly. A holder whose account takes real code loses the permit; an EIP-7702 delegation keeps working. Its owner's account holds the whole supply, and trading is not enabled.

## Evidence

- [permit](https://etherscan.io/address/0x05c3b095adbe351fc904a362e7917ad5100d3a0c#code) recovers the signer with ECDSA and requires it to equal the owner; approve needs no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 44-67) hashes the EIP-712 permit, recovers the signer with ECDSA.recover (line 61), reverts unless it equals owner (line 62), then sets the allowance. There is no ERC-1271 branch. approve (ERC20.sol, lines 132-136) sets the same allowance for msg.sender with no signature. At the block, owner() is 0x8e47...6439, an account with no code, and its balance equals totalSupply (1e27), so no other address holds tokens; tradingEnabled is false and the pair is created.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the verified source has no isValidSignature call.
- Ruled out: a rated issue: nothing here recovers with a fixed gas amount, and permit only sets an allowance the holder can also set by approve.
- Ruled out: not-in-use: the address is a deployed token, not an implementation; its supply sits with the owner's account, and the rules file an address whatever its activity.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
