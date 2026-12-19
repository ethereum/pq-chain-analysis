---
id: contract-05644789-rotate-signer-before-migrating
format: 2
title: Operator key signing for this vault must be replaced before moving to code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an operator moves its account to real code; the owner can add another operator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05644789a1162a7ca2e9e3e96e1af38270c25150'
  code: bytecode
  code_url: https://etherscan.io/address/0x05644789a1162a7ca2e9e3e96e1af38270c25150#code
  proxy_of: '0x37b97260449c8b1ae104fa647f3c675125024c27'
  copies: 3
  family: 5f43728a4561d6fdbb1d2ced80165558
  upgradeable: 'yes'
  admin: '0x199eda525acfa49383197e2452beb5a44c49b6b1'
value:
  usd: 56
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new operator with setOperator before an operator key moves its account to real code.
evidence_level: bytecode
checks:
- id: erc1271
  selector: '0x37b97260449c8b1ae104fa647f3c675125024c27'
  fn: isValidSignature(bytes32,bytes)
  says: the implementation answers ERC-1271 isValidSignature
  for:
  - evidence-1
  - justification
  - what
- id: setop
  selector: '0x37b97260449c8b1ae104fa647f3c675125024c27'
  fn: setOperator(address,bool)
  says: the implementation has setOperator
  for:
  - action
  - evidence-1
  - justification
- id: isop
  call: '0x05644789a1162a7ca2e9e3e96e1af38270c25150'
  fn: isOperator(address)(bool)
  args:
  - '0x199eda525acfa49383197e2452beb5a44c49b6b1'
  is: 'true'
  says: 0x199e...b6b1 is an operator at the block
  for:
  - evidence-1
  - justification
  - what
- id: opeoa
  code: '0x199eda525acfa49383197e2452beb5a44c49b6b1'
  is: empty
  says: the operator is a plain key account today
  for:
  - what
- id: owner
  call: '0x05644789a1162a7ca2e9e3e96e1af38270c25150'
  fn: owner()(address)
  is: '0x9c1a90271f8f03392b5937cab7026be5a37b9dc7'
  says: the owner who can call setOperator
  for:
  - action
  - justification
- id: ownernonce
  nonce: '0x9c1a90271f8f03392b5937cab7026be5a37b9dc7'
  min: 67
  says: the owner key has sent transactions
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05644789-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The proxy runs implementation 0x37b9...4c27 (unverified, decompiled). isValidSignature(bytes32,bytes)
    (0x1626ba7e) needs a 65-byte signature, recovers it with ECDSA and returns the magic value when isOperator(recovered)
    is true, else 0xffffffff. setOperator(address,bool) (0x558a7297) is owner-only and writes the operator mapping.
    The owner 0x9c1a...9dc7 is an EOA with nonce 67. 0x199e...b6b1, which is also the proxy admin, is an operator
    and an EOA. INFORMATIONAL PQ-17 (was LOW); a candidate on bytecode evidence, as the author found and the refuter
    agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: the operator is set and is a plain EOA, the owner is a live EOA, and node calls show that isValidSignature runs OpenZeppelin ECDSA and that setOperator is owner-only. A PQ-17 migration notice is INFORMATIONAL, and the action to rotate with setOperator is right."
  claims: "690d418c8b441c45714758248252080dbb3275cb84bf9c981823dc1a3ece5a5e"
related: []
---

## What happens

This contract answers ERC-1271 signature checks by recovering an ECDSA signature and accepting it when the signer is a stored operator. An operator whose account takes real code no longer signs for it; an EIP-7702 delegation keeps working.

## Evidence

- [Bytecode](https://etherscan.io/address/0x37b97260449c8b1ae104fa647f3c675125024c27#code) has isValidSignature and an owner-only setOperator; one operator is set at the block.

## Reviewer notes

### Mechanism

The proxy runs implementation 0x37b9...4c27 (unverified, decompiled). isValidSignature(bytes32,bytes) (0x1626ba7e) needs a 65-byte signature, recovers it with ECDSA and returns the magic value when isOperator(recovered) is true, else 0xffffffff. setOperator(address,bool) (0x558a7297) is owner-only and writes the operator mapping. The owner 0x9c1a...9dc7 is an EOA with nonce 67. 0x199e...b6b1, which is also the proxy admin, is an operator and an EOA.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 fallback for operators with code: the decompiled isValidSignature only compares the recovered address with the operator mapping.
- Ruled out: a fixed gas for the recovery: the scanner found no constant gas for it.

### Questions

- setOperator emits no event, so the full operator set and who relies on this contract's signatures cannot be listed from logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
