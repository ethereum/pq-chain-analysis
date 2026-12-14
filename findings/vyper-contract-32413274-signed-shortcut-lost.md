---
id: vyper-contract-32413274-signed-shortcut-lost
format: 2
title: Permit signatures stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves to real code loses permit; approve still works, and no shares exist.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x32413274504908460f0c373c7f20f429fb80ed3a'
  name: Vyper_contract
  code: verified
  code_url: https://etherscan.io/address/0x662fbf2c1e4b04342eeba6371ec1c7420042b86f#code
  proxy_of: '0x662fbf2c1e4b04342eeba6371ec1c7420042b86f'
  copies: 9
  family: 1d95bb2452e2f109616d710b62c813d3
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve from their own account, not permit, before moving it to real code.
evidence_level: source
checks:
- id: ecrecover
  source: '0x662fbf2c1e4b04342eeba6371ec1c7420042b86f'
  file: Vyper_contract.vy
  lines:
  - 754
  - 754
  has: assert ecrecover(digest, v, r, s) == owner
  says: permit accepts only a signature whose ECDSA recovery equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: live
  call: '0x32413274504908460f0c373c7f20f429fb80ed3a'
  fn: permit(address,address,uint256,uint256,bytes)(bool)
  args:
  - '0xc708343A81d27FfD7916009FE9330176F34Cff19'
  - '0x1111111111111111111111111111111111111111'
  - 5
  - 0
  - '0xefa54d64817a3b5cceb5b1d228707d01f34525de6702d260b095cd2c5c9ed1aa7196a1458315f293fd91211e40db85fa3e4c2c55dfe44e850e5b00639c3c1e0e1c'
  is: true
  says: permit executes for a valid signature of the owner
  for:
  - what
- id: tamper
  call: '0x32413274504908460f0c373c7f20f429fb80ed3a'
  fn: permit(address,address,uint256,uint256,bytes)(bool)
  args:
  - '0xc708343A81d27FfD7916009FE9330176F34Cff19'
  - '0x1111111111111111111111111111111111111111'
  - 6
  - 0
  - '0xefa54d64817a3b5cceb5b1d228707d01f34525de6702d260b095cd2c5c9ed1aa7196a1458315f293fd91211e40db85fa3e4c2c55dfe44e850e5b00639c3c1e0e1c'
  reverts: true
  says: the same signature for another amount is refused
  for:
  - what
- id: nostub
  call: '0x32413274504908460f0c373c7f20f429fb80ed3a'
  fn: permit(address,address,uint256,uint256,bytes)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x1111111111111111111111111111111111111111'
  - 5
  - 0
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  reverts: true
  says: an invalid signature for an owner without code is refused
  for:
  - what
- id: stub
  call: '0x32413274504908460f0c373c7f20f429fb80ed3a'
  fn: permit(address,address,uint256,uint256,bytes)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x1111111111111111111111111111111111111111'
  - 5
  - 0
  - '0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000011b'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: the same call is still refused when the owner has code that answers the ERC-1271 magic value
  for:
  - action
  - justification
  - what
- id: approve
  call: '0x32413274504908460f0c373c7f20f429fb80ed3a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 5
  from: '0x2222222222222222222222222222222222222222'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: true
  says: an account with code can still approve directly
  for:
  - action
  - justification
  - what
- id: approvesrc
  source: '0x662fbf2c1e4b04342eeba6371ec1c7420042b86f'
  file: Vyper_contract.vy
  lines:
  - 681
  - 683
  has: self.allowance[msg.sender][spender] = amount
  says: approve sets the allowance of the caller with no signature
  for:
  - action
  - what
- id: supply
  call: '0x32413274504908460f0c373c7f20f429fb80ed3a'
  fn: totalSupply()(uint256)
  is: 0
  says: no shares exist
  for:
  - justification
  - what
- id: limit
  call: '0x32413274504908460f0c373c7f20f429fb80ed3a'
  fn: depositLimit()(uint256)
  is: 0
  says: the deposit limit is zero
  for:
  - what
- id: shutdown
  call: '0x32413274504908460f0c373c7f20f429fb80ed3a'
  fn: emergencyShutdown()(bool)
  is: false
  says: emergency shutdown is off
  for:
  - what
- id: depositsrc
  source: '0x662fbf2c1e4b04342eeba6371ec1c7420042b86f'
  file: Vyper_contract.vy
  lines:
  - 848
  - 853
  has: assert self._totalAssets() + amount <= self.depositLimit
  says: a deposit above the limit is refused
  for:
  - what
- id: setlimit
  source: '0x662fbf2c1e4b04342eeba6371ec1c7420042b86f'
  file: Vyper_contract.vy
  lines:
  - 463
  - 464
  has: assert msg.sender == self.governance
  says: only the governance address sets the deposit limit
  for:
  - what
- id: gov
  call: '0x32413274504908460f0c373c7f20f429fb80ed3a'
  fn: governance()(address)
  is: '0x16388463d60FFE0661Cf7F1f31a7D658aC790ff7'
  says: the governance address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x32413274, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: an EIP-1167 clone whose implementation''s permit accepts only an ECDSA recovery
    equal to the owner; approve works; dormant (total supply 0, deposit limit 0); the implementation 0x662fbf2c…
    is added as a row; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover==owner (Vyper_contract.vy:754); stub vs nostub refused alike, approve works with code; totalSupply 0, depositLimit 0, setLimit governance-only settle dormant"
  claims: "06f67c8e4c9f02b8a80e4c94b23b07ff9ec7f91a5f76babca1f790d9a157ad10"
related: []
---

## What happens

This contract's permit accepts only a signature whose ECDSA recovery equals the owner, and asks no ERC-1271 contract. A holder whose account takes real code loses permit, but approve still works from it. The path is dormant: no shares exist and the deposit limit is zero until governance raises it.

## Evidence

- [permit](https://etherscan.io/address/0x662fbf2c1e4b04342eeba6371ec1c7420042b86f#code) requires the ECDSA recovery to equal the owner.

## Reviewer notes

### Mechanism

ecrecover shows permit compares the ECDSA recovery with the owner; live and tamper show it runs for a valid signature only; nostub and stub give the same refusal with and without ERC-1271 code at the owner; approve shows the direct call works from an account with code; supply, limit, shutdown, depositsrc, setlimit and gov show the dormant state.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path: stub is refused like nostub.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
