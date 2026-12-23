---
id: contract-081b7c54-snark-verifier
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
  address: '0x081b7c54443fc0272cfe483ca6c865a422292251'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/ab3a1d6648e55f1068b87b5f6306be680f6004f04b0a0556143e5263969cd291.sol
  proxy_of: null
  copies: 1
  family: null
  upgradeable: null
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
  note: "tools/verify_card.py, another model, from --prepare: The collect path verifies a Groth16 proof over BN254; the takeback and reopen checks show the deployer clears the cancellation and funding restores the approval path to the fixed-signer check."
  claims: "a7fb98ddb81d570641fe8f939680e088bd7cc73fa2acba20afaae975ae5cc70e"
related: []
checks:
- id: owner
  call: '0x081b7c54443fc0272cfe483ca6c865a422292251'
  data: '0x366e28a8'
  is: '0x0000000000000000000000000f5a5994774544504d2dba88870a20d8cd37d21d'
  says: the contract names the deployer 0x0f5a5994774544504d2dba88870a20d8cd37d21d as its owner
  for:
  - what
  - whose
  - justification
  - action
  - notes
- id: token
  call: '0x081b7c54443fc0272cfe483ca6c865a422292251'
  data: '0x672852cd'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the contract pays in USDC
  for:
  - what
  - notes
- id: pairing
  bytecode: '0x081b7c54443fc0272cfe483ca6c865a422292251'
  has: 6020816103008160085afa
  says: the code calls the BN254 pairing precompile on four pairs of points
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cancelled
  tx: '0x75a55e3cbf2321714410b4c5042cec3957a98d219ad729b0817dbd3208f14194'
  to: '0x081b7c54443fc0272cfe483ca6c865a422292251'
  ok: true
  says: the deployer took the money back before anyone collected
  for:
  - evidence-2
  - notes
- id: empty
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x081b7c54443fc0272cfe483ca6c865a422292251'
  is: '0'
  says: the contract holds no USDC
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: refund
  call: '0x081b7c54443fc0272cfe483ca6c865a422292251'
  data: '0xfb8699730000000000000000000000000000000000000000000000000000000002faf080'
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
  call: '0x081b7c54443fc0272cfe483ca6c865a422292251'
  data: '0xfb8699730000000000000000000000000000000000000000000000000000000002faf080'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: collect
  call: '0x081b7c54443fc0272cfe483ca6c865a422292251'
  data: '0x0ab8a0bd00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: a caller that is not the stored payee is refused
  for:
  - what
  - notes
- id: takeback
  call: '0x081b7c54443fc0272cfe483ca6c865a422292251'
  data: '0x6f8231d0'
  is: 0x
  from: '0x0f5a5994774544504d2dba88870a20d8cd37d21d'
  says: the deployer takes back its cancellation by a direct call
  for:
  - what
  - notes
- id: cancel-state
  call: '0x081b7c54443fc0272cfe483ca6c865a422292251'
  data: '0xa4acf58e00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x24793289'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x081b7c54443fc0272cfe483ca6c865a422292251':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000000000000000000000000000000000000001e8480'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000001010000000000'
  says: funded but with the cancellation still standing, the payee's call stops at the cancellation
  for:
  - what
  - notes
- id: reopen
  call: '0x081b7c54443fc0272cfe483ca6c865a422292251'
  data: '0xa4acf58e00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x081b7c54443fc0272cfe483ca6c865a422292251':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000000000000000000000000000000000000001e8480'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000001000000000000'
  says: once the deployer has taken back its cancellation and funded it, the payee's call passes NotFunded() and reaches the signature check
  for:
  - what
  - justification
  - notes
---

## What happens

This unverified escrow pays USDC to one approved payee, the last part against a zero-knowledge proof about a recent block. The proof system rests on the BN254 curve; whoever breaks its setup can make a false proof. The escrow is spent, but its deployer can fund it again.

## Evidence

- The [decompiled escrow](code/ab3a1d6648e55f1068b87b5f6306be680f6004f04b0a0556143e5263969cd291.sol) checks a Groth16 proof with the BN254 pairing precompile before it pays.
- [The deployer](https://etherscan.io/tx/0x75a55e3cbf2321714410b4c5042cec3957a98d219ad729b0817dbd3208f14194) took the money back before a payee collected it.
- The [contract](https://etherscan.io/address/0x081b7c54443fc0272cfe483ca6c865a422292251) holds no USDC. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The design of 0x0c79f913e05fa33bd090e342fac8032ef90722fc, with its own keys, constants and shuffled selectors. The deployer funds it (0xfb869973); no flag marks it as completed, and the function wants only that it is not funded now. The deployer had also cancelled; it takes that back with 0x6f8231d0. 0x0ab8a0bd (11 words) answers only the stored payee and verifies a compressed Groth16 proof over BN254 before it pays the rest. The verification key is fixed in the code. To be stored, the caller also needs the approval of the fixed key 0x8fb30170c15542eafbd457f093207b8f43ce80f4, which is another card. A new deployment fixes it: MEDIUM, as for the parent.

### Checks

- eth_getCode at block 26,680,000: 15,353 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Etherscan for 0x081b7c54443fc0272cfe483ca6c865a422292251: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- On a local fork at block 26,680,000 and with a state-override call: funded again by its deployer, with the cancellation taken back, the payee's first call reaches the signature check again, and with it the way to the proof.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: the lead on #4657: a spent escrow that can be funded again mirrors both cards of 0x0c79f913.
