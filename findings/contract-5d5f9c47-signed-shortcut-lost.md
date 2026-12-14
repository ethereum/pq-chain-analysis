---
id: contract-5d5f9c47-signed-shortcut-lost
format: 2
title: Permit signatures stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signature route is lost; approve still works from the holder, and the total supply is 0.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d5f9c472e41e42200396333ded993d7785e6961'
  code: bytecode
  code_url: https://etherscan.io/address/0x5d5f9c472e41e42200396333ded993d7785e6961#code
  proxy_of: '0x927036261b86b5663a90ea0cc9059e9c6299064d'
  copies: 2
  family: 87ed93b70397863d1d2d1c1ab860ea19
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Approve spenders by calling approve yourself, not by permit, before your account takes real code.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x5d5f9c472e41e42200396333ded993d7785e6961'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x0000000000000000000000000000000000000002'
  - 1000
  - 18446744073709551615
  - 27
  - '0xd0a1abd3224b4675916b278966800dd9dd6e620680fd2d9840664aa6b550de8b'
  - '0x744fa7452ed8cef33b7cd6bed5134f3ca5ef8860ebeb2e0164c425e54a1cab1b'
  is: ''
  says: permit runs and succeeds for a valid signature of a throwaway key's account
  for:
  - evidence-2
  - justification
  - what
- id: permit-bad
  call: '0x5d5f9c472e41e42200396333ded993d7785e6961'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  - '0x0000000000000000000000000000000000000002'
  - 1001
  - 18446744073709551615
  - 27
  - '0xd0a1abd3224b4675916b278966800dd9dd6e620680fd2d9840664aa6b550de8b'
  - '0x744fa7452ed8cef33b7cd6bed5134f3ca5ef8860ebeb2e0164c425e54a1cab1b'
  reverts: true
  says: the same signature over a different value is refused
  for:
  - evidence-2
  - what
- id: permit-stub
  call: '0x5d5f9c472e41e42200396333ded993d7785e6961'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x00000000000000000000000000000000000000a1'
  - '0x0000000000000000000000000000000000000002'
  - 1000
  - 18446744073709551615
  - 28
  - '0xc93601fb4297da137e03bac4233f3af20444ea6ea68373b07d92cac04d09d56d'
  - '0x675c320814f80071b354523705b988d81d136046c9e0104201866a4c3f526365'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: '0x4b800e46000000000000000000000000267228fc1e0cdd70e5907fdd47451f0bdaa6186c00000000000000000000000000000000000000000000000000000000000000a1'
  says: an owner with code that answers the ERC-1271 magic value is refused for another key's signature; the key
    is named
  for:
  - action
  - justification
  - what
- id: stub-ok
  call: '0x00000000000000000000000000000000000000a1'
  data: '0x1626ba7e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x00000000000000000000000000000000000000a1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  is: '0x1626ba7e00000000000000000000000000000000000000000000000000000000'
  says: the stub with code answers the ERC-1271 magic value
  for:
  - what
- id: no1271
  bytecode: '0x927036261b86b5663a90ea0cc9059e9c6299064d'
  has: 1626ba7e
  absent: true
  says: the code behind the proxy has no ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: no1271-sel
  selector: '0x927036261b86b5663a90ea0cc9059e9c6299064d'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: isValidSignature(bytes32,bytes) is absent from the code behind the proxy
  for:
  - evidence-1
- id: approve
  call: '0x5d5f9c472e41e42200396333ded993d7785e6961'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000002'
  - 1000
  from: '0x267228fC1E0CdD70e5907fDd47451F0bdAa6186C'
  is: true
  says: approve works from the key's account
  for:
  - action
  - evidence-3
  - justification
  - what
- id: supply
  call: '0x5d5f9c472e41e42200396333ded993d7785e6961'
  fn: totalSupply()(uint256)
  is: 0
  says: the total supply is 0
  for:
  - justification
  - what
- id: paused
  call: '0x5d5f9c472e41e42200396333ded993d7785e6961'
  fn: paused()(bool)
  is: false
  says: paused() returns false
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5d5f9c47, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19, INFORMATIONAL (was LOW): Permit signatures stop working for holders whose accounts take
    real code. Permit/signed path recovers with ECDSA only (no ERC-1271 branch: a stub owner answering the magic
    value is refused; the holder''s direct call still works); path state as the card states it from the guards read:
    Dormant now: the total supply is 0 and paused() is false. Evidence: bytecode evidence (unverified code), a candidate.
    No reader corrections; the refuter agreed.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-stub reverts for a code owner answering the 1271 magic value, no1271 shows the selector absent, approve works from the key, supply 0 and paused false state it is dormant"
  claims: "c66fb1391568d878f0471bb8ea9a5256990429b827e56c4d70dcdb67fbb9b356"
related: []
---

## What happens

Permit accepts only a signature that recovers to the owner; it never asks an ERC-1271 owner contract. A holder whose account takes real code loses permit but can still call approve. Dormant now: the total supply is 0 and paused() is false.

## Evidence

- [The code](https://etherscan.io/address/0x927036261b86b5663a90ea0cc9059e9c6299064d#code) holds no ERC-1271 isValidSignature selector.
- [A permit](https://etherscan.io/address/0x5d5f9c472e41e42200396333ded993d7785e6961#readProxyContract) signed by a throwaway key passes; changing the value refuses it.
- [Approve](https://etherscan.io/address/0x5d5f9c472e41e42200396333ded993d7785e6961#readProxyContract) works from that key's account.

## Reviewer notes

### Mechanism

permit-ok and permit-bad: the permit passes for the key's signature and is refused when the signed value changes, naming the recovered address. permit-stub: an owner that answers the ERC-1271 magic value (stub-ok) is still refused when another key signed. no1271, no1271-sel: the selector is absent. approve: the direct call works.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 branch for owners with code: permit-stub, no1271, no1271-sel.
- Ruled out: A missing direct path: approve works from the key's account.
- Ruled out: A running path with holders: supply shows 0.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
