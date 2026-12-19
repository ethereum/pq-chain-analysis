---
id: vyper-contract-707f9118-signed-shortcut-lost
format: 2
title: bETH permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost; the holder can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x707f9118e33a9b8998bea41dd0d46f38bb963fc8'
  name: Vyper_contract
  code: verified
  code_url: https://etherscan.io/address/0x707f9118e33a9b8998bea41dd0d46f38bb963fc8#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3e40d73eb977dc6a537af587d48316fee66e9c8c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Approve spenders with a direct approve call, not a signed permit, once your account takes real code.
evidence_level: source
checks:
- id: permit
  source: '0x707f9118e33a9b8998bea41dd0d46f38bb963fc8'
  file: Vyper_contract.vy
  line: 153
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit recovers the signer with ecrecover and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x707f9118e33a9b8998bea41dd0d46f38bb963fc8'
  file: Vyper_contract.vy
  lines:
  - 121
  - 123
  has: 'def approve(spender: address, amount: uint256) -> bool:'
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x707f9118e33a9b8998bea41dd0d46f38bb963fc8'
  fn: totalSupply()(uint256)
  is: '1006766946039695139443'
  says: bETH has a supply held by its token holders
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-707f9118, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: bETH permit stops working for holders whose accounts take real code. A signed shortcut (permit,
    signed relay or vote) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19 INFORMATIONAL
    (a migration notice), was LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit asserts ecrecover(digest,v,r,s)==owner (line 153) with no ERC-1271 or pause guard; approve (121-123) is the direct twin; name is set to 'bETH' in the constructor (line 49)."
  claims: "68efc412f8d70594fd739dac8ce7c13df45fcd08d0b3aa653b89151cea8eb07f"
related: []
---

## What happens

bETH lets a holder set an allowance by signing a permit that the contract checks with ecrecover against the owner. A holder whose account takes real code no longer passes that check; an EIP-7702 delegation keeps working. The holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0x707f9118e33a9b8998bea41dd0d46f38bb963fc8#code) asserts ecrecover(...) == owner and has no ERC-1271 branch.
- [approve](https://etherscan.io/address/0x707f9118e33a9b8998bea41dd0d46f38bb963fc8#code) sets the allowance from msg.sender with no signature.

## Reviewer notes

### Mechanism

permit (lines 129-157) builds an EIP-712 digest, recovers the signer with ecrecover and asserts it equals the owner argument; there is no code-size or ERC-1271 branch. approve (lines 121-125) sets allowance[msg.sender][spender] with no signature. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts for that owner; approve is unaffected.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: permit has none (lines 129-157).
- Ruled out: a fixed gas amount: ecrecover is the Vyper builtin, no constant gas is given (scan reports none).
- Ruled out: the signature is not rechecked later: permit sets the allowance at once, so nothing is held by another party.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
