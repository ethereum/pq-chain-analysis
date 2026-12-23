---
id: contract-ce64c32e-snark-verifier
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
  address: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/35ba539b7777e4f5e3bb7680e1809d60c56d56bb47469786696c929e6d86725a.sol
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
  claims: "d48c5c5ae340d1fbd0d506bd001a8c19557868fee936f4f1c2fabdd9cba9e72e"
related: []
checks:
- id: owner
  call: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  data: '0x217f36d0'
  is: '0x0000000000000000000000003463349140bb9846e737e654bd2fb69f96cd0c45'
  says: the contract names the deployer 0x3463349140bb9846e737e654bd2fb69f96cd0c45 as its owner
  for:
  - what
  - whose
  - justification
  - action
  - notes
- id: token
  call: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  data: '0x8dbf522d'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the contract pays in USDC
  for:
  - what
  - notes
- id: pairing
  bytecode: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  has: 6020816103008160085afa
  says: the code calls the BN254 pairing precompile on four pairs of points
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: collected
  tx: '0x8128a4237dff8d863d073b8b0cb33021529ed28f2d6a98df816f6bbf40b2aeed'
  to: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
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
  - '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  is: '0'
  says: the contract holds no USDC
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: refund
  call: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  data: '0xf7934fd60000000000000000000000000000000000000000000000000000000002faf080'
  reverts_with: allowance
  from: '0x3463349140bb9846e737e654bd2fb69f96cd0c45'
  says: funding it again passes the contract's own checks and stops only at the token's allowance, which the deployer has not given
  for:
  - what
  - evidence-3
  - justification
  - whose
  - action
  - notes
- id: refund-other
  call: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  data: '0xf7934fd60000000000000000000000000000000000000000000000000000000002faf080'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: collect
  call: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  data: '0xd22abcc800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: a caller that is not the stored payee is refused
  for:
  - what
  - notes
- id: reopen
  call: '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab'
  data: '0x616882090000000000000000000000000000000000000000000000000000000000087018000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000414687cb73ef8aef5db44de69c8aaf8a7b8d89fde2d005dfeac41588e796b060cb67efe02b47e9ecf8f17d7c513540c8e44fdb38958ca8aa2ba24c79ba4634df741c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000000000000000000000000000000000000044aa200'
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

- The [decompiled escrow](code/35ba539b7777e4f5e3bb7680e1809d60c56d56bb47469786696c929e6d86725a.sol) checks a Groth16 proof with the BN254 pairing precompile before it pays.
- [A payee](https://etherscan.io/tx/0x8128a4237dff8d863d073b8b0cb33021529ed28f2d6a98df816f6bbf40b2aeed) collected the rest of the payment here with such a proof.
- The [contract](https://etherscan.io/address/0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab) holds no USDC. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The design of 0x0c79f913e05fa33bd090e342fac8032ef90722fc, with its own keys, constants and shuffled selectors. The deployer funds it (0xf7934fd6); no flag marks it as completed, and the function wants only that it is not funded now. 0xd22abcc8 (11 words) answers only the stored payee and verifies a compressed Groth16 proof over BN254 before it pays the rest. The verification key is fixed in the code. To be stored, the caller also needs the approval of the fixed key 0xdd93d6118760d3f5be4e187d4d9584c02c13363b, which is another card. A new deployment fixes it: MEDIUM, as for the parent.

### Checks

- eth_getCode at block 26,680,000: 14,208 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Etherscan for 0xce64c32e7dfb1ba73b8a24a527e3a7a7a58b7aab: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- On a local fork at block 26,680,000 and with a state-override call: funded again by its deployer, the payee's first call reaches the signature check again, and with it the way to the proof.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: the lead on #4657: a spent escrow that can be funded again mirrors both cards of 0x0c79f913.
