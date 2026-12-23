---
id: contract-b07b9f1f-snark-verifier
format: 2
title: Escrow pays its last instalment against a proof a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: 'If it is funded again, a false proof releases the rest of the payment: the deployer''s own money. Spent today.'
category: classical-exposure
pattern: PQ-7
study: ecrecover-caller-census
as_of: 2026-12-21
block: 26680000
contract:
  address: '0xb07b9f1fea7b9c4d9378967ae5f985af6ed3a668'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/e75cb4adb041260811b062f46e0ba7a893128aa25a58571154a3ac2a6c2c252b.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: 'no'
  admin: null
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Do not fund this escrow again; deploy one whose proof check uses a hash-based verifier.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a193-7f9f-7654-bc90-2a628ccb135a, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The escrow pays only the stored payee against a Groth16 proof checked with the BN254 pairing precompile; the deployer alone can fund it again, reopening the proof payout; a new deployment fixes it."
  claims: "66e81fd0d9a33a93c7463de6185e30ffc798a89bf168b70dab23212dca4e4f45"
related: []
checks:
- id: pairing
  bytecode: '0xb07b9f1fea7b9c4d9378967ae5f985af6ed3a668'
  has: 6020816103008160085afa
  says: the code calls the BN254 pairing precompile on four pairs of points
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: collected
  tx: '0x91a4a33c8b6689ce794e2dfe6e95ce196d61e9d3962daf7cfda37c899037cd59'
  to: '0xb07b9f1fea7b9c4d9378967ae5f985af6ed3a668'
  ok: true
  says: a payee collected the rest with a proof
  for:
  - what
  - evidence-2
  - notes
- id: real
  call: '0xb07b9f1fea7b9c4d9378967ae5f985af6ed3a668'
  data: '0x4abb88511c8677af33530fb5756e1a846c49e7e0f91c7034f722077f0aab68987bd1a4c7234450eb45825c8ff1a55e5de294753cf563af10b1a3e6680b5c228a8b8887e416463b3bb8457c3c060a9a84ba6bf4e51f54300a05cfa262cd32899df24070e80e2f9fbb3a0151cf691e310324c040633f01873542f4b2dc84362a83e8449b9b008186fd6811f8ff4bb242ee63505cfa28330754780bb1b500180a1255da0a7f09dd5224e7baaa0693725da2ac0a9d8a0622ce16e6f33e8581b18f4c5ac738702f1dfc952c734dfd8892c5bf40dc9b077b487ca54a4429208be170e140a5498d1f3df0ce1baf6c756bdfbdd54d85108b0298a2061e359af0e75cc4f3504da2f300000000000000000000000000000000e3ac2da5fd8210d88d9c635c7b8824c50000000000000000000000000000000092fd14cf5688e59ffa86f1615477cac50000000000000000000000000000000000000000000000000000000001969897'
  at: 26646699
  is: 0x
  from: '0x978e9aea9717e581473b1f6a9c1d039739a15677'
  says: the same call passes one block earlier
  for:
  - what
  - evidence-2
  - notes
- id: changed
  call: '0xb07b9f1fea7b9c4d9378967ae5f985af6ed3a668'
  data: '0x4abb88511c8677af33530fb5756e1a846c49e7e0f91c7034f722077f0aab68987bd1a4c7234450eb45825c8ff1a55e5de294753cf563af10b1a3e6680b5c228a8b8887e416463b3bb8457c3c060a9a84ba6bf4e51f54300a05cfa262cd32899df24070e80e2f9fbb3a0151cf691e310324c040633f01873542f4b2dc84362a83e8449b9b008186fd6811f8ff4bb202ee63505cfa28330754780bb1b500180a1255da0a7f09dd5224e7baaa0693725da2ac0a9d8a0622ce16e6f33e8581b18f4c5ac738702f1dfc952c734dfd8892c5bf40dc9b077b487ca54a4429208be170e140a5498d1f3df0ce1baf6c756bdfbdd54d85108b0298a2061e359af0e75cc4f3504da2f300000000000000000000000000000000e3ac2da5fd8210d88d9c635c7b8824c50000000000000000000000000000000092fd14cf5688e59ffa86f1615477cac50000000000000000000000000000000000000000000000000000000001969897'
  at: 26646699
  reverts_with: '0x7fcdd1f4'
  from: '0x978e9aea9717e581473b1f6a9c1d039739a15677'
  says: with one digit of the proof changed it is refused
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - notes
- id: collect-other
  call: '0xb07b9f1fea7b9c4d9378967ae5f985af6ed3a668'
  data: '0x4abb88511c8677af33530fb5756e1a846c49e7e0f91c7034f722077f0aab68987bd1a4c7234450eb45825c8ff1a55e5de294753cf563af10b1a3e6680b5c228a8b8887e416463b3bb8457c3c060a9a84ba6bf4e51f54300a05cfa262cd32899df24070e80e2f9fbb3a0151cf691e310324c040633f01873542f4b2dc84362a83e8449b9b008186fd6811f8ff4bb242ee63505cfa28330754780bb1b500180a1255da0a7f09dd5224e7baaa0693725da2ac0a9d8a0622ce16e6f33e8581b18f4c5ac738702f1dfc952c734dfd8892c5bf40dc9b077b487ca54a4429208be170e140a5498d1f3df0ce1baf6c756bdfbdd54d85108b0298a2061e359af0e75cc4f3504da2f300000000000000000000000000000000e3ac2da5fd8210d88d9c635c7b8824c50000000000000000000000000000000092fd14cf5688e59ffa86f1615477cac50000000000000000000000000000000000000000000000000000000001969897'
  at: 26646699
  reverts_with: '0xded7c80c'
  from: '0x1111111111111111111111111111111111111111'
  says: a caller that is not the stored payee is refused
  for:
  - what
  - notes
