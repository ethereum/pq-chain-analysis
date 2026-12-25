---
id: contract-9a00dabc-signer-quorum
format: 2
title: "Withdrawal contract pays on its signers' forgeable ECDSA signatures"
status: candidate
severity: MEDIUM
justification: "Forged signer keys pay out balances; the proxy can be upgraded."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x9a00dabcb2cc9086fc5a663ce15bed080b43df22"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x9a00dabcb2cc9086fc5a663ce15bed080b43df22#code
  proxy_of: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xb89c582b590d5364eaa3365b1170a98dbc415ec1"
value:
  usd: 55
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the contract to check post-quantum signatures on payouts."
evidence_level: bytecode
checks:
- id: "recover"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "60019060a0016020604051602081039080840390855afa"
  says: "the code calls the ecrecover precompile (address 1) with all remaining gas"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "signer-cmp"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "600090815260a0602052604090205490915060ff161515600114611eea57"
  says: "the recovered address is looked up in the signer mapping at slot 0xa0, and a miss reverts INVALID_SIGNER"
  for:
  - what
  - evidence-1
  - justification
- id: "validator-cmp"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "600090815260a4602052604090205490915060ff16610b6657"
  says: "on the second signed call each recovered address is looked up in the validator mapping at slot 0xa4, and a miss reverts INVALID_SIGNATURE"
  for:
  - notes
- id: "no-1271"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "1626ba7e"
  absent: true
  says: "the code never asks a signer through ERC-1271"
  for:
  - notes
- id: "setter"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "5b806001141561328c5773ffffffffffffffffffffffffffffffffffffffff8316600090815260a06020526040902080547fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0016831515179055"
  says: "the setter writes a boolean for an address into the signer mapping at slot 0xa0 (role 1)"
  for:
  - evidence-2
- id: "setter-validator"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "5b80600314156133425773ffffffffffffffffffffffffffffffffffffffff8316600090815260a46020526040902080547fffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff00168315151790555b"
  says: "the same setter writes a boolean for an address into the validator mapping at slot 0xa4 (role 3)"
  for:
  - notes
- id: "owner-guard"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "5b60655473ffffffffffffffffffffffffffffffffffffffff16331461322f57"
  says: "the setter first requires the caller to be the owner stored at slot 0x65"
  for:
  - evidence-2
- id: "owner"
  call: "0x9a00dabcb2cc9086fc5a663ce15bed080b43df22"
  fn: "owner()(address)"
  is: "0xd27ecd309f04bfbea90907ad2359de3f794a7b66"
  says: "the proxy's owner at the block"
  for:
  - evidence-2
- id: "not-paused"
  storage: "0x9a00dabcb2cc9086fc5a663ce15bed080b43df22"
  slot: "0x97"
  is: "0x000000000000000000000000000000000000000186a000000000000001f40000"
  says: "byte 1 of slot 0x97, the maintenance flag the signed functions check, is zero"
  for:
  - notes
- id: "admin-recovered"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "5b73ffffffffffffffffffffffffffffffffffffffff8316600090815260a1602052604090205490915060ff16801561355b57"
  says: "the two addresses recovered in 0xf280c91c are both looked up in the admin mapping 0xa1"
  for:
  - notes
- id: "admin-pays-caller"
  bytecode: "0xc465b061c4814d01da3e80dbea82f7ea3990d9f0"
  has: "609d546136619073ffffffffffffffffffffffffffffffffffffffff16338a613847"
  says: "after the admin checks, 0xf280c91c sends the token at slot 0x9d to the caller"
  for:
  - notes
- id: "up-admin"
  storage: "0x9a00dabcb2cc9086fc5a663ce15bed080b43df22"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000b89c582b590d5364eaa3365b1170a98dbc415ec1"
  says: "the proxy's admin contract, which can replace the code"
  for:
  - justification
  - action
- id: "up-owner"
  call: "0xb89c582b590d5364eaa3365b1170a98dbc415ec1"
  fn: "owner()(address)"
  is: "0xc3fc7702905038826ebcfc66d142686948f3dbaa"
  says: "the account that controls the admin contract"
  for:
  - justification
  - action
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-9a00dabc-rotate-signer-before-migrating
---

## What happens

This contract keeps users' balances and pays a withdrawal that its stored signers approve with ECDSA. A quantum attacker who derives a signer's key can approve payouts to itself, up to the balances the contract records for it.

## Evidence

- [The code](https://etherscan.io/address/0xc465b061c4814d01da3e80dbea82f7ea3990d9f0#code) recovers each signature with ecrecover and looks the signer up in its stored list.
- The [owner](https://etherscan.io/address/0xd27ecd309f04bfbea90907ad2359de3f794a7b66) can add and remove signers, who still sign with ECDSA.

## Reviewer notes

### Mechanism

Unverified. In 0xa6cbd76a each signature is recovered and looked up in mapping 0xa0; a miss reverts INVALID_SIGNER; then the caller's balance in mapping 0xa7 is paid. 0xf280c91c and 0xc502615a need two recovered admins and pay the caller. Rated MEDIUM (exposure rubric, step 3): the scheme is in the proxy's code, so the fix is an upgrade.

### Checks

- eth_getCode at block 26,700,000: 2,141 bytes
- EIP-1967 implementation slot at block 26,700,000: 0xc465b061c4814d01da3e80dbea82f7ea3990d9f0
- EIP-1967 admin slot at block 26,700,000: 0xb89c582b590d5364eaa3365b1170a98dbc415ec1
- Sourcify for 0x9a00dabcb2cc9086fc5a663ce15bed080b43df22: verified, name TransparentUpgradeableProxy
- Sourcify and Etherscan for 0xc465b061c4814d01da3e80dbea82f7ea3990d9f0: not verified
- value at block 26,700,000: 0.01 ETH + 1 priced token = $55
- Ruled out: a contract signer: no isValidSignature selector.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: the open points below decide impact and whose; MEDIUM proposal kept (step 3: the upgrade).

### Questions

- What can a forged signer approve: only the caller's own recorded balance (0xa6cbd76a pays the caller's entry in mapping 0xa7), or more, through the admin path 0xf280c91c that pays the token at slot 0x9d to the caller? The impact rests on the answer.
- Whose is the $55 the contract holds? The code is not verified.
