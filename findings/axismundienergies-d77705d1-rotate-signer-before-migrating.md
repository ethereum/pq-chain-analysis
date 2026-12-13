---
id: axismundienergies-d77705d1-rotate-signer-before-migrating
format: 2
title: Axis Mundi mint validators must rotate keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a validator moves to real code, and the admin can replace the validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd77705d1cddfe6f838e42fccad67850e60e146fb'
  name: AxisMundiEnergies
  project: axis-mundi
  code: verified
  code_url: https://etherscan.io/address/0x4974805fc283e7f5240c75e60065a87889ced0e4#code
  proxy_of: '0x4974805fc283e7f5240c75e60065a87889ced0e4'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Set a new validator with setupRound before moving the current validator's account to real code.
evidence_level: source
checks:
- id: privmint
  source: '0x4974805fc283e7f5240c75e60065a87889ced0e4'
  file: contracts/erc1155/AxisMundiERC1155.sol
  lines:
  - 60
  - 69
  has: _privateRoundMint(to, roundId, amount, maxMint, payloadExpiration, sig);
  says: privateMint mints through the signed private round path
  for:
  - what
- id: validator
  source: '0x4974805fc283e7f5240c75e60065a87889ced0e4'
  file: '@interplanetary-lab/smart-contracts/contracts/ERC1155Upgradeable/ERC1155RoundsUpgradeable.sol'
  lines:
  - 187
  - 188
  has: require(validator != address(0), "No round validator");
  says: a private mint needs the round's stored validator to be set
  for:
  - evidence-1
  - what
- id: recover
  source: '0x4974805fc283e7f5240c75e60065a87889ced0e4'
  file: '@interplanetary-lab/smart-contracts/contracts/ERC1155Upgradeable/ERC1155RoundsUpgradeable.sol'
  line: 371
  has: keccak256(data).toEthSignedMessageHash().recover(sig) == signer,
  says: the ECDSA recovery of the payload must equal the validator
  for:
  - evidence-1
  - justification
  - what
- id: setup
  source: '0x4974805fc283e7f5240c75e60065a87889ced0e4'
  file: contracts/erc1155/AxisMundiERC1155.sol
  lines:
  - 79
  - 87
  has: ) external virtual onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setupRound is callable by the DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setv
  source: '0x4974805fc283e7f5240c75e60065a87889ced0e4'
  file: '@interplanetary-lab/smart-contracts/contracts/ERC1155Upgradeable/ERC1155RoundsUpgradeable.sol'
  line: 251
  has: round.validator = validator;
  says: setting up a round writes its validator
  for:
  - action
  - evidence-2
- id: admin
  call: '0xd77705d1cddfe6f838e42fccad67850e60e146fb'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x70e3757055349b11be90acef860d22edf904d82b'
  is: true
  says: the deployer holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admineoa
  code: '0x70e3757055349b11be90acef860d22edf904d82b'
  is: empty
  says: the admin is an account without code
  for:
  - justification
- id: rlen
  call: '0xd77705d1cddfe6f838e42fccad67850e60e146fb'
  fn: roundsLength()(uint256)
  is: 1
  says: one round exists
  for:
  - what
- id: round1
  call: '0xd77705d1cddfe6f838e42fccad67850e60e146fb'
  fn: rounds(uint256)(uint256,uint256,uint32,uint64,uint64,uint256,uint256,address)
  args:
  - 1
  is:
  - 1
  - 1
  - 0
  - 1686049200
  - 259200
  - 9000000000000000
  - 1648
  - '0x0000000000000000000000000000000000000000'
  says: round 1 has no validator and ran from 2023-06-06 for 3 days
  for:
  - what
- id: withdraw
  source: '0x4974805fc283e7f5240c75e60065a87889ced0e4'
  file: contracts/erc1155/AxisMundiEnergies.sol
  lines:
  - 92
  - 94
  has: function withdrawEthers() virtual external onlyRole(WITHDRAW_ROLE) {
  says: mint proceeds are withdrawn by the operator's WITHDRAW_ROLE
  for:
  - whose
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd77705d1cddfe6f838e42fccad67850e60e146fb'
  is: 0
  says: the contract holds no ETH at the block
  for:
  - whose
- id: team
  source: '0x4974805fc283e7f5240c75e60065a87889ced0e4'
  file: contracts/erc1155/AxisMundiEnergies.sol
  line: 9
  has: https://www.axismundi.art/
  says: the verified source names the Axis Mundi project
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d77705d1, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AxisMundiEnergies proxy: private mints need an ECDSA signature from the round''s stored validator,
    no ERC-1271 path; the only round has no validator and ended in 2023, but the deployer (a live account with DEFAULT_ADMIN_ROLE)
    can add one with setupRound. A key-rotation notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-17).
    whose operator backed (withdrawEthers to WITHDRAW_ROLE). Refuter agreed.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "2269ea2eaa61b984b1edb9aed4bccb9f07533db4ee28565fce1d5c3474ef7358"
related: []
---

## What happens

Private sale rounds of this token mint only with an ECDSA signature from the round's validator. No round has a validator now: its one round, a public sale, ended in June 2023. The admin can add one; if that key moves to real code its signatures stop counting. An EIP-7702 delegation keeps working.

## Evidence

- [_checkSignature](https://etherscan.io/address/0x4974805fc283e7f5240c75e60065a87889ced0e4#code) requires the ECDSA signer to equal the round's validator; it has no ERC-1271 path.
- [setupRound](https://etherscan.io/address/0x4974805fc283e7f5240c75e60065a87889ced0e4#code) lets the admin role set or replace a round's validator; the deployer still holds that role.

## Reviewer notes

### Mechanism

privateMint (AxisMundiERC1155.sol 60-69) calls _privateRoundMint (ERC1155RoundsUpgradeable.sol 178-210), which reads the round's stored validator, requires it non-zero, and calls _checkSignature (363-374): the ECDSA recovery of the signed payload must equal the validator. publicMint (152-159) requires a zero validator. setupRound (AxisMundiERC1155.sol 79-97, DEFAULT_ADMIN_ROLE) writes any round, validator included (line 251). At the block roundsLength is 1 and round 1 has a zero validator, start 1686049200 and duration 259200 (ended 2023-06-09): the signed path is dormant. The deployer EOA 0x70e3757055349b11be90acef860d22edf904d82b (no code, nonce 14) holds DEFAULT_ADMIN_ROLE, so it can open a private round with a validator and later replace it. Mint proceeds stay in the contract until a WITHDRAW_ROLE holder takes them (withdrawEthers); the ETH balance is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or a code-size branch for a validator with code: _checkSignature (lines 363-374) only compares the ECDSA recovery.
- Ruled out: path closed for good: no validator is set, but the deployer EOA still holds DEFAULT_ADMIN_ROLE at the block and setupRound can set one.
- Ruled out: unused implementation: this is the ERC-1967 proxy in use; version() reads 1 and round 1 minted 1648 tokens.
- Ruled out: fixed gas: the recovery is OpenZeppelin ECDSA.recover via the ecrecover builtin, which forwards all gas; nothing fails with nobody migrating.
- Ruled out: a direct path for the validator: none; the admin can instead open a public round or mint with MINTER_ROLE, which needs no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
