---
id: contract-b5edd1bd-snark-verifier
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
  address: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/1c7c8423f303befab2c211417f9870ab06af380c8b6da6fb0c8340e07c1484f8.sol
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
  note: "tools/verify_card.py, another model, from --prepare: The collect path verifies a Groth16 proof over BN254; the takeback and reopen checks show the deployer clears the cancellation and funding restores the approval path to the fixed-signer check."
  claims: "9411258ac76b08d4835651478d926c0554b6bd87d11d7d3c1a845cdb7aa78a3d"
related: []
checks:
- id: owner
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0xf4fdf779'
  is: '0x0000000000000000000000000f5a5994774544504d2dba88870a20d8cd37d21d'
  says: the contract names the deployer 0x0f5a5994774544504d2dba88870a20d8cd37d21d as its owner
  for:
  - what
  - whose
  - justification
  - action
  - notes
- id: token
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0xec1f524d'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the contract pays in USDC
  for:
  - what
  - notes
- id: pairing
  bytecode: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  has: 6020816103008160085afa
  says: the code calls the BN254 pairing precompile on four pairs of points
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cancelled
  tx: '0x667dd988c819b0545d034a9b52328918a9d331d9adfec90f96805521a0055050'
  to: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  ok: true
  says: the deployer took the money back before anyone collected
  for:
  - evidence-2
  - notes
- id: empty
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  is: '0'
  says: the contract holds no USDC
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: refund
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0x03687c530000000000000000000000000000000000000000000000000000000002faf080'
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
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0x03687c530000000000000000000000000000000000000000000000000000000002faf080'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: collect
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0x8fabc45500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: a caller that is not the stored payee is refused
  for:
  - what
  - notes
- id: takeback
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0x1d2fb9b6'
  is: 0x
  from: '0x0f5a5994774544504d2dba88870a20d8cd37d21d'
  says: the deployer takes back its cancellation by a direct call
  for:
  - what
  - notes
- id: cancel-state
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0xd85c182700000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x24793289'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000000000000000000000000000000000000000f4240'
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x0000000000000000000000000000000000000000000000000001010000000000'
  says: funded but with the cancellation still standing, the payee's call stops at the cancellation
  for:
  - what
  - notes
- id: reopen
  call: '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211'
  data: '0xd85c182700000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0xb5edd1bd92cb83f38fcff4702a9164d99fdce211':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000000000000000000000000000000000000000f4240'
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

- The [decompiled escrow](code/1c7c8423f303befab2c211417f9870ab06af380c8b6da6fb0c8340e07c1484f8.sol) checks a Groth16 proof with the BN254 pairing precompile before it pays.
- [The deployer](https://etherscan.io/tx/0x667dd988c819b0545d034a9b52328918a9d331d9adfec90f96805521a0055050) took the money back before a payee collected it.
- The [contract](https://etherscan.io/address/0xb5edd1bd92cb83f38fcff4702a9164d99fdce211) holds no USDC. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The design of 0x0c79f913e05fa33bd090e342fac8032ef90722fc, with its own keys, constants and shuffled selectors. The deployer funds it (0x03687c53); no flag marks it as completed, and the function wants only that it is not funded now. The deployer had also cancelled; it takes that back with 0x1d2fb9b6. 0x8fabc455 (11 words) answers only the stored payee and verifies a compressed Groth16 proof over BN254 before it pays the rest. The verification key is fixed in the code. To be stored, the caller also needs the approval of the fixed key 0x83632412d868dd81d99ff6029a4b8c74b5fcd6e3, which is another card. A new deployment fixes it: MEDIUM, as for the parent.

### Checks

- eth_getCode at block 26,680,000: 13,610 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Etherscan for 0xb5edd1bd92cb83f38fcff4702a9164d99fdce211: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- On a local fork at block 26,680,000 and with a state-override call: funded again by its deployer, with the cancellation taken back, the payee's first call reaches the signature check again, and with it the way to the proof.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: the lead on #4657: a spent escrow that can be funded again mirrors both cards of 0x0c79f913.
