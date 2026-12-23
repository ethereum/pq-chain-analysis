---
id: contract-0c79f913-fixed-signer
format: 2
title: No payee can be approved once the fixed signing key's account has real code
status: confirmed
severity: INFORMATIONAL
justification: If the fixed key moves to real code, no payee can be approved; the deployer still takes its money back.
category: migration-notice
pattern: PQ-17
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
impact: liveness
action: Before the signing key's account takes real code, withdraw the USDC and deploy an escrow with a new signing key.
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
  note: "tools/verify_card.py, another model, from --prepare: The bond path recovers an approval and requires the fixed signer constant; the deployer can withdraw while no payee is approved, and no function replaces the signer."
  claims: "f253326625b7a2afac3f297e56a493b99f2aac46374444311ff81675059ec914"
related: []
unfixed: third-party
checks:
- id: no-1271
  bytecode: '0x0c79f913e05fa33bd090e342fac8032ef90722fc'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer for an ERC-1271 answer
  for:
  - justification
  - notes
- id: signer
  call: '0x0c79f913e05fa33bd090e342fac8032ef90722fc'
  data: '0x5c32ad6c'
  is: '0x000000000000000000000000111308fffffb259485c5790a3161f5d81e56c537'
  says: the contract names 0x111308fffffb259485c5790a3161f5d81e56c537 as its signer
  for:
  - what
  - evidence-2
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
  - evidence-3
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
- id: other-key
  call: '0x0c79f913e05fa33bd090e342fac8032ef90722fc'
  data: '0xa62084cf00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  says: a well-formed approval signed by another key is refused as the wrong signer
  for:
  - what
  - evidence-1
  - justification
  - action
  - notes
- id: bad-signature
  call: '0x0c79f913e05fa33bd090e342fac8032ef90722fc'
  data: '0xa62084cf00000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  from: '0x1111111111111111111111111111111111111111'
  says: an approval from which no address can be recovered is refused
  for:
  - evidence-1
  - justification
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
---

## What happens

This unverified escrow holds its deployer's USDC for one payee. The payee must first submit an approval signed by one key fixed in the code. If that key's account takes real code, the payee's call fails and nobody can be approved. The deployer can still withdraw the money.

## Evidence

- The [decompiled escrow](code/a4ad6f2582f7d08e8b19e101f8199b68becd2ffb443bd98feeca61fdc95e5745.sol) refuses an approval signed by any other key, and one from which no address can be recovered.
- The [contract](https://etherscan.io/address/0x0c79f913e05fa33bd090e342fac8032ef90722fc#code) names one signing key, fixed in its code, and has no function that replaces it.
- The [contract](https://etherscan.io/address/0x0c79f913e05fa33bd090e342fac8032ef90722fc) holds 4.481269 USDC at the block, and no payee has been approved.

## Reviewer notes

### Mechanism

One escrow, one payment. The deployer funds it in USDC (0xca3883fc). bond (0xa62084cf, `(uint256,bytes)`) takes an EIP-712 approval of the caller and the amount, recovers it with ecrecover, compares it with the signer constant 0x111308fffffb259485c5790a3161f5d81e56c537 (getter 0x5c32ad6c), pays the caller an advance and stores it as executor (getter 0x27ede5a4, zero here). collect (0xddbc96c9) answers only the stored executor and pays the rest against a Groth16 proof. The payee submits a signature that is not its own, and only the key's own code can vouch for it, so the amended text does not help it. The deployer (getter 0x0974e9db) cancels and withdraws by direct calls (0xf61ca9ea, 0xab97e528).

### Checks

- eth_getCode at block 26,680,000: 13,605 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Etherscan for 0x0c79f913e05fa33bd090e342fac8032ef90722fc: not verified
- value at block 26,680,000: 0.00 ETH + 1 priced token = $4
- Family: 27 contracts share this design, each with its own signer, constants and shuffled selectors, found by code search on their custom errors. This is the only one still funded at the block; the other 26 have been collected or withdrawn and hold nothing.
- Ruled out: an ERC-1271 path, a setter for the signer, an upgrade.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: read the decompiled code for #4657 and filed.
- 2026-12-23: copies 1 to 27 and a family added for the list of #4657: the 27 escrows of this design, each with its own keys and selectors, so their code differs. 21 of the 26 others can be funded again and have entries; five cannot.
