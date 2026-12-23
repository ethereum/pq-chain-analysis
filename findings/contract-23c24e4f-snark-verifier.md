---
id: contract-23c24e4f-snark-verifier
format: 2
title: Escrow pays its last instalment against a proof a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: 'If it is funded again, a false proof releases the rest of the payment: the deployer''s own money. Spent today.'
category: classical-exposure
pattern: PQ-7
study: null
as_of: 2026-12-21
block: 26680000
contract:
  address: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/308e8d9cdcb76de0168f7ef6d0dd324c941beb1cfc5afbc8cec2f2c39b2e2f83.sol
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
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a0c3-05c8-7633-8027-2d6a215b3151, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The collect path verifies a Groth16 proof over BN254 before paying USDT; the reopen check shows the deployer's funding restores the payee's approval path to the fixed-signer check."
  claims: "6c0c7478272c5ef43381e7a6b70e04629ebbd2b0c5065c4dc919bba6bf2a5ed1"
related: []
checks:
- id: owner
  call: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  data: '0x5cd893e4'
  is: '0x000000000000000000000000934c3dc3f8ac62bd1964addcb1d8857d20d8ee0e'
  says: the contract names the deployer 0x934c3dc3f8ac62bd1964addcb1d8857d20d8ee0e as its owner
  for:
  - what
  - whose
  - justification
  - action
  - notes
- id: token
  call: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  data: '0xf6e952bb'
  is: '0x000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7'
  says: the contract pays in USDT
  for:
  - what
  - notes
- id: pairing
  bytecode: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  has: 6020816103008160085afa
  says: the code calls the BN254 pairing precompile on four pairs of points
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: collected
  tx: '0xa954dfbfc19e3539cab1d4ef94f86a7a0cc68ffbedda66fafc2068ed434fc249'
  to: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  ok: true
  says: a payee collected the rest with a proof
  for:
  - what
  - evidence-2
  - notes
- id: empty
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  is: '0'
  says: the contract holds no USDT
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: refund
  call: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  data: '0x38ae0bd90000000000000000000000000000000000000000000000000000000002faf080'
  reverts: true
  from: '0x934c3dc3f8ac62bd1964addcb1d8857d20d8ee0e'
  says: funding it again as its deployer stops at the USDT transfer, which gives no reason; with an allowance it passed on a local fork
  for:
  - what
  - evidence-3
  - justification
  - whose
  - action
  - notes
- id: refund-other
  call: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  data: '0x38ae0bd90000000000000000000000000000000000000000000000000000000002faf080'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: collect
  call: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  data: '0xca72410600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: a caller that is not the stored payee is refused
  for:
  - what
  - notes
- id: reopen
  call: '0x23c24e4ff53079dece4f7efe792c065e2600f258'
  data: '0x8055a71c000000000000000000000000000000000000000000000000000000000005cd5c00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cca15c9e90ad6725880a9d66521167e59a5c79f4a232d0d34647b50677a7bd8c54b9114f4943b2a36475ebe67b6628bf723679bfad28794fe4dffc7a2de323c01b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x23c24e4ff53079dece4f7efe792c065e2600f258':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x0000000000000000000000000000000000000000000000000000000032116200'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000001000000000001'
  says: with the deployer's funding in place, the payee's call passes NotFunded() and reaches the signature check
  for:
  - what
  - justification
  - notes
---

## What happens

This unverified escrow pays USDT to one approved payee, the last part against a zero-knowledge proof about a recent block. The proof system rests on the BN254 curve; whoever breaks its setup can make a false proof. The escrow is spent, but its deployer can fund it again.

## Evidence

- The [decompiled escrow](code/308e8d9cdcb76de0168f7ef6d0dd324c941beb1cfc5afbc8cec2f2c39b2e2f83.sol) checks a Groth16 proof with the BN254 pairing precompile before it pays.
- [A payee](https://etherscan.io/tx/0xa954dfbfc19e3539cab1d4ef94f86a7a0cc68ffbedda66fafc2068ed434fc249) collected the rest of the payment here with such a proof.
- The [contract](https://etherscan.io/address/0x23c24e4ff53079dece4f7efe792c065e2600f258) holds no USDT. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The design of 0x0c79f913e05fa33bd090e342fac8032ef90722fc, with its own keys, constants and shuffled selectors. The deployer funds it (0x38ae0bd9); no flag marks it as completed, and the function wants only that it is not funded now. 0xca724106 (11 words) answers only the stored payee and verifies a compressed Groth16 proof over BN254 before it pays the rest. The verification key is fixed in the code. To be stored, the caller also needs the approval of the fixed key 0x7bbf0b67ce0943ab90084cc67fe4408175b4b605, which is another card. A new deployment fixes it: MEDIUM, as for the parent.

### Checks

- eth_getCode at block 26,680,000: 13,652 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Etherscan for 0x23c24e4ff53079dece4f7efe792c065e2600f258: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- On a local fork at block 26,680,000 and with a state-override call: funded again by its deployer, the payee's first call reaches the signature check again, and with it the way to the proof.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: the lead on #4657: a spent escrow that can be funded again mirrors both cards of 0x0c79f913.
