---
id: oracle-205aaf0b-rotate-signer-before-migrating
format: 2
title: Hooksensor oracle refuses its validator's signals once that key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the validator moves its account to real code; the owner can add a new validator key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  name: Oracle
  project: hooksensor
  code: verified
  code_url: https://etherscan.io/address/0x205aaf0bc851b230d6d47f008be265ac08bbd017#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7d1dcaec5eaf823b89d2c3de711d86b16f0fda74'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new validator key with addValidator before the validator's account moves to real code, then remove
  the old key with removeValidator.
evidence_level: source
checks:
- id: ecdsa
  source: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  file: src/Oracle.sol
  has: address s = ECDSA.recover(digest, signatures[i]);
  says: each signature on a signal is recovered with ECDSA
  line: 101
  for:
  - evidence-1
  - justification
  - what
- id: is-validator
  source: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  file: src/Oracle.sol
  has: if (!isValidator[s]) revert NotValidator(s);
  says: the recovered address must be a stored validator, else the whole submission reverts
  line: 103
  for:
  - evidence-1
  - justification
  - what
- id: threshold-check
  source: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  file: src/Oracle.sol
  has: if (signatures.length < threshold) revert BelowThreshold();
  says: a signal needs at least threshold signatures
  line: 93
  for:
  - what
- id: store
  source: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  file: src/Oracle.sol
  has: signal.price = price;
  says: an accepted signal is stored as the oracle's current price and stress
  lines:
  - 107
  - 113
  for:
  - what
