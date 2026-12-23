---
id: contract-20c10b2b-snark-verifier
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
  address: '0x20c10b2bb0be22b1f5c23277cfac1642f11298dd'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/8ffc2be55b1a4b8b41073b1aa260d8fc12481f800150735c3a87e3aed09142c3.sol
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
  note: "tools/verify_card.py, another model, from --prepare: The collect path verifies a Groth16 proof over BN254 before paying; the reopen check shows the deployer's funding restores the payee's approval path to the fixed-signer check."
  claims: "8500145789440b60562be8d66737ef5a014aa9e285919ebce3b33a4875257065"
related: []
checks:
- id: owner
  call: '0x20c10b2bb0be22b1f5c23277cfac1642f11298dd'
  data: '0x31fc399c'
  is: '0x0000000000000000000000000f5a5994774544504d2dba88870a20d8cd37d21d'
  says: the contract names the deployer 0x0f5a5994774544504d2dba88870a20d8cd37d21d as its owner
  for:
  - what
  - whose
  - justification
  - action
  - notes
- id: token
  call: '0x20c10b2bb0be22b1f5c23277cfac1642f11298dd'
  data: '0xa390524c'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the contract pays in USDC
  for:
  - what
  - notes
- id: pairing
  bytecode: '0x20c10b2bb0be22b1f5c23277cfac1642f11298dd'
  has: 6020816103008160085afa
  says: the code calls the BN254 pairing precompile on four pairs of points
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: collected
  tx: '0xca0e4c36323eeb5dad26d3f45b061ee9ad997f63e2866f0fd3fba47ce045a97f'
  to: '0x20c10b2bb0be22b1f5c23277cfac1642f11298dd'
  ok: true
  says: a payee collected the rest with a proof
  for:
  - what
  - evidence-2
  - notes
- id: empty
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x20c10b2bb0be22b1f5c23277cfac1642f11298dd'
  is: '0'
  says: the contract holds no USDC
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: refund
  call: '0x20c10b2bb0be22b1f5c23277cfac1642f11298dd'
  data: '0xaaa0c0560000000000000000000000000000000000000000000000000000000002faf080'
  reverts_with: allowance
  from: '0x0f5a5994774544504d2dba88870a20d8cd37d21d'
  says: funding it again passes the contract's own checks and stops only at the token's allowance, which the deployer has not given
  for:
  - what
  - evidence-3
  - justification
  - whose
  - action
  - notes
- id: refund-other
  call: '0x20c10b2bb0be22b1f5c23277cfac1642f11298dd'
  data: '0xaaa0c0560000000000000000000000000000000000000000000000000000000002faf080'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: collect
  call: '0x20c10b2bb0be22b1f5c23277cfac1642f11298dd'
  data: '0x2de0e86200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: a caller that is not the stored payee is refused
  for:
  - what
  - notes
- id: reopen
  call: '0x20c10b2bb0be22b1f5c23277cfac1642f11298dd'
  data: '0x835db29500000000000000000000000000000000000000000000000000000000001f552a0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004157a5ff03ef51e78739ebd664d93bd5104d8d7af09b95caf319b6f81f3105de25538619830f6071e505b3e581179b03ecd4541dad9a2469ead364b8c63672d49c1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x20c10b2bb0be22b1f5c23277cfac1642f11298dd':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000000000000000000000000000000000000001e8480'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000001000000000001'
  says: with the deployer's funding in place, the payee's call passes NotFunded() and reaches the signature check
  for:
  - what
  - justification
  - notes
---

## What happens

This unverified escrow pays USDC to one approved payee, the last part against a zero-knowledge proof about a recent block. The proof system rests on the BN254 curve; whoever breaks its setup can make a false proof. The escrow is spent, but its deployer can fund it again.

## Evidence

- The [decompiled escrow](code/8ffc2be55b1a4b8b41073b1aa260d8fc12481f800150735c3a87e3aed09142c3.sol) checks a Groth16 proof with the BN254 pairing precompile before it pays.
- [A payee](https://etherscan.io/tx/0xca0e4c36323eeb5dad26d3f45b061ee9ad997f63e2866f0fd3fba47ce045a97f) collected the rest of the payment here with such a proof.
- The [contract](https://etherscan.io/address/0x20c10b2bb0be22b1f5c23277cfac1642f11298dd) holds no USDC. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The design of 0x0c79f913e05fa33bd090e342fac8032ef90722fc, with its own keys, constants and shuffled selectors. The deployer funds it (0xaaa0c056); no flag marks it as completed, and the function wants only that it is not funded now. 0x2de0e862 (11 words) answers only the stored payee and verifies a compressed Groth16 proof over BN254 before it pays the rest. The verification key is fixed in the code. To be stored, the caller also needs the approval of the fixed key 0x8ac0eaa4207ebe3b0461f9149219d9e9bd509fbf, which is another card. A new deployment fixes it: MEDIUM, as for the parent.

### Checks

- eth_getCode at block 26,680,000: 14,194 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Etherscan for 0x20c10b2bb0be22b1f5c23277cfac1642f11298dd: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- On a local fork at block 26,680,000 and with a state-override call: funded again by its deployer, the payee's first call reaches the signature check again, and with it the way to the proof.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: the lead on #4657: a spent escrow that can be funded again mirrors both cards of 0x0c79f913.
