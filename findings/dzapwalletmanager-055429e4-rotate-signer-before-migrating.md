---
id: dzapwalletmanager-055429e4-rotate-signer-before-migrating
format: 2
title: DZap wallet signature checks fail if a validator moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a validator's account takes real code, and the owner can swap in a new key
  in one call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x055429e4bf607818d2a61e0dcfac4bbd7e0bfec0'
  name: DZapWalletManager
  project: dzap
  code: verified
  code_url: https://etherscan.io/address/0x055429e4bf607818d2a61e0dcfac4bbd7e0bfec0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x45679cdf728abdcdfce0f03a8f1d22ba49babc72'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Replace any validator key with setValidatorWhitelisting before that validator's account takes real code.
evidence_level: executed
checks:
- id: verify
  source: '0x055429e4bf607818d2a61e0dcfac4bbd7e0bfec0'
  file: contracts/wallet/DZapWalletManager.sol
  lines:
  - 77
  - 78
  has: LibValidator.verifyValidatorSigs(_validators, _signatures, _hash, quorum)
  says: the wallet-facing verify call hands the stored whitelist, the signatures, the hash and the quorum to the
    checking library
  for:
  - what
- id: recover
  source: '0x055429e4bf607818d2a61e0dcfac4bbd7e0bfec0'
  file: contracts/shared/libraries/LibValidator.sol
  line: 53
  has: ECDSA.recover(_hash, v, r, s)
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: whitelist
  source: '0x055429e4bf607818d2a61e0dcfac4bbd7e0bfec0'
  file: contracts/shared/libraries/LibValidator.sol
  line: 54
  has: require(_validators[validator], NotAValidator(i, validator))
  says: a recovered address that is not on the stored whitelist reverts the check
  for:
  - evidence-1
  - what
- id: distinct
  source: '0x055429e4bf607818d2a61e0dcfac4bbd7e0bfec0'
  file: contracts/shared/libraries/LibValidator.sol
  line: 55
  has: arrayContains(seenValidators, validator)
  says: the first quorum signatures must come from distinct validators
  for:
  - notes
- id: quorumreq
  source: '0x055429e4bf607818d2a61e0dcfac4bbd7e0bfec0'
  file: contracts/shared/libraries/LibValidator.sol
  line: 34
  has: require(sigsCount >= _quorum, QuorumNotReached())
  says: at least the stored quorum of signatures is required
  for:
  - notes
- id: quorumval
  call: '0x055429e4bf607818d2a61e0dcfac4bbd7e0bfec0'
  fn: quorum()(uint8)
  is: 2
  says: the quorum at the block is two validator signatures
  for:
  - notes
- id: rotate
  source: '0x055429e4bf607818d2a61e0dcfac4bbd7e0bfec0'
  file: contracts/wallet/DZapWalletManager.sol
  line: 101
  has: function setValidatorWhitelisting(address[] memory _validatorArr, bool _whitelisted) external onlyOwner
  says: the owner adds or removes validators from the stored whitelist in one call
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x055429e4bf607818d2a61e0dcfac4bbd7e0bfec0'
  fn: owner()(address)
  is: '0x45679cdf728abdcdfce0f03a8f1d22ba49babc72'
  says: the owner that can change the whitelist
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ownerlive
  nonce: '0x45679cdf728abdcdfce0f03a8f1d22ba49babc72'
  is: 177
  says: the owner is a live account that has sent transactions
  for:
  - notes
- id: val1
  call: '0x055429e4bf607818d2a61e0dcfac4bbd7e0bfec0'
  fn: isValidatorWhitelisted(address)(bool)
  args:
  - '0x3ddb7b17ced0adc4ac8dc8e40c3917421f165b4f'
  is: true
  says: the validator seen signing real wallet transactions is whitelisted at the block
  for:
  - notes
- id: val2
  call: '0x055429e4bf607818d2a61e0dcfac4bbd7e0bfec0'
  fn: isValidatorWhitelisted(address)(bool)
  args:
  - '0xadbf686d9dea04ed642db6faac3705dc1284ab05'
  is: true
  says: the second validator seen signing real wallet transactions is whitelisted at the block
  for:
  - notes
- id: val1code
  code: '0x3ddb7b17ced0adc4ac8dc8e40c3917421f165b4f'
  is: empty
  says: the first validator's account holds no code at the block
  for:
  - notes
- id: val2code
  code: '0xadbf686d9dea04ed642db6faac3705dc1284ab05'
  is: empty
  says: the second validator's account holds no code at the block
  for:
  - notes
- id: txlive
  tx: '0x9ec151b52d747ba54e328089b85a73d8ca6b9f8a0101803473e74510b3602acb'
  to: '0xfa6856b148ab034b5cd18728249e4629fc03b3ae'
  ok: true
  says: the wallet transaction that the replay record runs succeeded at block 26,412,578
  for:
  - evidence-2
  - what
  - whose
- id: replaytoday
  replay: '0x9ec151b52d747ba54e328089b85a73d8ca6b9f8a0101803473e74510b3602acb'
  run: today
  ok: true
  says: the same transaction re-run on today's rules succeeds
  for:
  - notes
- id: replayfork
  replay: '0x9ec151b52d747ba54e328089b85a73d8ca6b9f8a0101803473e74510b3602acb'
  run: eip8151
  ok: true
  says: 'the same transaction succeeds under the fork alone: nothing breaks until a validator''s account takes code'
  for:
  - justification
