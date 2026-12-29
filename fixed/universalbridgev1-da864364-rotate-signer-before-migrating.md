---
id: universalbridgev1-da864364-rotate-signer-before-migrating
format: 2
title: Thirdweb bridge operator key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The check breaks only if the operator key's account takes real code; the owner can grant the role
  to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda864364f7d1ebcc7c89e9610ebdef45ddf5f81b'
  name: UniversalBridgeV1
  project: thirdweb
  code: verified
  code_url: https://etherscan.io/address/0x1ae003e6d996e83c31ee870b56487b3c441bdb1d#code
  proxy_of: '0x1ae003e6d996e83c31ee870b56487b3c441bdb1d'
  copies: 2
  family: 5ed13761466b5b85a4a02c2b3efefa98
  upgradeable: 'yes'
  admin: '0xa3cb56292e5c4c2180a4a0635f5fbd49c0cc64b5'
value:
  usd: 139
  basis: held
activity:
  txs_90d: 1507
impact: liveness
action: Grant the operator role to a new key and sign requests with it before moving operator 0x1629ce9d's account
  to real code.
evidence_level: source
checks:
- id: thirdweb
  source: '0x1ae003e6d996e83c31ee870b56487b3c441bdb1d'
  file: src/UniversalBridgeV1.sol
  lines:
  - 164
  - 166
  has: The purpose of initiateTransaction is to be the entrypoint for all thirdweb pay swap / bridge
  says: initiateTransaction is the entry point for thirdweb's swap and bridge transactions
  for:
  - project
  - what
