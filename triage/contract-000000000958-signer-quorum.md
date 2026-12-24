---
id: contract-000000000958-signer-quorum
format: 2
title: "Bridge mints Wrapped Vanta on two of three relayers' ECDSA keys"
status: candidate
severity: MEDIUM
justification: "Two forged relayer keys mint Wrapped Vanta with nothing behind it; the admin timelock can upgrade the bridge."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x000000000958178f32d880c9121cda1312c907a0"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x000000000958178f32d880c9121cda1312c907a0#code
  proxy_of: "0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc2ae2bd7bb8a888d3a55a1169b6be059373e6370"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade the bridge to check post-quantum relayer signatures."
evidence_level: bytecode
checks:
- id: "ecrec"
  bytecode: "0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf"
  has: "82805260015afa1561151157"
  says: "the recovery calls the ecrecover precompile (address 1) with all remaining gas, and reverts if the call fails"
  for:
  - evidence-1
  - what
- id: "rolehash"
  bytecode: "0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf"
  has: "e2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4"
  says: "the relayer role constant, keccak256(\"RELAYER_ROLE\"), is in the implementation's code"
  for:
  - evidence-1
- id: "rolecheck"
  bytecode: "0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf"
  has: "5b5f8481525f5160206156c65f395f51905f5288528681206001600160a01b03848116808452918a52918890205490929060ff161561471c57"
  says: "in the signature loop each recovered address is looked up in the role mapping; the call reverts if it lacks the role"
  for:
  - evidence-1
  - what
- id: "mint-tx"
  tx: "0xd5f9aa1216e165ed70ef20f7c8cd43dc2fa80b045c1ad9b88213d2f4451c3a20"
  to: "0x000000000958178f32d880c9121cda1312c907a0"
  ok: true
  says: "a real executeMint with three signatures succeeded"
  for:
  - evidence-2
- id: "threshold"
  call: "0x000000000958178f32d880c9121cda1312c907a0"
  fn: "threshold()(uint256)"
  is: 2
  says: "the signature threshold is 2"
  for:
  - evidence-2
  - what
- id: "members"
  call: "0x000000000958178f32d880c9121cda1312c907a0"
  fn: "getRoleMembers(bytes32)(address[])"
  args: ["0xe2b7fb3b832174769106daebcfd6d1970523240dda11281102db9363b83b0dc4"]
  is: ["0xecd3bc0d0dee5793fa900070dedf26bd838968b6", "0xb513fcba5427478766691c046afad91233e81515", "0xc3f6a4700578d8f06aa2b5a3f6f9609c66a083c6"]
  says: "three accounts hold the relayer role"
  for:
  - what
- id: "minted"
  logs: "0x00000000dbc7c4dd9ca7755e8031a3c7eb3237a0"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x000000000000000000000000fb1da9cb55d3d43787f7204b5da363faae723a9b"]
  from: 26157046
  to: 26157046
  count: 1
  says: "that transaction minted the wrapped token to the recipient"
  for:
  - what
- id: "token-name"
  call: "0x00000000dbc7c4dd9ca7755e8031a3c7eb3237a0"
  fn: "name()(string)"
  is: "Subnet Bridge Wrapped Vanta"
  says: "the token is Subnet Bridge Wrapped Vanta"
  for:
  - what
- id: "admin-holds"
  call: "0x000000000958178f32d880c9121cda1312c907a0"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0xc2ae2bd7bb8a888d3a55a1169b6be059373e6370"]
  is: true
  says: "the admin contract holds the default admin role"
  for:
  - justification
  - action
- id: "defadmin"
  call: "0x000000000958178f32d880c9121cda1312c907a0"
  fn: "defaultAdmin()(address)"
  is: "0xc2ae2bd7bb8a888d3a55a1169b6be059373e6370"
  says: "the default admin is the admin contract"
  for:
  - justification
  - action
  - admin
- id: "tl-delay"
  call: "0xc2ae2bd7bb8a888d3a55a1169b6be059373e6370"
  fn: "getMinDelay()(uint256)"
  is: 0
  says: "the admin timelock's minimum delay is zero"
  for:
  - notes
- id: "owner-now"
  call: "0x000000000958178f32d880c9121cda1312c907a0"
  fn: "owner()(address)"
  is: "0xc2ae2bd7bb8a888d3a55a1169b6be059373e6370"
  says: "the owner at the block, a contract"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- contract-000000000958-rotate-signer-before-migrating
---

## What happens

This bridge mints Wrapped Vanta on Ethereum when two of its three relayers have signed a deposit on the other chain with ECDSA. A quantum attacker who derives two keys can mint Wrapped Vanta with nothing behind it.

## Evidence

- [Its code](https://etherscan.io/address/0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf#code) recovers each signature with ecrecover and checks the relayer role.
- [A real mint](https://etherscan.io/tx/0xd5f9aa1216e165ed70ef20f7c8cd43dc2fa80b045c1ad9b88213d2f4451c3a20) carried three signatures; two are enough.

## Reviewer notes

### Mechanism

executeMint builds an EIP-712 digest, recovers each signature with the ecrecover precompile, requires a holder of RELAYER_ROLE and counts them against the threshold in slot 9. It then mints the wrapped token, at once or after a delay. The default admin is a timelock whose minimum delay is zero. Rated MEDIUM (exposure rubric, step 3): a contract upgrade by the admin timelock.

### Checks

- eth_getCode at block 26,700,000: 130 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: 0xc2ae2bd7bb8a888d3a55a1169b6be059373e6370
- Sourcify for 0x000000000958178f32d880c9121cda1312c907a0: verified, name ERC1967Proxy
- Sourcify and Etherscan for 0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf: not verified
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

### Questions

- Is the implementation 0x51cac61e9f2b51d1819e85f90fcda4becd0b1ecf upgradeable? The tool did not follow its upgrade path (its source is not verified); upgradeable says yes until a person reads it.
