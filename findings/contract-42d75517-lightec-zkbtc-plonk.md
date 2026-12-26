---
id: contract-42d75517-lightec-zkbtc-plonk
format: 2
title: Lightec zkBTC deposit verifier accepts PLONK proofs a quantum attacker can forge
status: candidate
severity: MEDIUM
justification: 'A forged proof mints unbacked zkBTC; the deployer can switch only once a post-quantum verifier is built.'
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42d75517041801406dc5374f849bd766945b4d15'
  code: bytecode
  code_url: https://etherscan.io/address/0x42d75517041801406dc5374f849bd766945b4d15#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Deploy a BtcTxVerifier with a hash-based proof system and have the deployer key call updateBtcTxVerifier
  on the bridge.
evidence_level: bytecode
checks:
- id: tv3-dep
  call: '0x1f0f891fb88287091dfc6225038336207374ec79'
  fn: depositVerifier()(address)
  is: '0x42d75517041801406dc5374f849bd766945b4d15'
  says: current BtcTxVerifier uses this verifier
  for:
  - evidence-2
  - what
- id: br3-tv
  call: '0xf90966fd006a5b18cb0e3a0568226010ced426fd'
  fn: txVerifier()(address)
  is: '0x1f0f891fb88287091dfc6225038336207374ec79'
  says: bridge 0xf90966fd uses BtcTxVerifier 0x1f0f891f
  for:
  - evidence-2
  - what
- id: tok-admin
  call: '0x199cc8f0ac008bdc8cf0b1ccd5187f84e168c4d2'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x7be6f1ecac63c8562da8ff769347c45fc4590bfb'
  says: zkBTC's admin is 0x7be6f1ec
  for:
  - what
- id: tok-admin-n
  call: '0x199cc8f0ac008bdc8cf0b1ccd5187f84e168c4d2'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the only one
  for:
  - what
- id: mint-7be6
  call: '0x199cc8f0ac008bdc8cf0b1ccd5187f84e168c4d2'
  from: '0x7be6f1ecac63c8562da8ff769347c45fc4590bfb'
  is: 0x
  says: 0x7be6f1ec can mint
  data: '0x40c10f1900000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000001'
  for:
  - what
  - whose
