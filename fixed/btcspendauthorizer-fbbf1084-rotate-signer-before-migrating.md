---
id: btcspendauthorizer-fbbf1084-rotate-signer-before-migrating
format: 2
title: BTC withdrawals stop if the validator key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the validator key's account moves to real code; the admin module can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfbbf108486fa07f1b06a811c5b66ed68dd9c508a'
  name: BTCSpendAuthorizer
  project: diamond-hands-protocol
  code: verified
  code_url: https://etherscan.io/address/0x00d7a47798e8ff169104b748131703b78f23390c#code
  proxy_of: '0x00d7a47798e8ff169104b748131703b78f23390c'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the validator keys with setBTCSpendValidator and setStaleSpendValidator before either key's account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x00d7a47798e8ff169104b748131703b78f23390c'
  file: src/modules/BTCSpendAuthorizer.sol
  lines:
  - 419
  - 420
  has: if (recovered != btcSpendValidatorAddress) revert InvalidLitSignature();
  says: authorizeBTCSpend recovers the signature with ECDSA and reverts unless it is the stored validator
  for:
  - evidence-1
  - justification
  - what
- id: validator
  call: '0xfbbf108486fa07f1b06a811c5b66ed68dd9c508a'
  fn: btcSpendValidatorAddress()(address)
  is: '0x69dcd1204cdb31437caf7114f74422390b472d3a'
  says: the validator key is set at the block
  for:
  - what
- id: valcode
  code: '0x69dcd1204cdb31437caf7114f74422390b472d3a'
  is: empty
  says: the validator key's account has no code at the block
  for:
  - notes
- id: setval
  source: '0x00d7a47798e8ff169104b748131703b78f23390c'
  file: src/modules/BTCSpendAuthorizer.sol
  lines:
  - 301
  - 305
  has: btcSpendValidatorAddress = validator;
  says: setBTCSpendValidator replaces the validator key, under onlyAdminModule
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setstale
  source: '0x00d7a47798e8ff169104b748131703b78f23390c'
  file: src/modules/BTCSpendAuthorizer.sol
  lines:
  - 316
  - 320
  has: staleSpendValidatorAddress = validator;
  says: setStaleSpendValidator replaces the stale-spend key, under onlyAdminModule
  for:
  - action
- id: onlyadmin
  source: '0x00d7a47798e8ff169104b748131703b78f23390c'
  file: src/modules/BTCSpendAuthorizer.sol
  line: 184
  has: if (msg.sender != adminModule) revert PositionManagerErrors.NotAdminModule();
  says: only the stored admin module can call the setters
  for:
  - evidence-2
  - justification
  - what
- id: admin
  call: '0xfbbf108486fa07f1b06a811c5b66ed68dd9c508a'
  fn: adminModule()(address)
  is: '0x0023b71b586795ee5fa4e83e384345c1ec8bb946'
  says: the admin module at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0x0023b71b586795ee5fa4e83e384345c1ec8bb946'
  is: contract
  says: the admin module is a contract
  for:
  - evidence-2
- id: team
  source: '0x00d7a47798e8ff169104b748131703b78f23390c'
  file: src/modules/BTCSpendAuthorizer.sol
  line: 213
  has: __EIP712_init("DiamondHands.Protocol", "1");
  says: the contract signs in the DiamondHands.Protocol EIP-712 domain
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
- who: r-fbbf1084, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BTCSpendAuthorizer: withdrawals need the stored validator''s ECDSA signature; the admin module
    replaces it. PQ-17 migration notice, INFORMATIONAL (was LOW): breaks only if the key holder moves its account
    to real code; the key can be replaced first. Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: authorizeBTCSpend reverts unless ECDSA recovers the stored validator, and only the admin module replaces it; not paused, both keys without code"
  claims: "0fa596508ad8dcbfbbd2bf4d577f311a4d4c315244591cd803c20e6c6550d20c"
related: []
---

## What happens

This contract records a Bitcoin withdrawal only with an ECDSA signature from its stored validator key. If that key's account takes real code, withdrawals stop until the admin module sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [authorizeBTCSpend](https://etherscan.io/address/0x00d7a47798e8ff169104b748131703b78f23390c#code) recovers the signature with ECDSA and reverts unless it is the stored validator.
- [setBTCSpendValidator](https://etherscan.io/address/0x00d7a47798e8ff169104b748131703b78f23390c#code) lets only the admin module, a contract, replace the key.

## Reviewer notes

### Mechanism

The proxy runs BTCSpendAuthorizer 1.7.0. authorizeBTCSpend (lines 397-459), callable only by the stored LoanOperationsManager and while not paused, builds an EIP-712 BtcSpendAuth digest, recovers the 65-byte signature with OpenZeppelin ECDSA (line 419) and reverts with InvalidLitSignature unless the result equals btcSpendValidatorAddress (line 420). cancelStaleSpendWithProof (lines 601-647) does the same against staleSpendValidatorAddress (line 639); cancelStaleSpendByAdmin (lines 658-665) clears the same reservations without a signature through the admin module. setBTCSpendValidator (301-306) and setStaleSpendValidator (316-321) replace the keys and are gated by onlyAdminModule (183-186), msg.sender == adminModule. At the block both validator keys are set, hold no code and have nonce 0 (they sign off chain); adminModule is a contract, and the contract is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a validator with code: authorizeBTCSpend and cancelStaleSpendWithProof compare the ECDSA result only (lines 419-420, 639).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls the ecrecover builtin with all gas (ECDSA.sol line 148), so nothing breaks with nobody migrating.
- Ruled out: a signature rechecked later: the BtcSpendAuth signature is checked in the withdrawal transaction itself, and a new one can be signed after a key rotation.
- Ruled out: a closed path: the contract is not paused and both validator keys are set at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
