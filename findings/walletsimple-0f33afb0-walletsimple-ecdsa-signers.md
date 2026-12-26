---
id: walletsimple-0f33afb0-walletsimple-ecdsa-signers
format: 2
title: Two forgeable BitGo wallet keys can mint USD1 without limit
status: confirmed
severity: HIGH
justification: Two forged keys mint USD1; the wallet's signers can't change, but USD1's admin Safe can revoke its minter role.
category: quantum-exposure
pattern: PQ-12
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c'
  name: WalletSimple
  project: bitgo
  code: verified
  code_url: https://etherscan.io/address/0xe5dcdc13b628c2df813db1080367e929c1507ca0#code
  proxy_of: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  copies: 1
  upgradeable: 'no'
value:
  usd: 19
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: funds-loss
action: Have USD1's admin Safe revoke this wallet's minter role, and move the wallet's own funds to a post-quantum wallet.
evidence_level: executed
checks:
- id: c1
  source: '0xe5dcdc13b628c2df813db1080367e929c1507ca0'
  file: contracts/WalletSimple.sol
  line: 546
  has: return ecrecover(operationHash, v, r, s);
  says: recoverAddressFromSignature returns the ecrecover result as the co-signer.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: code
  code: '0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c'
  is: contract
  bytes: 45
  says: The address holds contract code (a proxy clone).
  for:
  - evidence-2
  - justification
  - what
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
  - whose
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
  is: 865913758966815880028369966
  says: USD1's supply at the block, the value named
  for:
  - whose
  - notes
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review23 (finding review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: HIGH
- study: eip-8151-impact
  who: Claude (source read, one real transaction replayed four ways; not reviewed by a person)
  date: 2026-11-19
  by: ai-assisted
  verdict: confirmed
  rating: ''
  pattern: PQ-12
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
related: []
---

## What happens

This BitGo wallet may mint USD1. It runs any call that two of its signers approve, one by sending the transaction and one by an ECDSA signature. A quantum attacker who derives two of those keys can mint USD1 without limit, at the cost of its holders, and take what the wallet holds.

## Evidence

- [recoverAddressFromSignature](https://etherscan.io/address/0xe5dcdc13b628c2df813db1080367e929c1507ca0#code) returns the signer address recovered with ecrecover.
- In a simulation, two test keys set as signers mint 1 billion USD1 through [the wallet](https://etherscan.io/address/0x0f33afb00334ea05f6f0e64fc919920ecd4bd16c); one key is refused.
- [USD1's governor](https://etherscan.io/address/0xee9b1a09aedaced9dcda74964ea447feb93861c2) lists the wallet as a minter; its [admin Safe](https://etherscan.io/address/0x0d190b74308669e8f4fe7dbce3466169b285289d) can revoke that in one call.

## Reviewer notes

### Mechanism

The address is a minimal proxy clone running WalletSimple at 0xe5dcdc13. In that code, the multisig send functions require msg.sender to be a signer. They then call verifyMultiSig. verifyMultiSig derives the other signer with recoverAddressFromSignature (lines 513-547). That function unpacks r, s and v, rejects high-s values, and returns ecrecover(operationHash, v, r, s) at line 546. The result must be a signer that differs from msg.sender. Signers are set once by init and cannot be changed. An attacker who recovers two signer private keys can send from one key and sign with the other. The wallet holds MINTER_ROLE on USD1's governor 0xee9b1a09aedaced9dcda74964ea447feb93861c2, whose mint(address,uint256) then mints with no cap that stopped 1 billion.

### Checks

- Header facts: this address alone, at block 26,438,999.
- The two-key run marks two test keys as signers (mapping slots 0 and 1) and signs the operation hash at sequence number 2174.
- Value: what the wallet holds, $19. At stake through the minter role is every holder's USD1: a supply of 865,913,759 at the block, about $865 million, and 567,948,529 at block 26,700,000, where the same mint also passes.
- The mint path alone is a role one Safe (3 of 6) can revoke, which would rate LOW; the wallet's own signers cannot be changed. HIGH is kept for the wallet's own funds.
- A retired CCIP pool, 0xf9e47d37, holds a mint role on the same governor; it is another contract and code, with its own entry.
- Ruled out: Not upgradeable; no admin read
- Ruled out: Safe mode does not protect against an attacker holding a signer key

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to users and backed by the source line that sends the wallet's value to the signed recipient (task #2225).
- 2026-12-26: USD1's minter role and its removal added, both run at the block; rating and value unchanged.
