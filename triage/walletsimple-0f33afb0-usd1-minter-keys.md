---
id: walletsimple-0f33afb0-usd1-minter-keys
format: 2
title: Two forgeable wallet keys can mint USD1 without limit
status: candidate
severity: LOW
justification: Two forged keys mint USD1 without limit; one call by USD1's admin Safe takes the wallet's minter role away.
category: quantum-exposure
pattern: PQ-12
study: null
as_of: 2026-12-30
block: 26740000
contract:
  address: '0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c'
  name: WalletSimple
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c#code
  proxy_of: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  copies: 4415
  family: '0xc3155d0082ab3efe91a75f7d99b0163c09ca274501ebb62b48bddd7af0e844bd'
  upgradeable: 'no'
  admin: null
value:
  usd: 16
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Have USD1's admin Safe revoke this wallet's minter role, and give it to a wallet that checks post-quantum signatures.
evidence_level: executed
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
related:
- walletsimple-0f33afb0-walletsimple-ecdsa-signers
checks:
- id: c1
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 546
  has: return ecrecover(operationHash, v, r, s);
  says: recoverAddressFromSignature returns the ecrecover result as the co-signer.
  for:
  - what
  - evidence-1
  - justification
- id: two-keys
  call: '0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c'
  data: '0x39125215000000000000000000000000ee9b1a09aedaced9dcda74964ea447feb93861c2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000087e0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000004440c10f1900000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000033b2e3c9fd0803ce8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041da79c4b25d8cd1d3471391a56ac6bada1bbdbcec0072e6252c1db6afba3f3fe411340891e14acfd6aed3fed9fcfee56ec655bf5270ca57431581ab743be301b51c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xb7c99bd3c89006641e68cae836b91f33ab78cc20'
  override:
    '0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c':
      stateDiff:
        '0x7330cec92505def840b90e3ecb9696d189ffc7742add8eabb9ecfa4b4bd592df': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x470c3343b6efcf22f8dd6b637ad3b4b0085b5488665f6c87a3f54e6c630aa874': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x8c6c6d777808d644ac9563e34fa9308e7fa38ed820dc5e4cff5f2bd2b17e1218': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0xaa56d830171a2f276c8bfc420a6e136f0fbe11d3a94a574b68c399280ef1204d': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: with two test keys set as signers, the wallet mints 1 billion USD1
  for:
  - what
  - evidence-2
  - justification
- id: one-key
  call: '0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c'
  data: '0x39125215000000000000000000000000ee9b1a09aedaced9dcda74964ea447feb93861c2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000087e0000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000004440c10f1900000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000033b2e3c9fd0803ce8000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041da79c4b25d8cd1d3471391a56ac6bada1bbdbcec0072e6252c1db6afba3f3fe411340891e14acfd6aed3fed9fcfee56ec655bf5270ca57431581ab743be301b51c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xb7c99bd3c89006641e68cae836b91f33ab78cc20'
  override:
    '0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c':
      stateDiff:
        '0x7330cec92505def840b90e3ecb9696d189ffc7742add8eabb9ecfa4b4bd592df': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x470c3343b6efcf22f8dd6b637ad3b4b0085b5488665f6c87a3f54e6c630aa874': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x08c379a00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000e496e76616c6964207369676e6572000000000000000000000000000000000000'
  says: with one test key set as a signer, the same call is refused
  for:
  - evidence-2
  - notes
- id: minter-role
  call: '0xee9b1a09aedaced9dcda74964ea447feb93861c2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c'
  is: true
  says: the wallet holds the minter role on USD1's governor
  for:
  - what
  - evidence-3
  - justification
- id: admin
  call: '0xee9b1a09aedaced9dcda74964ea447feb93861c2'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0d190b74308669e8f4fe7dbce3466169b285289d'
  is: true
  says: USD1's admin is the Safe 0x0d190b74
  for:
  - evidence-3
  - justification
  - action
- id: revoke
  call: '0xee9b1a09aedaced9dcda74964ea447feb93861c2'
  data: '0xd547741f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000000f33afb00334ea05f6f0e64fc919920ecd4bd16c'
  from: '0x0d190b74308669e8f4fe7dbce3466169b285289d'
  is: 0x
  says: that Safe can revoke the role
  for:
  - evidence-3
  - justification
  - action
- id: revoke-other
  call: '0xee9b1a09aedaced9dcda74964ea447feb93861c2'
  data: '0xd547741f9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a60000000000000000000000000f33afb00334ea05f6f0e64fc919920ecd4bd16c'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0xe2517d3f00000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000'
  says: another account cannot
  for:
  - notes
- id: supply
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: totalSupply()(uint256)
  is: 565814857064501461053893869
  says: USD1's supply at the block
  for:
  - what
  - notes
