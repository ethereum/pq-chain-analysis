---
id: bitcorn-39eb2701-signed-shortcut-lost
format: 2
title: Permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their own account to real code lose the permit; they can still approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39eb270155c78cbe8cdad4050fd8b8512f806a21'
  name: Bitcorn
  code: verified
  code_url: https://etherscan.io/address/0x13a1ecd9dc60b36aa42ff23f52089afa651832b0#code
  proxy_of: '0x13a1ecd9dc60b36aa42ff23f52089afa651832b0'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders to approve directly, not by permit, before moving their account to real code.
evidence_level: source
checks:
- id: impl
  storage: '0x39eb270155c78cbe8cdad4050fd8b8512f806a21'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000013a1ecd9dc60b36aa42ff23f52089afa651832b0'
  says: the address runs the code of the implementation
  for:
  - notes
- id: recover
  source: '0x13a1ecd9dc60b36aa42ff23f52089afa651832b0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x13a1ecd9dc60b36aa42ff23f52089afa651832b0'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit then requires the recovered address to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: live
  call: '0x39eb270155c78cbe8cdad4050fd8b8512f806a21'
  is: 0x
  says: a permit signed by the owner's own key runs and does not revert
  data: '0xd505accf00000000000000000000000062d283fe6939c01fc88f02c6d2c9a547cc3e265600000000000000000000000000000000000000000000000000000000000000aa000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001bd1e64c497ea05a830e28c5f684cff1daed6485dda9d51604f1fb579c7ab17a9e19726f49520aca6d279b0629a07e84cdb3944a4a4102820ab1a9a5031c385e4f'
  for:
  - what
- id: wrong
  call: '0x39eb270155c78cbe8cdad4050fd8b8512f806a21'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x62d283FE6939c01FC88f02C6d2C9A547Cc3e2656'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '4102444800'
  - '27'
  - '0x846958ad911378341df4c78ae8bc3b5b780321e2493a876483eb99c0fbbe6900'
  - '0x5c1bbd41aed68a3ad81953e2bab92c7cb2fec8a7a52022680c5db9e0f5c1fdd6'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit signed by another key reverts with the invalid-signature message
  for:
  - notes
- id: wrongstub
  call: '0x39eb270155c78cbe8cdad4050fd8b8512f806a21'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x62d283FE6939c01FC88f02C6d2C9A547Cc3e2656'
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  - '4102444800'
  - '27'
  - '0x846958ad911378341df4c78ae8bc3b5b780321e2493a876483eb99c0fbbe6900'
  - '0x5c1bbd41aed68a3ad81953e2bab92c7cb2fec8a7a52022680c5db9e0f5c1fdd6'
  override:
    '0x62d283fe6939c01fc88f02c6d2c9a547cc3e2656':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: the same call with ERC-1271-answering code at the owner reverts the same way
  for:
  - what
- id: approve
  call: '0x39eb270155c78cbe8cdad4050fd8b8512f806a21'
  fn: approve(address,uint256)(bool)
  args:
  - '0x00000000000000000000000000000000000000aa'
  - '1'
  from: '0x62d283FE6939c01FC88f02C6d2C9A547Cc3e2656'
  is: 'true'
  says: the holder's own approve call succeeds
  for:
  - action
  - justification
  - what
- id: paused
  call: '0x39eb270155c78cbe8cdad4050fd8b8512f806a21'
  fn: paused()(bool)
  is: 'false'
  says: transfers are not paused
  for:
  - notes
- id: supply
  call: '0x39eb270155c78cbe8cdad4050fd8b8512f806a21'
  fn: totalSupply()(uint256)
  says: the token has a supply
  is: '1523741130000000000'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x39eb2701, the row's refuter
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
    guards read; refuter agreed, no objections.'
- who: "reader-87"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20PermitUpgradeable.sol:71-72) ECDSA-recovers and requires signer == owner; wrongstub with the ERC-1271 magic stub reverts like wrong, live permit runs, approve works."
  claims: "8a64dd43e115629aa959766da16edd48efef05571f3482219d0c6e77b254ea4a"
related: []
---

## What happens

This token lets a holder approve a spender by signing a permit. The permit accepts only a signature that ECDSA-recovers to the holder, and never asks the holder's account itself. A holder whose account takes real code can no longer approve this way, but can still call approve itself.

## Evidence

- [permit](https://etherscan.io/address/0x13a1ecd9dc60b36aa42ff23f52089afa651832b0#code) recovers the signer with ECDSA and requires it to equal the owner.

## Reviewer notes

### Mechanism

recover and compare show permit recovering with ECDSA and comparing with the owner. wrong shows another key's signature reverting; wrongstub shows the same call reverting the same way when the owner's account holds code answering the ERC-1271 magic value. live shows a permit signed by the owner's own key running at the block, paused shows transfers not paused, supply shows a supply. approve shows the holder's own approve succeeding. impl shows the address runs the implementation's code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: wrongstub reverts the same as wrong, so none is asked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