- id: owner
  call: '0xb07b9f1fea7b9c4d9378967ae5f985af6ed3a668'
  data: '0x52035384'
  is: '0x000000000000000000000000c31de48c79d9a00bb9f93100f1db9c9db6c1e37f'
  says: the contract names the deployer 0xc31de48c79d9a00bb9f93100f1db9c9db6c1e37f as its owner
  for:
  - what
  - whose
  - justification
  - action
  - notes
- id: empty
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb07b9f1fea7b9c4d9378967ae5f985af6ed3a668'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: refund
  call: '0xb07b9f1fea7b9c4d9378967ae5f985af6ed3a668'
  data: '0x6da51d2a000000000000000000000000000000000000000000000000000118fab6da203d'
  reverts_with: '0x201c04ab'
  from: '0xc31de48c79d9a00bb9f93100f1db9c9db6c1e37f'
  says: funding it again as the deployer passes the caller, state and minimum checks and stops only at the ETH that must come with the
    call
  for:
  - what
  - evidence-3
  - justification
  - whose
  - action
  - notes
- id: refund-other
  call: '0xb07b9f1fea7b9c4d9378967ae5f985af6ed3a668'
  data: '0x6da51d2a000000000000000000000000000000000000000000000000000118fab6da203d'
  reverts_with: '0x618bbdd5'
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: reopen
  call: '0xb07b9f1fea7b9c4d9378967ae5f985af6ed3a668'
  data: '0xf829ac5800000000000000000000000000000000000000000000000000003c30b592ce4600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041c11edf37a3a60fa3477c3c9851dd6e185c721861c70a829c08fc7ccad60bb622540ab3f27414d84c9bcd2df6758ec30fcafe3e97f9b4d9bd17773a7631c03d281c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xb07b9f1fea7b9c4d9378967ae5f985af6ed3a668':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000000000000000000000000000000000000454408a7b1757'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x000000000000000000000000000000000000000000000000001bfcffcf8a6000'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000000000000000000000000000000454408a7b1757'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000001000000000001'
  says: with the deployer's funding in place, the payee's call reaches the signature check
  for:
  - what
  - justification
  - notes
---

## What happens

This unverified escrow pays ETH to one approved payee, the last part against a zero-knowledge proof about a recent block. The proof system rests on the BN254 curve; whoever breaks its setup can make a false proof. The escrow is spent, but its deployer can fund it again.

## Evidence

- The [decompiled escrow](code/e75cb4adb041260811b062f46e0ba7a893128aa25a58571154a3ac2a6c2c252b.sol) checks a Groth16 proof with the BN254 pairing precompile before it pays.
- [A payee](https://etherscan.io/tx/0x91a4a33c8b6689ce794e2dfe6e95ce196d61e9d3962daf7cfda37c899037cd59) collected the rest of the payment here with such a proof. With one digit of the proof changed, the same call is refused.
- The [contract](https://etherscan.io/address/0xb07b9f1fea7b9c4d9378967ae5f985af6ed3a668) holds no ETH. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The ETH form of 0x0c79f913e05fa33bd090e342fac8032ef90722fc's design, with its own signer, constants and shuffled selectors. The deployer 0xc31de48c79d9a00bb9f93100f1db9c9db6c1e37f funds it with 0x6da51d2a: an amount of at least 308,940,065,349,693 wei plus a fixed 0.007878 ETH, sent with the call. The function wants only that the escrow is not funded now, sets the funded byte of slot 6 and clears the byte that marks it as settled. 0x4abb8851 (11 words) answers only the stored payee and verifies a compressed Groth16 proof over BN254 before it pays the rest. The verification key is fixed in the code. To be stored, the caller also needs the approval of the fixed key 0x339b77f0a9af5a66f295ae6e5aa0df147cf52cec, which is another card. A new deployment fixes it: MEDIUM, as for the parent.

### Checks

- eth_getCode at block 26,680,000: 13,627 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Routescan for 0xb07b9f1fea7b9c4d9378967ae5f985af6ed3a668: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- Funding was run as a call from the deployer with the amount and the fixed 0.007878 ETH, its balance raised: it passes. One wei below the minimum is refused.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-23: the lead on #4657: a spent escrow that can be funded again mirrors both cards of 0x0c79f913. First read as closed, because only token funding had been tried.