- id: verify
  source: '0x1ae003e6d996e83c31ee870b56487b3c441bdb1d'
  file: src/UniversalBridgeV1.sol
  lines:
  - 173
  - 175
  has: if (!_verifyTransactionReq(req, signature)) {
  says: initiateTransaction reverts unless the signed request verifies
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x1ae003e6d996e83c31ee870b56487b3c441bdb1d'
  file: src/UniversalBridgeV1.sol
  line: 318
  has: address recovered = digest.recover(signature);
  says: the request's signer is recovered with Solady ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x1ae003e6d996e83c31ee870b56487b3c441bdb1d'
  file: src/UniversalBridgeV1.sol
  line: 319
  has: bool valid = hasAllRoles(recovered, _OPERATOR_ROLE);
  says: the recovered address must hold the operator role
  for:
  - action
  - evidence-1
  - justification
  - what
- id: invalid
  source: '0x1ae003e6d996e83c31ee870b56487b3c441bdb1d'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 72
  - 74
  has: if iszero(returndatasize()) {
  says: an empty answer from the precompile makes the recovery revert
  for:
  - what
- id: grant
  source: '0x1ae003e6d996e83c31ee870b56487b3c441bdb1d'
  file: lib/solady/src/auth/OwnableRoles.sol
  lines:
  - 207
  - 215
  has: function grantRoles(address user, uint256 roles) public payable virtual onlyOwner {
  says: the owner grants and revokes roles, including the operator role
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xda864364f7d1ebcc7c89e9610ebdef45ddf5f81b'
  fn: owner()(address)
  args: []
  is: '0xa3cb56292e5c4c2180a4a0635f5fbd49c0cc64b5'
  says: the bridge's owner is 0xa3cb5629 at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-code
  code: '0xa3cb56292e5c4c2180a4a0635f5fbd49c0cc64b5'
  is: empty
  says: the owner is an account without code, presumed live
  for:
  - evidence-2
- id: signer-role
  call: '0xda864364f7d1ebcc7c89e9610ebdef45ddf5f81b'
  fn: hasAllRoles(address,uint256)(bool)
  args:
  - '0x1629ce9df01b10e7cf8837f559037a49d983aa10'
  - '1'
  is: true
  says: 0x1629ce9d holds the operator role at the block
  for:
  - action
  - what
- id: signer-code
  code: '0x1629ce9df01b10e7cf8837f559037a49d983aa10'
  is: empty
  says: the operator key's account has no code today
  for:
  - what
- id: unpaused
  call: '0xda864364f7d1ebcc7c89e9610ebdef45ddf5f81b'
  fn: isPaused()(bool)
  args: []
  is: false
  says: the bridge is not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-da864364-r, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: breaks-by-itself / justification: EIP-8151 alone makes real user transactions to this bridge
    fail on gas. The replay of 0xcf7218e75c2989470d1e9953b4ce740b26b19f8f7dbac754187968d9ac0ea16d under eip8151,
    with no code at the signer, reverts. Bisect margins are 794 and 773 gas, both below the 3,100 a cold recovery
    adds; 2 of 3 transactions measured fall below. Fix: add a sender-gas-limits row for 0xda864364f7d1ebcc7c89e9610ebdef45ddf5f81b
    (LOW: the sender''s gas limit). Rescope this card''s justificat (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: thirdweb UniversalBridgeV1: initiateTransaction runs a user''s own transfer only with an operator-role
    ECDSA signature (no ERC-1271; the owner cannot do the user''s transfer, so not the automation ruling); one operator
    in use, 0x1629ce9d; live owner can grant roles. LOW -> INFORMATIONAL PQ-17, liveness. Refuter''s justification
    and what-2 rescoping (gas failures live on this address''s gas row) applied by the reader; resubmitted ACCEPTED.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team thirdweb rests on `thirdweb`: src/UniversalBridgeV1.sol lines 164-166: @notice The purpose of initiateTransaction is to be the entrypoint for all thirdweb p..."
  claims: "4003c5ed072ea808651e561cb97a9a679224fec8f7bfab5874e5b9190fab0964"
related: []
---

## What happens

Thirdweb's bridge runs a user's swap or bridge transfer only on a request signed by a key holding its operator role, recovered with ECDSA. If that key's account takes real code, its requests stop verifying and transfers stop; a delegation keeps the check working (gas limits are a separate card).

## Evidence

- [_verifyTransactionReq](https://etherscan.io/address/0x1ae003e6d996e83c31ee870b56487b3c441bdb1d#code) recovers the request's signer with ECDSA and requires it to hold the operator role.
- [grantRoles](https://etherscan.io/address/0x1ae003e6d996e83c31ee870b56487b3c441bdb1d#code) lets the bridge's owner give the operator role to a new key; revokeRoles removes the old one.

## Reviewer notes

### Mechanism

ERC-1967 proxy running UniversalBridgeV1 0x1ae003e6. initiateTransaction (line 168) reverts unless _verifyTransactionReq (285-322) passes: it hashes the request under EIP-712, recovers it with Solady ECDSA.recover (318), which reverts with InvalidSignature when the precompile returns nothing (ECDSA.sol 72-74), and requires the recovered address to hold the operator role (319). 0x1629ce9d holds the role at the block, has no code and nonce 4; it is the only address recovered in the 147 traced calls of the study's two-week window. The owner (0xa3cb5629, no code, nonce 0 on mainnet; presumed live) grants and revokes the role with grantRoles/revokeRoles (OwnableRoles 207-216) and can upgrade (_authorizeUpgrade onlyOwner, 374). A request is signed off chain and used by the user in the same call, so a migrated key's unused requests just need re-signing by a new key.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifyTransactionReq has none (285-322).
- Ruled out: a direct path: initiateTransaction is the only function that runs a transfer, and it always checks the signed request (168-175).
- Ruled out: a signature others relied on: each request is checked in the same call that uses it, so it is not a later recheck.
- Ruled out: a key nobody can replace: grantRoles and revokeRoles are owner-only (OwnableRoles 207-216) and the owner is an account without code, presumed live.
- Ruled out: breaks by itself: the replay of 0xcf7218e7 reverts under EIP-8151 alone, on its sender's tight gas limit, so its run with code at the signer is not cited; that is this address's separate sender-gas-limits card.
- Ruled out: the other UniversalBridgeV1 card (0xf8ab2dbe) is another address with its own state; not this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: re-read for #6132. Holds.