- id: mint-br2
  call: '0x199cc8f0ac008bdc8cf0b1ccd5187f84e168c4d2'
  fn: mint(address,uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  - 1
  from: '0x168fee136f59103fa21693d335b9bcee884f0df9'
  reverts: true
  says: the old bridge cannot
  for:
  - notes
- id: hub-admin
  call: '0x7be6f1ecac63c8562da8ff769347c45fc4590bfb'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xf90966fd006a5b18cb0e3a0568226010ced426fd'
  says: 0x7be6f1ec is administered by bridge 0xf90966fd
  for:
  - what
- id: r2-member
  call: '0xf90966fd006a5b18cb0e3a0568226010ced426fd'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  - 0
  is: '0x23761b22d3677d374713069340b30aa9e3861c32'
  says: role 2 holder
  for:
  - action
  - justification
- id: r2-n
  call: '0xf90966fd006a5b18cb0e3a0568226010ced426fd'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000002'
  is: 1
  says: the only one
  for:
  - justification
- id: upd-dep
  call: '0xf90966fd006a5b18cb0e3a0568226010ced426fd'
  from: '0x23761b22d3677d374713069340b30aa9e3861c32'
  is: 0x
  says: the role-2 holder can repoint the bridge
  data: '0x2d2b65320000000000000000000000001111111111111111111111111111111111111111'
  for:
  - action
  - justification
- id: upd-a52
  call: '0xf90966fd006a5b18cb0e3a0568226010ced426fd'
  fn: updateBtcTxVerifier(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x52d6e268e4a6ea3cc76da23b2a32bf0e96c3be77'
  reverts_with: '0xe2517d3f00000000000000000000000052d6e268e4a6ea3cc76da23b2a32bf0e96c3be770000000000000000000000000000000000000000000000000000000000000002'
  says: the admin needs role 2 first
  for:
  - notes
- id: dep-code
  code: '0x23761b22d3677d374713069340b30aa9e3861c32'
  is: empty
  says: role-2 holder is an EOA
  for:
  - justification
- id: dep-nonce
  nonce: '0x23761b22d3677d374713069340b30aa9e3861c32'
  is: 112
  says: the key has sent transactions
  for:
  - action
  - justification
- id: tv3-admin-n
  call: '0x1f0f891fb88287091dfc6225038336207374ec79'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0
  says: BtcTxVerifier 0x1f0f891f has no admin
  for:
  - notes
- id: supply
  call: '0x199cc8f0ac008bdc8cf0b1ccd5187f84e168c4d2'
  fn: totalSupply()(uint256)
  is: 1231898
  says: 0.01231898 zkBTC
  for:
  - what
  - whose
- id: decimals
  call: '0x199cc8f0ac008bdc8cf0b1ccd5187f84e168c4d2'
  fn: decimals()(uint8)
  is: 8
  says: 8 decimals
  for:
  - what
  - whose
- id: code
  code: '0x42d75517041801406dc5374f849bd766945b4d15'
  is: contract
  bytes: 7045
  says: the address holds 7045 bytes of code
  for:
  - evidence-1
- id: sel
  selector: '0x42d75517041801406dc5374f849bd766945b4d15'
  fn: Verify(bytes,uint256[])
  says: the code exposes the gnark PLONK Verify entry point
  for:
  - evidence-1
  - what
- id: b4
  bytecode: '0x42d75517041801406dc5374f849bd766945b4d15'
  has: 60055afa
  says: the code calls the modexp precompile while checking a proof
  for:
  - evidence-1
  - what
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review10 (bytecode, consumer source and on-chain review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: r-42d75517-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-7): a forged PLONK deposit proof would mint unbacked zkBTC through bridge
    0xf90966fd (supply 0.01231898 zkBTC); the deployer, a live EOA and the only role-2 holder, can point the bridge
    at a new verifier with updateBtcTxVerifier: one known operator changes a setting, LOW. Re-rated MEDIUM to LOW.
    The question was answered by the first refuter from the chain; a second refuter agreed.'
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM follows: the one role-2 EOA can only repoint the bridge to a BtcTxVerifier with a post-quantum proof system, which nobody has built; verifier itself has no admin; supply is 0.01231898 zkBTC."
  claims: "f2f76b80a1e24d33011ad57634fc47ba6d7f2507f3729ecbdfe7c8d3eee00786"
related: []
---

## What happens

This contract checks the PLONK proof behind each Bitcoin deposit that Lightec's zkBTC bridge accepts before minting zkBTC. With the setup trapdoor a quantum computer recovers, an attacker proves a deposit that never happened and mints unbacked zkBTC; supply is 0.01231898 zkBTC.

## Evidence

- [Verify](https://etherscan.io/address/0x42d75517041801406dc5374f849bd766945b4d15#code) is the gnark PLONK proof check; the code calls the modexp precompile.
- [The bridge](https://etherscan.io/address/0xf90966fd006a5b18cb0e3a0568226010ced426fd#code) uses BtcTxVerifier 0x1f0f891f, whose depositVerifier is this contract.

## Reviewer notes

### Mechanism

zkBTCBridge 0xf90966fd uses txVerifier 0x1f0f891f, whose depositVerifier() is this contract. Deposit proofs go to Verify(bytes,uint256[]) here (selector present; the code calls modexp, gnark PLONK over BN254). The bridge administers minter 0x7be6f1ec, the zkBTC token's only DEFAULT_ADMIN, which can mint. A proof made with the recovered setup trapdoor passes and mints unbacked zkBTC (supply 1,231,898 units, 8 decimals). This verifier and BtcTxVerifier 0x1f0f891f have no admin (role count 0). The bridge's updateBtcTxVerifier is callable by the single holder of role 2, the deployer EOA 0x23761b22 (nonce 112); the bridge's DEFAULT_ADMIN EOA is refused without role 2.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Older bridges 0xb86e9a83 and 0x168fee13 also point at BtcTxVerifiers using this contract, but the token refuses mints from 0x168fee13.
- Ruled out: The BTC reserve sits on Bitcoin and is not read here.
- Ruled out: Existing candidate card contract-42d75517-zkbtc-plonk covers this address.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-26: LOW to MEDIUM: a setting that can only name a contract nobody has built yet isn't a fix (the owner's census session, 2026-12-26, #209).
