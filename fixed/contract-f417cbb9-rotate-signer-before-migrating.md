---
id: contract-f417cbb9-rotate-signer-before-migrating
format: 2
title: Prover set stops accepting a prover's signature once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until a listed prover moves to real code; the admin can then list another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf417cbb9b33f2b5d6c76b2371d35a3be63979f9c'
  code: bytecode
  code_url: https://etherscan.io/address/0xf417cbb9b33f2b5d6c76b2371d35a3be63979f9c#code
  proxy_of: '0x8d3a0f151ef08b16de9d960ec2de3a57d7cab2ac'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3f343543f95469e6e4a64a4aa65d1bb4b1baf9e5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: List a new prover key with enableProver before moving any listed prover's account to real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x8d3a0f151ef08b16de9d960ec2de3a57d7cab2ac'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  selector: '0x8d3a0f151ef08b16de9d960ec2de3a57d7cab2ac'
  fn: isValidSignature(bytes32,bytes)
  says: the code answers ERC-1271 signature checks
  for:
  - evidence-1
  - justification
  - what
- id: isprover
  call: '0xf417cbb9b33f2b5d6c76b2371d35a3be63979f9c'
  fn: isProver(address)(bool)
  args:
  - '0x3f343543f95469e6e4a64a4aa65d1bb4b1baf9e5'
  is: true
  says: 'the prover list is in use: the admin is a listed prover'
  for:
  - evidence-1
  - what
- id: enable
  selector: '0x8d3a0f151ef08b16de9d960ec2de3a57d7cab2ac'
  fn: enableProver(address,bool)
  says: the code has a function that adds or removes provers
  for:
  - action
  - evidence-1
  - justification
- id: admin
  call: '0xf417cbb9b33f2b5d6c76b2371d35a3be63979f9c'
  fn: admin()(address)
  is: '0x3f343543f95469e6e4a64a4aa65d1bb4b1baf9e5'
  says: the admin is set to a live account
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf417cbb9b33f2b5d6c76b2371d35a3be63979f9c'
  is: 0
  says: the prover set holds no ETH
  for:
  - what
- id: bond
  call: '0x10dea67478c5f8c5e2d90e5e9b26dbe60c54d800'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf417cbb9b33f2b5d6c76b2371d35a3be63979f9c'
  is: 0
  says: the prover set holds none of its bond token
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f417cbb9, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Taiko prover set (proxy of 0x8d3a0f15, unverified): accepts a signature from any key on its prover
    list, and the admin replaces provers with enableProver(address,bool) without an upgrade. Moved from signer-upgrade-only
    to rotate-signer-before-migrating, INFORMATIONAL PQ-17. Holds no ETH or TAIKO. Stays a candidate (bytecode only,
    with its question on current provers). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks pass: the implementation has isValidSignature, one ecrecover with all gas, isProver and enableProver; the admin is a live listed prover; no ETH or bond held."
  claims: "07f6c01106b5e93f4b01e26418eb8648e4f94a877b353a27fa0826bd26765ce6"
related: []
---

## What happens

This prover set answers signature checks (ERC-1271) by recovering an ECDSA signature and looking the signer up in its prover list. A listed prover whose account takes real code stops counting; an EIP-7702 delegation keeps working. It holds no ETH or bond tokens at the block.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x8d3a0f151ef08b16de9d960ec2de3a57d7cab2ac#code) has isValidSignature, isProver, enableProver and one ecrecover call.

## Reviewer notes

### Mechanism

ERC1967 proxy to unverified implementation 0x8d3a0f15 (selectors match a Taiko-style ProverSet: isValidSignature 0x1626ba7e, isProver, enableProver(address,bool), proveBatches, admin, inbox, bondToken). The code has a single staticcall to precompile 1 with all remaining gas (GAS STATICCALL), so no fixed gas. The prover list is a mapping read by isProver; enableProver changes it. admin() and owner() both return 0x3f343543, an account with no code and nonce 537 at the block, and isProver(admin) is true. The comparison of the recovered address with isProver is read from the selector layout, not from verified source.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the only ecrecover call passes GAS, not a constant (bytecode 5afa after the precompile setup).
- Ruled out: unset or dead admin: admin() returns a live account with no code and nonce 537, which is itself a prover.
- Ruled out: upgrade-only signer: enableProver(address,bool) replaces provers without an upgrade, so the root issue is rotate, not signer-upgrade-only.

### Questions

- Which addresses are listed provers at the block besides the admin? Only EnableProver-style logs show it.
- Does isValidSignature compare the recovered address with isProver exactly as a Taiko ProverSet does? The implementation is not verified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
