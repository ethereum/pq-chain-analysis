---
id: vnxdgr-6d57b2e0-signed-shortcut-lost
format: 2
title: VNX Gold permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A holder whose account takes real code loses permit; approve still works, so the holder only needs
  the direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d57b2e05f26c26b549231c866bdd39779e4a488'
  name: VNXDGR
  code: verified
  code_url: https://etherscan.io/address/0x6b456a9bdc0f6849c0e54306acc56b67a2957a56#code
  proxy_of: '0x6b456a9bdc0f6849c0e54306acc56b67a2957a56'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc8bb8eda94931ca2f20ef43ea7dbd58e68400400'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Approve spenders with approve, not permit, before moving the account to real code.
evidence_level: onchain
checks:
- id: name
  call: '0x6d57b2e05f26c26b549231c866bdd39779e4a488'
  fn: name()(string)
  is: VNX Gold
  says: the token's own name
  for:
  - what
- id: recover
  source: '0x6b456a9bdc0f6849c0e54306acc56b67a2957a56'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x6b456a9bdc0f6849c0e54306acc56b67a2957a56'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: require(signer == owner,
  says: the recovered address must equal the owner
  for:
  - evidence-1
  - what
- id: paused
  call: '0x6d57b2e05f26c26b549231c866bdd39779e4a488'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: supply
  call: '0x6d57b2e05f26c26b549231c866bdd39779e4a488'
  fn: totalSupply()(uint256)
  is: 433604060000000000000
  says: the token has a supply
  for:
  - what
  - whose
- id: permit-ok
  call: '0x6d57b2e05f26c26b549231c866bdd39779e4a488'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 4102444800
  - 28
  - '0x60a5255a412c2ba8d768d5fbb6f0bb5bfa05776d3256550bc44db5195260bdab'
  - '0x678e9cddaf087bdc5c4c586af14c6bdd4f00676fd6d03f6d14dabb7d3d97650e'
  says: a permit with a valid signature of a throwaway owner runs without reverting
  is: []
  for:
  - justification
  - what
- id: permit-bad
  call: '0x6d57b2e05f26c26b549231c866bdd39779e4a488'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 4102444800
  - 28
  - '0x60a5255a412c2ba8d768d5fbb6f0bb5bfa05776d3256550bc44db5195260bdab'
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit with another signature is refused
  for:
  - notes
- id: stub
  call: '0x6d57b2e05f26c26b549231c866bdd39779e4a488'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000bb'
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  - 4102444800
  - 28
  - '0x60a5255a412c2ba8d768d5fbb6f0bb5bfa05776d3256550bc44db5195260bdab'
  - '0x678e9cddaf087bdc5c4c586af14c6bdd4f00676fd6d03f6d14dabb7d3d97650e'
  override:
    '0x00000000000000000000000000000000000000bb':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: an owner with code answering the ERC-1271 magic value is still refused for a signature it did not make
  for:
  - action
  - justification
  - what
- id: approve
  call: '0x6d57b2e05f26c26b549231c866bdd39779e4a488'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - 1000
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: a direct approve from a holder runs
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6d57b2e0, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Token proxy whose permit recovers with ecrecover only (stub-owner differential: a stub answering
    the ERC-1271 magic value is refused; a throwaway owner''s signature is accepted, another''s refused); approve
    from the holder still works; not paused and has a supply, so live. PQ-19, INFORMATIONAL (was LOW). The name
    is the one a call check returned. No reader corrections; refuter agreed, no objections.'
- who: "reader-64"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSAUpgradeable.recover and requires signer == owner (ERC20PermitUpgradeable.sol:71-72); no ERC-1271 branch; paused false, supply nonzero; approve runs directly."
  claims: "d7bd21a831f52dabb4dd874379a44bbf4714abbde3bbe011b01ef0157c21e79e"
related: []
---

## What happens

The VNX Gold token lets a holder set an allowance with a signed permit, checked only with ecrecover. A holder whose account takes real code can no longer produce an accepted permit; approve from the holder still works. The permit path is live: the token is not paused and has a supply.

## Evidence

- [permit](https://etherscan.io/address/0x6b456a9bdc0f6849c0e54306acc56b67a2957a56#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

recover and cmp show permit recovers with ECDSA and compares with the owner argument; stub shows an owner with code answering the ERC-1271 magic value is still refused for a signature of another key; permit-ok and permit-bad show the path runs for a valid signature only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: permit has none (recover, cmp).
- Ruled out: Paused or closed: paused is false and supply is nonzero (paused, supply).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