- id: replaycode
  replay: '0x9ec151b52d747ba54e328089b85a73d8ca6b9f8a0101803473e74510b3602acb'
  run: eip8151_signer_code
  ok: false
  says: with real code at a validator's account, the same transaction reverts in this manager's signature check
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: replaydelegated
  replay: '0x9ec151b52d747ba54e328089b85a73d8ca6b9f8a0101803473e74510b3602acb'
  run: eip8151_signer_delegated
  ok: true
  says: the same transaction succeeds when the validator's account holds only an EIP-7702 delegation
  for:
  - what
- id: paused
  call: '0x055429e4bf607818d2a61e0dcfac4bbd7e0bfec0'
  fn: walletPaused()(bool)
  is: false
  says: the wallet gate is not paused at the block
  for:
  - notes
- id: factory
  call: '0x055429e4bf607818d2a61e0dcfac4bbd7e0bfec0'
  fn: walletFactory()(address)
  is: '0x458ef99a09b66aed4754b6f9ee32c8b7eb028486'
  says: the wallet factory this manager serves at the block
  for:
  - notes
- id: team
  source: '0x055429e4bf607818d2a61e0dcfac4bbd7e0bfec0'
  file: contracts/wallet/DZapWalletManager.sol
  line: 25
  has: 'Author: DZap <https://dzap.io>'
  says: the verified source names DZap as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-055429e4, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DZapWalletManager, a wallet-signature manager (verified source): DZap wallet actions gate on
    validator signatures, each recovered with plain ECDSA against a stored whitelist (quorum 2), so a validator
    whose account takes real code makes those checks revert until the owner swaps the key; an EIP-7702 delegation
    still verifies. The card is the executed shape: a real wallet transaction (0x9ec151b5) passed both validators''
    signatures through this manager; replayed with real code at a validator it reverts at 98,625 gas, under the
    fork alone it succeeds, and delegated it succeeds again. PQ-17, INFORMATIONAL (the row was LOW): the migration
    notice shape - nothing breaks until a validator''s account takes real code, and the owner (live, 177 txs) replaces
    any key with one call to setValidatorWhitelisting. Corrections: the author''s open question about validators
    beyond the two on record is answered in the card''s own terms - the mechanism names the two seen signing since
    block 24,040,601 as the only recovered signers on record, and the card claims nothing about unseen validators;
    project=dzap from the verified source''s author line (check ''team''). Refuter agreed with no objections (its
    own checks on the selector absence, validator code, owner liveness and the replay record); reader settled from
    the sheet.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every cited line matches source (verify 77-78, recover/whitelist LibValidator 53-55, onlyOwner setValidatorWhitelisting 101); replays back the revert; no ERC-1271 path; no duplicate."
  claims: "239fb3afb0ed5328b8b0f70214bb9a2800fc2751f5cba7212334d420db037ccc"
related: []
---

## What happens

DZap wallet accounts gate actions on validator signatures, each recovered with ECDSA against a stored whitelist. If a validator's account takes real code, its signature recovers to the zero address and the check reverts until the owner swaps the key. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x055429e4bf607818d2a61e0dcfac4bbd7e0bfec0#code) recovers each signature with ECDSA and requires the signer to be on the stored whitelist.
- A [wallet transaction](https://etherscan.io/tx/0x9ec151b52d747ba54e328089b85a73d8ca6b9f8a0101803473e74510b3602acb) passed validator signatures through this manager; replayed with real code at a validator it reverts.
- The [owner](https://etherscan.io/address/0x45679cdf728abdcdfce0f03a8f1d22ba49babc72) can add or remove validators with one call to setValidatorWhitelisting.

## Reviewer notes

### Mechanism

verify(bytes,bytes32) passes the stored validator whitelist, the signature blob, the hash and quorum to LibValidator.verifyValidatorSigs. The library reads a one-byte signature count, requires it to be at least quorum (2 at the block), then recovers each of the first quorum signatures with OpenZeppelin ECDSA.recover(hash, v, r, s) and requires the recovered address to be whitelisted and distinct. There is no ERC-1271 branch. setValidatorWhitelisting(address[],bool), onlyOwner, adds or removes validators in one call, with no delay; setQuorum (onlyOwner) cannot go below the immutable minimum of 2. At the block: owner 0x45679cdf…bc72 (no code, 177 transactions), quorum 2, walletPaused false, walletFactory 0x458ef99a…486; the two validators seen signing real transactions, 0x3ddb7b17…b4f and 0xadbf686d…b05, are whitelisted, hold no code and have never sent a transaction; they have been the only recovered signers on record since block 24,040,601. In production a relayer calls a DZap wallet (0xfa6856b1…b3ae) with selector 0xc8a7bd80, carrying two 65-byte signatures; the wallet statically calls this manager's verify (the study's window traced STATICCALLs into this code in both window transactions, recovering exactly these two). Replaying that transaction: today 336,249 gas, receipt reproduced; under EIP-8151 alone 345,549, still succeeds; with real code at validator 0x3ddb7b17…b4f it reverts at 98,625 gas, before any swap runs; with an EIP-7702 delegation there it succeeds again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for validators whose accounts hold code: the checking library recovers with ECDSA and compares against the stored whitelist only; there is no isValidSignature call on the path.
- Ruled out: a gas failure for everyone: the same transaction replayed under EIP-8151 alone succeeds, so the recoveries still get the gas they need.
- Ruled out: a closed or dormant path: walletPaused is false, both seen validators are whitelisted, and the wallet transaction that verifies through this manager succeeded at block 26,412,578.
- Ruled out: a key nobody can replace: the owner is an account with no code that has sent 177 transactions, and setValidatorWhitelisting has no delay or notice period.
- Ruled out: that this code runs elsewhere: the tool found no other address running it, so the card is this address alone.
- Ruled out: the fee-validator notice on the DZap diamond in the same wallet flow: a different contract, filed as its own card, not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
