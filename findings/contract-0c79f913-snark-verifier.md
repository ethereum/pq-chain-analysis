---
id: contract-0c79f913-snark-verifier
format: 2
title: Escrow pays its last instalment against a proof a quantum computer could forge
status: confirmed
severity: MEDIUM
justification: A false proof would release the rest of the payment; only the deployer's own money, which it can withdraw.
category: classical-exposure
pattern: PQ-7
study: null
as_of: 2026-12-21
block: 26680000
contract:
  address: '0x0c79f913e05fa33bd090e342fac8032ef90722fc'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/a4ad6f2582f7d08e8b19e101f8199b68becd2ffb443bd98feeca61fdc95e5745.sol
  proxy_of: null
  copies: 27
  family: '0xa4ad6f2582f7d08e8b19e101f8199b68becd2ffb443bd98feeca61fdc95e5745'
  upgradeable: 'no'
  admin: null
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Withdraw the USDC and deploy an escrow whose proof check uses a hash-based verifier.
evidence_level: bytecode
sources:
- who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a049-5ce3-744a-80ff-e5aa27452d0a, Ergo"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: collect calls the BN254 pairing verifier before paying; only the approved payee can call it, and the deployer can withdraw and redeploy with a different verifier."
  claims: "eb9060bc858e7e46246d5be93dfbf8b4b6aedee53851156941e0c6cff2d8c38f"
related: []
checks:
- id: signer
  call: '0x0c79f913e05fa33bd090e342fac8032ef90722fc'
  data: '0x5c32ad6c'
  is: '0x000000000000000000000000111308fffffb259485c5790a3161f5d81e56c537'
  says: the contract names 0x111308fffffb259485c5790a3161f5d81e56c537 as its signer
  for:
  - what
  - justification
  - notes
- id: owner
  call: '0x0c79f913e05fa33bd090e342fac8032ef90722fc'
  data: '0x0974e9db'
  is: '0x0000000000000000000000000f5a5994774544504d2dba88870a20d8cd37d21d'
  says: the contract names the deployer 0x0f5a5994774544504d2dba88870a20d8cd37d21d as its owner
  for:
  - what
  - whose
  - action
  - evidence-2
  - notes
- id: token
  call: '0x0c79f913e05fa33bd090e342fac8032ef90722fc'
  data: '0x79a1deef'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the contract pays in USDC
  for:
  - what
  - notes
- id: balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0c79f913e05fa33bd090e342fac8032ef90722fc'
  is: '4481269'
  says: the contract holds 4.481269 USDC
  for:
  - what
  - evidence-3
  - notes
- id: withdraw
  call: '0x0c79f913e05fa33bd090e342fac8032ef90722fc'
  data: '0xf61ca9ea'
  is: 0x
  from: '0x0f5a5994774544504d2dba88870a20d8cd37d21d'
  says: the deployer can take the money back with a direct call while no payee is approved
  for:
  - what
  - whose
  - justification
  - action
  - evidence-2
  - notes
- id: withdraw-other
  call: '0x0c79f913e05fa33bd090e342fac8032ef90722fc'
  data: '0xf61ca9ea'
  reverts_with: '0x618bbdd5'
  from: '0x1111111111111111111111111111111111111111'
  says: anyone else is refused the withdrawal
  for:
  - notes
  - whose
- id: pairing
  bytecode: '0x0c79f913e05fa33bd090e342fac8032ef90722fc'
  has: 6020816103008160085afa
  says: the code calls the BN254 pairing precompile on four pairs of points
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: collect
  call: '0x0c79f913e05fa33bd090e342fac8032ef90722fc'
  data: '0xddbc96c900000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: a caller that is not the stored payee is refused before the proof is read
  for:
  - what
  - notes
---

## What happens

This unverified escrow holds its deployer's USDC for one payee. Once approved, the payee takes the rest by showing a zero-knowledge proof about a recent block. The proof system rests on the BN254 curve; whoever breaks its setup can make a false proof and be paid for nothing.

## Evidence

- The [decompiled escrow](code/a4ad6f2582f7d08e8b19e101f8199b68becd2ffb443bd98feeca61fdc95e5745.sol) checks a Groth16 proof with the BN254 pairing precompile before it pays.
- The [contract](https://etherscan.io/address/0x0c79f913e05fa33bd090e342fac8032ef90722fc#code) names one deployer, who can withdraw the money by a direct call.
- The [contract](https://etherscan.io/address/0x0c79f913e05fa33bd090e342fac8032ef90722fc) holds 4.481269 USDC at the block.

## Reviewer notes

### Mechanism

collect (0xddbc96c9, 11 words) answers only the stored executor, wants a header block at most 128 blocks old, and verifies a compressed Groth16 proof over BN254 (precompiles 0x05 to 0x08; the same verifier is exposed as 0x3f96c001, 0x64f1e663 and 0x935136d3) before it pays the rest. The verification key is fixed in the code. To be stored as executor the caller also needs the approval of the fixed key 0x111308fffffb259485c5790a3161f5d81e56c537, which is another card. The deployer withdraws by a direct call and can deploy another escrow, so the fix is a new deployment: MEDIUM.

### Checks

- eth_getCode at block 26,680,000: 13,605 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Etherscan for 0x0c79f913e05fa33bd090e342fac8032ef90722fc: not verified
- value at block 26,680,000: 0.00 ETH + 1 priced token = $4
- Family: 27 contracts share this design; this is the only one still funded at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: read the decompiled code for #4657 and filed.
- 2026-12-23: copies 1 to 27 and a family added for the list of #4657: the 27 escrows of this design, each with its own keys and selectors, so their code differs. 21 of the 26 others can be funded again and have entries; five cannot.
