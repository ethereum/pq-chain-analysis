---
id: l2govtoken-d2642639-signed-shortcut-lost
format: 2
title: Scroll permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder moving its own account to real code loses permit; approve still works directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd26426393d9cce416d36b3310f6d02eeff2796fb'
  name: L2GovToken
  code: verified
  code_url: https://etherscan.io/address/0xe18b905f8fe4e6cf71ee43e6476119181be89597#code
  proxy_of: '0xe18b905f8fe4e6cf71ee43e6476119181be89597'
  copies: 4
  family: 74f94c9efe5697ad4fe79793c35be631
  upgradeable: 'yes'
  admin: '0xfbf7e1a0270842a48e96392dd297ac573e8e10c4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve by a direct call from the account, not by signed permit, once it takes real code.
evidence_level: source
checks:
- id: name
  source: '0xe18b905f8fe4e6cf71ee43e6476119181be89597'
  file: src/L2GovToken.sol
  line: 12
  has: contract L2GovToken is
  says: the implementation is L2GovToken
  for:
  - evidence-1
- id: permit-ecdsa
  source: '0xe18b905f8fe4e6cf71ee43e6476119181be89597'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 66
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-cmp
  source: '0xe18b905f8fe4e6cf71ee43e6476119181be89597'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 66
  - 70
  has: if (signer != owner)
  says: permit reverts unless the recovered signer is the owner, with no other branch
  for:
  - evidence-1
  - what
- id: approve-src
  source: '0xe18b905f8fe4e6cf71ee43e6476119181be89597'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 155
  - 158
  has: address owner = _msgSender();
  says: approve takes the owner from the caller, with no signature
  for:
  - action
  - what
- id: tokname
  call: '0xd26426393d9cce416d36b3310f6d02eeff2796fb'
  fn: name()(string)
  is: Scroll
  says: the token's name
  for:
  - justification
- id: supply
  call: '0xd26426393d9cce416d36b3310f6d02eeff2796fb'
  fn: totalSupply()(uint256)
  is: '0'
  says: total supply is 0
  for:
  - what
- id: approve-direct
  call: '0xd26426393d9cce416d36b3310f6d02eeff2796fb'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a direct approve from an account succeeds
  for:
  - action
  - justification
  - what
- id: stub-permit
  call: '0xd26426393d9cce416d36b3310f6d02eeff2796fb'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  - '18446744073709551615'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x2222222222222222222222222222222222222222':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts: true
  says: permit reverts for an owner whose code answers the ERC-1271 magic value to any signature
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xd2642639, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-87, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: ECDSA-only permit (no ERC-1271 branch: a same-call differential with and
    without code at the owner) while the direct approve still works; the card states its live or dormant state from
    guards read; unverified code stays a candidate at bytecode level; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and reverts unless signer==owner (ERC20PermitUpgradeable.sol:66-70); stub-permit reverts for an ERC-1271 owner; approve is caller-based; supply 0"
  claims: "2d3471fb695358ad1b98647cf5b77c2a91cbaf2be521a8cc018b9cc4c932a00a"
related: []
---

## What happens

Permit recovers the signer with ECDSA only and never asks the owner account through ERC-1271. A holder whose account takes real code can no longer approve by signed permit, but a direct approve still works. Total supply is 0, so no one holds tokens yet and the path is dormant.

## Evidence

- [permit](https://etherscan.io/address/0xe18b905f8fe4e6cf71ee43e6476119181be89597#code) recovers the signer with ECDSA and reverts unless it equals the owner.

## Reviewer notes

### Mechanism

permit-ecdsa and permit-cmp show the recovered address is compared with the owner and no ERC-1271 branch follows. stub-permit shows the call still reverts when the owner has code answering the ERC-1271 magic value. approve-src and approve-direct show the direct path. supply shows total supply 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path in permit: stub-permit reverts with an ERC-1271-answering owner, permit-cmp has no other branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
