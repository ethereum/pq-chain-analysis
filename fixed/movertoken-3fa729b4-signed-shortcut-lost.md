---
id: movertoken-3fa729b4-signed-shortcut-lost
format: 2
title: Permit signatures stop for token holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit path is lost; the holder's own approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3fa729b4548becbad4eab6ef18413470e6d5324c'
  name: MoverToken
  code: verified
  code_url: https://etherscan.io/address/0xb05e8de2036ba9eaa4439b3c2243494a162203a5#code
  proxy_of: '0xb05e8de2036ba9eaa4439b3c2243494a162203a5'
  copies: 2
  family: 0b12ad435caf27ecbeeb3c19edee5953
  upgradeable: 'yes'
  admin: '0x000000000000000000000000000000000000dead'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Approve spenders with a direct approve call, not permit, before moving the account to real code.
evidence_level: source
checks:
- id: permitsrc
  source: '0xb05e8de2036ba9eaa4439b3c2243494a162203a5'
  file: MoverToken.sol
  lines:
  - 1826
  - 1832
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to equal the owner
  for:
  - evidence-1
- id: recover
  source: '0xb05e8de2036ba9eaa4439b3c2243494a162203a5'
  file: MoverToken.sol
  line: 1853
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer comes from ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: supply
  call: '0x3fa729b4548becbad4eab6ef18413470e6d5324c'
  fn: totalSupply()(uint256)
  args: []
  is: '9965789243854501701696794'
  says: the token has a non-zero supply
  for:
  - notes
- id: permitok
  call: '0x3fa729b4548becbad4eab6ef18413470e6d5324c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x0000000000000000000000000000000000000002'
  - '1000'
  - '18446744073709551615'
  - '27'
  - '0xc08f1f7edede3a35914e7fed7ce342ff98560bca866e2a79b5532243204cace9'
  - '0x132fc31e3d9e1995a0df72b5c58582ac4a2025c1d577b5ef6e01bdeecd217311'
  is: []
  says: permit runs for a valid signature of the owner's own key
  for:
  - notes
- id: stubsame
  call: '0x3fa729b4548becbad4eab6ef18413470e6d5324c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x0000000000000000000000000000000000000002'
  - '1000'
  - '18446744073709551615'
  - '27'
  - '0xf120f5c1eb3261114638f3eea1737fa27abf503bf8c0d8b9aadc3e416089d4f6'
  - '0x0a5f2233a2809925389f7329614613ff31d47dbcdc63dfc62dd14ef5096483dd'
  reverts_with: 'ERC20Permit: invalid signature'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: an owner with code that answers the ERC-1271 magic value is refused
  for:
  - justification
  - what
- id: stubnone
  call: '0x3fa729b4548becbad4eab6ef18413470e6d5324c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x0000000000000000000000000000000000000002'
  - '1000'
  - '18446744073709551615'
  - '27'
  - '0xf120f5c1eb3261114638f3eea1737fa27abf503bf8c0d8b9aadc3e416089d4f6'
  - '0x0a5f2233a2809925389f7329614613ff31d47dbcdc63dfc62dd14ef5096483dd'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call without that code gives the same refusal
  for:
  - notes
- id: approve
  call: '0x3fa729b4548becbad4eab6ef18413470e6d5324c'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - '1000'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 'true'
  says: a direct approve from a holder's address succeeds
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
- who: r-0x3fa729b4, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: permit takes a signature only when ecrecover returns the owner (the stub
    differential: same call with and without code at the owner, same revert); approve works; a proxy whose implementation
    is a bare implementation; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover signer == owner (MoverToken.sol:1826-1832, 1853); stubsame/stubnone show no ERC-1271 path; permitok shows it live; approve works directly"
  claims: "db35a7efa66f944370d1f4fb003effc8fa64a2afda7305fc4793994b4dbc2a1b"
related: []
---

## What happens

The token's permit accepts an approval only when ecrecover returns the owner; it never asks the owner through ERC-1271. Holders whose accounts take real code lose permit; an approve call from the holder still works.

## Evidence

- [permit](https://etherscan.io/address/0xb05e8de2036ba9eaa4439b3c2243494a162203a5#code) requires the ecrecover result to equal the owner.

## Reviewer notes

### Mechanism

permit (permitsrc) hashes the typed data, takes the signer from the recovery (recover) and requires it equal to the owner. stubsame and stubnone: the same permit call for an owner address, with and without code that answers the ERC-1271 magic value, give the same revert, so the contract does not ask the owner. permitok: a call with a valid signature of a throwaway key for its own address succeeds at the block, so the path executes. approve: a direct approve from an address succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: stubsame shows the same revert with and without such code.
- Ruled out: a closed path: permitok succeeds and supply reads non-zero (supply).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
