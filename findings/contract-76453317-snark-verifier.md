---
id: contract-76453317-snark-verifier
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
  address: '0x76453317eae089e0d1a30ac45927e59fe12a3d09'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/11148b6f436f888cdad182d5126ebe48ae351312dbb0f46cf13605a226ce9bd2.sol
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
  claims: "aad0e037b14bcc59625b53735b451d951eaec104ed0f9ef8f8646aaa5f6ce676"
related: []
checks:
- id: owner
  call: '0x76453317eae089e0d1a30ac45927e59fe12a3d09'
  data: '0x622ee93a'
  is: '0x0000000000000000000000008b2fe6db50556ebe072e811e4b05330b5fc4f5ee'
  says: the contract names the deployer 0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee as its owner
  for:
  - what
  - whose
  - justification
  - action
  - notes
- id: token
  call: '0x76453317eae089e0d1a30ac45927e59fe12a3d09'
  data: '0x37422e39'
  is: '0x000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: the contract pays in USDC
  for:
  - what
  - notes
- id: pairing
  bytecode: '0x76453317eae089e0d1a30ac45927e59fe12a3d09'
  has: 6020816103008160085afa
  says: the code calls the BN254 pairing precompile on four pairs of points
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: collected
  tx: '0x48275c004855d7ffaadeb89476349d0c8410712f7e61ee36b9640c49962e698d'
  to: '0x76453317eae089e0d1a30ac45927e59fe12a3d09'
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
  - '0x76453317eae089e0d1a30ac45927e59fe12a3d09'
  is: '0'
  says: the contract holds no USDC
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: refund
  call: '0x76453317eae089e0d1a30ac45927e59fe12a3d09'
  data: '0xca40f8930000000000000000000000000000000000000000000000000000000002faf080'
  reverts_with: allowance
  from: '0x8b2fe6db50556ebe072e811e4b05330b5fc4f5ee'
  says: funding it again passes the contract's own checks and stops only at the token's allowance, which the deployer has not given
  for:
  - what
  - evidence-3
  - justification
  - whose
  - action
  - notes
- id: refund-other
  call: '0x76453317eae089e0d1a30ac45927e59fe12a3d09'
  data: '0xca40f8930000000000000000000000000000000000000000000000000000000002faf080'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: nobody else can fund it
  for:
  - whose
  - notes
- id: collect
  call: '0x76453317eae089e0d1a30ac45927e59fe12a3d09'
  data: '0xdd6ab75100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  from: '0x1111111111111111111111111111111111111111'
  says: a caller that is not the stored payee is refused
  for:
  - what
  - notes
- id: reopen
  call: '0x76453317eae089e0d1a30ac45927e59fe12a3d09'
  data: '0xac9b84dc00000000000000000000000000000000000000000000000000000000000ca360000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000415993d6bc91a03aeb6588db9e364d1d501ab2cef1d0d7da472f54290366eb74873bfa9aeb8e1e676f80c298fa4586e0cf4fc1fadc0e6a9876a81ffaefc842a2961c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x2e1018c0'
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x76453317eae089e0d1a30ac45927e59fe12a3d09':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x0000000000000000000000000000000000000000000000000000000002faf080'
        '0x0000000000000000000000000000000000000000000000000000000000000001': '0x00000000000000000000000000000000000000000000000000000000a3e9ab80'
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

- The [decompiled escrow](code/11148b6f436f888cdad182d5126ebe48ae351312dbb0f46cf13605a226ce9bd2.sol) checks a Groth16 proof with the BN254 pairing precompile before it pays.
- [A payee](https://etherscan.io/tx/0x48275c004855d7ffaadeb89476349d0c8410712f7e61ee36b9640c49962e698d) collected the rest of the payment here with such a proof.
- The [contract](https://etherscan.io/address/0x76453317eae089e0d1a30ac45927e59fe12a3d09) holds no USDC. Funding it again as its deployer passes the contract's own checks at the block.

## Reviewer notes

### Mechanism

The design of 0x0c79f913e05fa33bd090e342fac8032ef90722fc, with its own keys, constants and shuffled selectors. The deployer funds it (0xca40f893); no flag marks it as completed, and the function wants only that it is not funded now. 0xdd6ab751 (11 words) answers only the stored payee and verifies a compressed Groth16 proof over BN254 before it pays the rest. The verification key is fixed in the code. To be stored, the caller also needs the approval of the fixed key 0xdeadbb28e28e7b881255a84ff865ea08a207917a, which is another card. A new deployment fixes it: MEDIUM, as for the parent.

### Checks

- eth_getCode at block 26,680,000: 13,401 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,680,000: no answer
- Sourcify and Etherscan for 0x76453317eae089e0d1a30ac45927e59fe12a3d09: not verified
- value at block 26,680,000: 0.00 ETH + 0 priced tokens = $0
- On a local fork at block 26,680,000 and with a state-override call: funded again by its deployer, the payee's first call reaches the signature check again, and with it the way to the proof.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26680000.
- 2026-12-22: the lead on #4657: a spent escrow that can be funded again mirrors both cards of 0x0c79f913.