- id: safe-owners
  call: '0x0d190b74308669e8f4fe7dbce3466169b285289d'
  fn: getOwners()(address[])
  is:
  - '0xca09699ca19324c42884a5c88805e715f48a24b1'
  - '0x12f9facfa1a3f1658c060795083af4b07a9a2ff7'
  - '0xb9019fd4503c90f524eec0807a80e4c8f3eb38cd'
  - '0x99c9f601100ddc6debf6d24fc1a8cd673cd53a3c'
  - '0x74c6551defb2e44fe888ed23818986d4fce23dea'
  - '0x03e798b42d81d8328041de1e3294545b701550f0'
  says: that Safe has 6 owners
  for:
  - notes
  - justification
- id: safe-threshold
  call: '0x0d190b74308669e8f4fe7dbce3466169b285289d'
  fn: getThreshold()(uint256)
  is: 3
  says: 3 of them must sign
  for:
  - notes
  - justification
- id: safe-owner-ca0969
  code: '0xca09699ca19324c42884a5c88805e715f48a24b1'
  is: empty
  says: this owner is a plain account
  for:
  - notes
- id: safe-owner-12f9fa
  code: '0x12f9facfa1a3f1658c060795083af4b07a9a2ff7'
  is: empty
  says: this owner is a plain account
  for:
  - notes
- id: safe-owner-b9019f
  code: '0xb9019fd4503c90f524eec0807a80e4c8f3eb38cd'
  is: empty
  says: this owner is a plain account
  for:
  - notes
- id: safe-owner-99c9f6
  code: '0x99c9f601100ddc6debf6d24fc1a8cd673cd53a3c'
  is: empty
  says: this owner is a plain account
  for:
  - notes
- id: safe-owner-74c655
  code: '0x74c6551defb2e44fe888ed23818986d4fce23dea'
  is: empty
  says: this owner is a plain account
  for:
  - notes
- id: safe-owner-03e798
  code: '0x03e798b42d81d8328041de1e3294545b701550f0'
  is: empty
  says: this owner is a plain account
  for:
  - notes
reviews:
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: the wallet sends its held value only to the address its signers approve, so its funds are the owners', and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "d530dde082e4957f2cb6b7896909e9c787860870f5ecf828509814d583c5371c"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold: ecrecover at WalletSimple.sol:546, wallet holds USD1 minter role, two-key run mints 1e9 USD1, one key refused; $865M = 865.91M supply x 0.99927 feed; supply 567.95M and mint pass at 26.7M read."
  claims: "dd7f7ccbd2e331cd24a4fe994ef85a6e79fa091fc55eeca921d1bdbdd989adcd"
---

## What happens

This BitGo wallet may mint USD1. It runs any call that two of its three signers approve, one by sending it and one by an ECDSA signature. A quantum attacker who recovers two of those keys can mint USD1 without limit, at the cost of its holders, who own 566 million.

## Evidence

- [recoverAddressFromSignature](https://etherscan.io/address/0xe5dcdc13b628c2df813db1080367e929c1507ca0#code) returns the second signer's address, recovered with ecrecover.
- In a simulation, two test keys set as signers mint 1 billion USD1 through [the wallet](https://etherscan.io/address/0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c); with one key the call is refused.
- [USD1's governor](https://etherscan.io/address/0xee9b1a09aedaced9dcda74964ea447feb93861c2) lists the wallet as a minter; its [admin Safe](https://etherscan.io/address/0x0d190b74308669e8f4fe7dbce3466169b285289d) can take that role away in one call.

## Reviewer notes

### Mechanism

The wallet is a minimal proxy of BitGo's WalletSimple. sendMultiSig wants a signer as sender and recovers the second signer from an ECDSA signature. The wallet calls USD1's governor, which mints for any holder of its minter role.

### Checks

- The simulation sets two test keys as signers with an override and signs the real operation hash; the wallet and USD1 run their own code.
- Who can fix it: the governor's admin is a Safe, 3 of 6 owners, all plain accounts. Its revoke call runs at the block; another account's is refused.
- Rated LOW: one known operator changes a setting (the census, #6612, 2026-12-30). The wallet's own signers can never change; its own money has a card of its own, rated by that.
- Value: what the wallet holds, $16. What can be minted has no limit; the supply at the block is 565,814,857 USD1.
- A retired CCIP pool, 0xf9e47d37, also holds a minter role there. It is another contract.

### History

- 2026-12-26: first described on the wallet's own card.
- 2026-12-30: split off as a card of its own and run again at block 26,740,000 (the census, #6612).

### Questions

- Whose are the $16 that the wallet holds?