- id: add
  source: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  file: src/Oracle.sol
  has: function addValidator(address v) external onlyOwner {
  says: addValidator lets the owner add a validator key
  lines:
  - 144
  - 150
  for:
  - action
  - evidence-3
  - justification
  - what
- id: remove
  source: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  file: src/Oracle.sol
  has: if (threshold > validatorCount) revert InvalidThreshold();
  says: removeValidator lets the owner remove a key, but not below the threshold
  lines:
  - 152
  - 158
  for:
  - action
  - evidence-3
- id: try-zero
  source: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: a zero recovery from ecrecover is an InvalidSignature error
  lines:
  - 190
  - 193
  for:
  - what
- id: recover-throw
  source: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  has: revert ECDSAInvalidSignature();
  says: ECDSA.recover reverts with ECDSAInvalidSignature on that error
  lines:
  - 273
  - 277
  for:
  - what
- id: team
  source: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  file: src/Oracle.sol
  has: Hooksensor (HSENS)
  says: the verified source names the Hooksensor project
  line: 5
  for:
  - project
- id: zero-revert
  call: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  data: '0xf5ed3a4f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000011b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: a signature that recovers to zero makes submitSignal revert with ECDSAInvalidSignature
  for:
  - what
- id: open
  call: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  data: '0xf5ed3a4f0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xae274200'
  says: 'a submission for epoch 1 passes the epoch check and stops only at the signature count: no pause'
  for:
  - what
- id: count
  call: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  fn: validatorCount()(uint256)
  is: 1
  says: one validator is stored
  for:
  - action
  - evidence-2
  - what
- id: threshold
  call: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  fn: threshold()(uint256)
  is: 1
  says: one signature is required
  for:
  - action
  - evidence-2
  - what
- id: validator-on
  call: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  fn: isValidator(address)(bool)
  args:
  - '0xb3a607aae20b9ae92c72576dd3ede359d76cc5b6'
  is: true
  says: the validator added at deployment is still authorized
  for:
  - evidence-2
- id: validator-eoa
  code: '0xb3a607aae20b9ae92c72576dd3ede359d76cc5b6'
  is: empty
  says: the validator's account has no code
  for:
  - evidence-2
- id: epoch-zero
  call: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  fn: isFresh()(bool)
  is: false
  says: the oracle holds no fresh signal
  for:
  - what
- id: epoch-slot
  storage: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  slot: '0x7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the stored signal''s epoch, block and times are 0: no signal has been accepted'
  for:
  - what
- id: owner
  call: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  fn: owner()(address)
  is: '0x7d1dcaec5eaf823b89d2c3de711d86b16f0fda74'
  says: the owner that can add and remove validators
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-eoa
  code: '0x7d1dcaec5eaf823b89d2c3de711d86b16f0fda74'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0x7d1dcaec5eaf823b89d2c3de711d86b16f0fda74'
  min: 24
  says: the owner has sent 24 transactions, so its key is live
  for:
  - evidence-3
  - justification
- id: no-1271
  bytecode: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  has: 1626ba7e
  absent: true
  says: the oracle never asks a signer through ERC-1271
  for:
  - what
- id: not-yet
  code: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  is: empty
  at: 25387122
  says: the oracle had no code the block before its deployment
  for:
  - notes
- id: deployed
  code: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  is: contract
  at: 25387123
  says: the oracle was deployed at block 25,387,123
  for:
  - notes
- id: added-log
  logs: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  topic: '0xe366c1c0452ed8eec96861e9e54141ebff23c9ec89fe27b996b45f5ec3884987'
  from: 25387123
  to: 25387123
  has: b3a607aae20b9ae92c72576dd3ede359d76cc5b6
  says: the constructor added validator 0xb3a6…c5b6 at block 25,387,123
  for:
  - evidence-2
- id: sorted
  source: '0x205aaf0bc851b230d6d47f008be265ac08bbd017'
  file: src/Oracle.sol
  has: if (s <= last) revert SignersNotSorted();
  says: recovered signers must be in ascending order
  line: 102
  for:
  - notes
- id: token-name
  call: '0x4cf994ea9c3ee0066b4f57026199cabd59148fc3'
  fn: name()(string)
  is: Hooksensor
  says: the owner's other contract is the Hooksensor token
  for:
  - notes
- id: token-owner
  call: '0x4cf994ea9c3ee0066b4f57026199cabd59148fc3'
  fn: owner()(address)
  is: '0x7d1dcaec5eaf823b89d2c3de711d86b16f0fda74'
  says: that token has the same owner
  for:
  - notes
- id: token-no-ref
  bytecode: '0x4cf994ea9c3ee0066b4f57026199cabd59148fc3'
  has: 205aaf0bc851b230d6d47f008be265ac08bbd017
  absent: true
  says: that token's code does not hold this oracle's address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-205aaf0b, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Hooksensor Oracle: a signal is accepted only when its one validator 0xb3a6 (threshold 1, no code)
    signs with ECDSA; a zero recovery reverts ECDSAInvalidSignature (0xf645eedf); no ERC-1271. Dormant but open:
    no signal accepted since deployment (slot 7 zero). The owner (EOA, nonce 24) can add a new validator first.
    It holds 0 ETH. LOW -> INFORMATIONAL PQ-17, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Pinned checks and Oracle.sol confirm an open but unused ECDSA-only signal path, one validator, and owner-controlled key rotation; no duplicate finding exists."
  claims: "8ac1055d77cb3dc46438e6162962aff025e6179b7e7093e5b0339d18d045bbb5"
related: []
---

## What happens

This oracle accepts a price and stress signal only when its one validator signs it with ECDSA. It is dormant: no signal has been accepted, and the path is open. If that validator's account takes real code, every signal is refused until the owner adds a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x205aaf0bc851b230d6d47f008be265ac08bbd017#code) recovers each signature with ECDSA and reverts unless the signer is a stored validator.
- Validator [0xb3a6…c5b6](https://etherscan.io/address/0xb3a607aae20b9ae92c72576dd3ede359d76cc5b6) is the only one, with a threshold of one, and its account has no code.
- The [owner](https://etherscan.io/address/0x7d1dcaec5eaf823b89d2c3de711d86b16f0fda74), an account without code, can add and remove validators.

## Reviewer notes

### Mechanism

submitSignal (Oracle.sol, lines 83-116) is open to any relayer. It rejects a stress above 10,000, an epoch not above the stored one, and fewer signatures than threshold; it builds the EIP-712 digest over sourceId, epoch, blockNumber, observedAt, stress and price, recovers each signature with ECDSA.recover (line 101), requires the recovered addresses in ascending order and each one in isValidator (line 103, else NotValidator), then stores the signal as the current price and stress. In the library, tryRecover turns a zero result from ecrecover into InvalidSignature (lines 190-193) and recover reverts with ECDSAInvalidSignature (lines 273-277), so under EIP-8151 a validator whose account has real code makes the whole submission revert. No pause or phase guards the path: a submission for epoch 1 with no signatures stops only at BelowThreshold. At the block validatorCount and threshold are 1; the one validator, added by the constructor at block 25,387,123, is an account without code; the stored signal (slot 7) is all zero, so no signal has been accepted since deployment. addValidator and removeValidator are onlyOwner (lines 144-158); removeValidator reverts when the threshold would exceed the count, so with one validator the new key is added before the old one is removed. The owner is an account without code that has sent 24 transactions. The contract is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: the runtime code does not hold 0x1626ba7e, and submitSignal has no other branch (lines 99-105).
- Ruled out: a failure with nobody migrating: the recovery is the Solidity ecrecover builtin inside the library, which forwards all remaining gas; no constant gas amount is given to the precompile.
- Ruled out: an unused implementation or removal: the address is not a proxy, its constructor set the owner and the validator, and its open submitSignal can start it at this address, so it is a dormant card, not a removal.
- Ruled out: a direct path: the signal is accepted only with validator signatures, whoever relays it; the owner can change validators, threshold and maxAge but cannot set a signal itself (lines 144-169).
- Ruled out: copies: the dossier lists none; the owner's other contract 0x4cf9…8fc3, the Hooksensor token, does not hold this address in its code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
