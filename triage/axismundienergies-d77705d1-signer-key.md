---
id: axismundienergies-d77705d1-signer-key
format: 2
title: "NFT sale rounds check one forgeable validator signature"
status: candidate
severity: LOW
justification: "A forged signature only opens a sale at its set price; the admin sets the validator by a direct call."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xd77705d1cddfe6f838e42fccad67850e60e146fb"
  name: "AxisMundiEnergies"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd77705d1cddfe6f838e42fccad67850e60e146fb#code
  proxy_of: "0x4974805fc283e7f5240c75e60065a87889ced0e4"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Upgrade the token to check a post-quantum signature in private rounds."
evidence_level: source
checks:
- id: "privmint"
  source: "0x4974805fc283e7f5240c75e60065a87889ced0e4"
  file: "contracts/erc1155/AxisMundiERC1155.sol"
  lines: [60, 69]
  has: "_privateRoundMint(to, roundId, amount, maxMint, payloadExpiration, sig);"
  says: "privateMint mints through the signed private round path"
  for: [what]
- id: "validator"
  source: "0x4974805fc283e7f5240c75e60065a87889ced0e4"
  file: "@interplanetary-lab/smart-contracts/contracts/ERC1155Upgradeable/ERC1155RoundsUpgradeable.sol"
  lines: [187, 188]
  has: "require(validator != address(0), \"No round validator\");"
  says: "a private mint needs the round's stored validator to be set"
  for: [what]
- id: "recover"
  source: "0x4974805fc283e7f5240c75e60065a87889ced0e4"
  file: "@interplanetary-lab/smart-contracts/contracts/ERC1155Upgradeable/ERC1155RoundsUpgradeable.sol"
  line: 371
  has: "keccak256(data).toEthSignedMessageHash().recover(sig) == signer,"
  says: "the ECDSA recovery of the payload must equal the validator"
  for: [what, justification, action]
- id: "setup"
  source: "0x4974805fc283e7f5240c75e60065a87889ced0e4"
  file: "contracts/erc1155/AxisMundiERC1155.sol"
  lines: [79, 87]
  has: ") external virtual onlyRole(DEFAULT_ADMIN_ROLE) {"
  says: "setupRound is callable by the DEFAULT_ADMIN_ROLE"
  for: [evidence-1, what, justification, action]
- id: "setv"
  source: "0x4974805fc283e7f5240c75e60065a87889ced0e4"
  file: "@interplanetary-lab/smart-contracts/contracts/ERC1155Upgradeable/ERC1155RoundsUpgradeable.sol"
  line: 251
  has: "round.validator = validator;"
  says: "setting up a round writes its validator"
  for: [evidence-1, justification]
- id: "admin"
  call: "0xd77705d1cddfe6f838e42fccad67850e60e146fb"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000", "0x70e3757055349b11be90acef860d22edf904d82b"]
  is: true
  says: "the deployer holds DEFAULT_ADMIN_ROLE at the block"
  for: [evidence-1, what, justification, action]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- axismundienergies-d77705d1-rotate-signer-before-migrating
---

## What happens

A private sale round of this token mints to a buyer whose ECDSA signature comes from the round's validator. No round has one now; the admin can open one. A quantum attacker who derives that key can admit itself to the sale at the round's price.

## Evidence

- [setupRound](https://etherscan.io/address/0x4974805fc283e7f5240c75e60065a87889ced0e4#code) lets the admin role set or replace a round's validator; the deployer still holds that role.

## Reviewer notes

### Mechanism

privateMint (AxisMundiERC1155.sol 60-69) calls _privateRoundMint, which reads the round's validator, requires it to be set and requires _checkSignature (363-374), an ECDSA recovery, to return it. setupRound (79-97) is the admin's. The one round so far was public and ended in June 2023. Rated LOW (exposure rubric): nothing held can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 708 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x4974805fc283e7f5240c75e60065a87889ced0e4
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0x4974805fc283e7f5240c75e60065a87889ced0e4 can upgrade: _authorizeUpgrade in AxisMundiEnergies does not always revert
- Sourcify for 0xd77705d1cddfe6f838e42fccad67850e60e146fb: verified, name ERC1967Proxy
- Sourcify for 0x4974805fc283e7f5240c75e60065a87889ced0e4: verified, name AxisMundiEnergies
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: minting without paying: the round's price still applies.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
